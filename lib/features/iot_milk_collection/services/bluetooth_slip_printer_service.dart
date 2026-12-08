import '../platform/classic_spp_platform.dart';

/// Classic SPP slip printer (native `printSlip` / `connectPrinter`).
class BluetoothSlipPrinterService {
  BluetoothSlipPrinterService({ClassicSppPlatform? platform})
    : _platform = platform ?? ClassicSppPlatform();

  final ClassicSppPlatform _platform;

  Future<void> printCollectionSlip({
    required String printerMac,
    required String mpName,
    required String mpCode,
    required String weight,
    required String fat,
    required String snf,
    required String rate,
    required String amount,
  }) async {
    await _platform.connectPrinter(printerMac);
    try {
      await _platform.printSlip(
        mpName: mpName,
        mpCode: mpCode,
        weight: weight,
        fat: fat,
        snf: snf,
        rate: rate,
        amount: amount,
      );
    } finally {
      // Keep socket for next slip; native holds connection. Leave open.
    }
  }

  Future<void> disconnect() => _platform.disconnectPrinter();
}
