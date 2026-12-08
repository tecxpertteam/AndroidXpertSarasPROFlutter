/// Options + prefs shape for native `ActivityTerminalSettings`.
class TerminalSettingsOptions {
  TerminalSettingsOptions._();

  static const baudRates = [
    '600',
    '1200',
    '2400',
    '4800',
    '9600',
    '14400',
    '19200',
    '28800',
    '38400',
    '56000',
    '57600',
    '115200',
    '128000',
    '256000',
  ];

  static const weighingBrands = ['Everest Digi Scale'];

  static const milkAnalyzerBrands = [
    'EKO-Milk',
    'Lactoscan',
    'EKO-Milk Ultra',
    'REIL',
    'Everest FATScan',
  ];

  static const dataBits = ['5', '6', '7', '8'];
  static const parityBits = ['None', 'Odd', 'Even', 'Mark', 'Space'];
  static const stopBits = ['1', '1.5', '2'];
}

class TerminalSettingsValues {
  const TerminalSettingsValues({
    this.weightBrand = '',
    this.weightBaud = '',
    this.weightDataBit = '',
    this.weightParity = '',
    this.weightStopBit = '',
    this.milkBrand = '',
    this.milkBaud = '',
    this.milkDataBit = '',
    this.milkParity = '',
    this.milkStopBit = '',
  });

  final String weightBrand;
  final String weightBaud;
  final String weightDataBit;
  final String weightParity;
  final String weightStopBit;
  final String milkBrand;
  final String milkBaud;
  final String milkDataBit;
  final String milkParity;
  final String milkStopBit;

  bool get isComplete =>
      weightBrand.isNotEmpty &&
      weightBaud.isNotEmpty &&
      weightDataBit.isNotEmpty &&
      weightParity.isNotEmpty &&
      weightStopBit.isNotEmpty &&
      milkBrand.isNotEmpty &&
      milkBaud.isNotEmpty &&
      milkDataBit.isNotEmpty &&
      milkParity.isNotEmpty &&
      milkStopBit.isNotEmpty;

  TerminalSettingsValues copyWith({
    String? weightBrand,
    String? weightBaud,
    String? weightDataBit,
    String? weightParity,
    String? weightStopBit,
    String? milkBrand,
    String? milkBaud,
    String? milkDataBit,
    String? milkParity,
    String? milkStopBit,
  }) {
    return TerminalSettingsValues(
      weightBrand: weightBrand ?? this.weightBrand,
      weightBaud: weightBaud ?? this.weightBaud,
      weightDataBit: weightDataBit ?? this.weightDataBit,
      weightParity: weightParity ?? this.weightParity,
      weightStopBit: weightStopBit ?? this.weightStopBit,
      milkBrand: milkBrand ?? this.milkBrand,
      milkBaud: milkBaud ?? this.milkBaud,
      milkDataBit: milkDataBit ?? this.milkDataBit,
      milkParity: milkParity ?? this.milkParity,
      milkStopBit: milkStopBit ?? this.milkStopBit,
    );
  }

  static const empty = TerminalSettingsValues();

  @override
  bool operator ==(Object other) {
    return other is TerminalSettingsValues &&
        other.weightBrand == weightBrand &&
        other.weightBaud == weightBaud &&
        other.weightDataBit == weightDataBit &&
        other.weightParity == weightParity &&
        other.weightStopBit == weightStopBit &&
        other.milkBrand == milkBrand &&
        other.milkBaud == milkBaud &&
        other.milkDataBit == milkDataBit &&
        other.milkParity == milkParity &&
        other.milkStopBit == milkStopBit;
  }

  @override
  int get hashCode => Object.hash(
    weightBrand,
    weightBaud,
    weightDataBit,
    weightParity,
    weightStopBit,
    milkBrand,
    milkBaud,
    milkDataBit,
    milkParity,
    milkStopBit,
  );
}
