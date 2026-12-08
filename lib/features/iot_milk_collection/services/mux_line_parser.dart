/// Parsed live readings from IoT MUX (`ActivityMilkCollectionDashboardBle`).
class MuxReadings {
  const MuxReadings({
    this.weight = '',
    this.fat = '',
    this.snf = '',
    this.weightNegative = false,
  });

  final String weight;
  final String fat;
  final String snf;
  final bool weightNegative;

  MuxReadings copyWith({
    String? weight,
    String? fat,
    String? snf,
    bool? weightNegative,
  }) {
    return MuxReadings(
      weight: weight ?? this.weight,
      fat: fat ?? this.fat,
      snf: snf ?? this.snf,
      weightNegative: weightNegative ?? this.weightNegative,
    );
  }

  MuxReadings cleared() => const MuxReadings();
}

/// Ports native `handleBleChunk` → `processMuxMessage` → `routeIncomingLine`
/// (Everest Digi Scale + Lactoscan defaults).
class MuxLineParser {
  MuxLineParser({
    this.weightBrand = 'EVEREST DIGI SCALE',
    this.analyzerBrand = 'LACTOSCAN',
  });

  final String weightBrand;
  final String analyzerBrand;

  final StringBuffer _bleBuffer = StringBuffer();
  final StringBuffer _analyzerBuffer = StringBuffer();
  bool _waitingForAnalyzerPayload = false;
  MuxReadings _current = const MuxReadings();

  MuxReadings get current => _current;

  /// Classic SPP newline-delimited line (`W:` / `A:`) from UnifiedReader.
  MuxReadings? ingestClassicLine(String line) => routeIncomingLine(line);

  /// Feed a raw BLE notification chunk. Returns updated readings when values change.
  MuxReadings? ingestChunk(String chunk) {
    _bleBuffer.write(chunk);
    MuxReadings? latest;
    while (true) {
      final buf = _bleBuffer.toString();
      final u1 = buf.indexOf('[U1]');
      final u3 = buf.indexOf('[U3]');
      if (u1 == -1 && u3 == -1) break;

      final next = [
        u1,
        u3,
      ].where((i) => i != -1).reduce((a, b) => a < b ? a : b);
      if (next > 0) {
        _bleBuffer.clear();
        _bleBuffer.write(buf.substring(next));
      }

      final current = _bleBuffer.toString();
      final end = current.indexOf('[U', 3);
      if (end == -1) break;

      final message = current.substring(0, end);
      _bleBuffer.clear();
      _bleBuffer.write(current.substring(end));
      latest = _processMuxMessage(message) ?? latest;
    }
    return latest;
  }

  MuxReadings? _processMuxMessage(String msg) {
    if (msg.startsWith('[U1]')) {
      final raw = msg.substring(4).trim();
      return routeIncomingLine('W:$raw');
    }
    if (msg.startsWith('[U3]')) {
      final raw = msg.substring(4).trim();
      return routeIncomingLine('A:$raw');
    }
    return null;
  }

  /// SPP-style line routing used after MUX unwrap.
  MuxReadings? routeIncomingLine(String line) {
    final clean = line.trim();
    final weightMachine = weightBrand.toUpperCase();
    final analyzerMachine = analyzerBrand.toUpperCase();

    if (clean.startsWith('A:') ||
        _waitingForAnalyzerPayload ||
        clean.startsWith('A:#')) {
      if (analyzerMachine.contains('FATSCAN') ||
          analyzerMachine.contains('EVEREST FAT')) {
        return _handleDigitPackedAnalyzer(clean);
      }
      if (analyzerMachine.contains('EKO')) {
        return _handleDigitPackedAnalyzer(clean);
      }
      if (analyzerMachine.contains('REIL')) {
        return _handleReil(clean);
      }
      return _handleLactoscan(clean);
    }

    if (clean.startsWith('W:')) {
      final weightData = clean.substring(2).trim();
      if (weightMachine.contains('ESSAE')) {
        return _handleEssaeWeight(weightData);
      }
      return _handleWeightFrame(weightData);
    }
    return null;
  }

  MuxReadings? _handleWeightFrame(String data) {
    final cleanData = data.replaceAll(RegExp(r'[^0-9-]'), '');
    if (cleanData.replaceAll('-', '').length < 3) return null;

    final isNegative = cleanData.contains('-');
    final digitsOnly = cleanData.replaceAll('-', '');
    final intPart = digitsOnly.substring(0, digitsOnly.length - 2);
    final decPart = digitsOnly.substring(digitsOnly.length - 2);
    final parsed = double.tryParse('$intPart.$decPart');
    if (parsed == null) return null;
    final value = isNegative ? -parsed : parsed;

    final weightToDisplay = value <= 0 ? 0.0 : value;
    if (weightToDisplay > 500.0) return null;

    final finalVal = weightToDisplay.toStringAsFixed(2);
    _current = _current.copyWith(
      weight: finalVal,
      weightNegative: isNegative && value < 0,
    );
    return _current;
  }

  MuxReadings? _handleEssaeWeight(String data) {
    final clean = data.replaceAll(RegExp(r'[^0-9.]'), '');
    if (clean.isEmpty) return null;
    _current = _current.copyWith(weight: clean, weightNegative: false);
    return _current;
  }

  MuxReadings? _handleLactoscan(String line) {
    if (line.startsWith('A:#')) {
      _analyzerBuffer
        ..clear()
        ..write(line.substring(2));
      return _processAnalyzerIfComplete();
    }
    if (line == 'A:') {
      _analyzerBuffer.clear();
      _waitingForAnalyzerPayload = true;
      return null;
    }
    if (_waitingForAnalyzerPayload) {
      _analyzerBuffer.write(' $line');
      return _processAnalyzerIfComplete();
    }
    return null;
  }

  MuxReadings? _processAnalyzerIfComplete() {
    final payload = _analyzerBuffer.toString().trim();
    final values = payload
        .replaceFirst('#', '')
        .trim()
        .split(RegExp(r'\s+'))
        .map(double.tryParse)
        .whereType<double>()
        .toList();
    if (values.length < 2) return null;

    _waitingForAnalyzerPayload = false;
    _analyzerBuffer.clear();
    _current = _current.copyWith(
      fat: values[0].toStringAsFixed(2),
      snf: values[1].toStringAsFixed(2),
    );
    return _current;
  }

  /// REIL / Lactoscan-style `# fat snf …` on a single `A:` line.
  MuxReadings? _handleReil(String line) {
    final payload = line.startsWith('A:') ? line.substring(2).trim() : line;
    if (!payload.startsWith('#')) return null;
    final values = payload
        .substring(1)
        .trim()
        .split(RegExp(r'\s+'))
        .map(double.tryParse)
        .whereType<double>()
        .toList();
    if (values.length < 2) return null;
    _current = _current.copyWith(
      fat: values[0].toStringAsFixed(2),
      snf: values[1].toStringAsFixed(2),
    );
    return _current;
  }

  /// EKO / Everest Fatscan: 8+ digits → FAT (4) + SNF (4).
  MuxReadings? _handleDigitPackedAnalyzer(String line) {
    final digits = line.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length < 8) return null;
    final fatRaw = digits.substring(0, 4);
    final snfRaw = digits.substring(4, 8);
    final fat = '${int.parse(fatRaw.substring(0, 2))}.${fatRaw.substring(2)}';
    final snf = '${int.parse(snfRaw.substring(0, 2))}.${snfRaw.substring(2)}';
    final fatVal = double.tryParse(fat);
    final snfVal = double.tryParse(snf);
    if (fatVal == null || snfVal == null) return null;
    _current = _current.copyWith(
      fat: fatVal.toStringAsFixed(2),
      snf: snfVal.toStringAsFixed(2),
    );
    return _current;
  }

  void clearReadings() {
    _current = const MuxReadings();
  }

  void resetBuffers() {
    _bleBuffer.clear();
    _analyzerBuffer.clear();
    _waitingForAnalyzerPayload = false;
  }
}
