import 'dart:async';

import '../platform/classic_spp_platform.dart';
import 'mux_line_parser.dart';

/// Classic SPP MUX session (`ActivityMilkCollectionDashboard` weight path).
class ClassicMuxService {
  ClassicMuxService({ClassicSppPlatform? platform})
    : _platform = platform ?? ClassicSppPlatform();

  final ClassicSppPlatform _platform;
  MuxLineParser _parser = MuxLineParser();
  StreamSubscription? _eventSub;
  bool _connected = false;

  final _readingsController = StreamController<MuxReadings>.broadcast();
  final _statusController = StreamController<String>.broadcast();

  Stream<MuxReadings> get readings => _readingsController.stream;
  Stream<String> get status => _statusController.stream;
  bool get isConnected => _connected;
  MuxReadings get currentReadings => _parser.current;

  Future<void> connect({
    required String mac,
    required bool applyTerminalConfig,
    required Map<String, String> terminalConfig,
    String weightBrand = 'EVEREST DIGI SCALE',
    String analyzerBrand = 'LACTOSCAN',
  }) async {
    await disconnect();
    _parser = MuxLineParser(
      weightBrand: weightBrand,
      analyzerBrand: analyzerBrand,
    );
    _emitStatus('Connecting…');

    _eventSub = _platform.events.listen((event) {
      final type = event['type']?.toString() ?? '';
      final data = event['data']?.toString() ?? '';
      if (type == 'status' && data == 'disconnected') {
        _connected = false;
        _emitStatus('Disconnected');
        return;
      }
      if (type == 'line' && data.isNotEmpty) {
        final readings = _parser.ingestClassicLine(data);
        if (readings != null) {
          _readingsController.add(readings);
        }
      }
    });

    await _platform.connectWeight(
      address: mac,
      applyConfig: applyTerminalConfig,
      config: terminalConfig,
    );
    _connected = true;
    _emitStatus('MUX ready');
  }

  Future<void> sendTare() => _platform.tareWeight();

  void clearReadings() {
    _parser.clearReadings();
    _readingsController.add(_parser.current);
  }

  Future<void> disconnect() async {
    await _eventSub?.cancel();
    _eventSub = null;
    try {
      await _platform.disconnectWeight();
    } catch (_) {}
    _connected = false;
  }

  Future<void> dispose() async {
    await disconnect();
    await _readingsController.close();
    await _statusController.close();
  }

  void _emitStatus(String value) {
    if (!_statusController.isClosed) {
      _statusController.add(value);
    }
  }
}
