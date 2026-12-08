import '../../../core/constants/storage_keys.dart';
import '../../../core/services/prefs_service.dart';

/// Persisted BLE / classic device MACs for native `ActivityConnectionScreen`.
class BleDeviceAssignment {
  const BleDeviceAssignment({
    required this.weightMac,
    required this.weightName,
    required this.printerMac,
    required this.printerName,
    required this.adapterConfigured,
    required this.deviceType,
  });

  final String weightMac;
  final String weightName;
  final String printerMac;
  final String printerName;
  final bool adapterConfigured;

  /// `ble` | `classic` | empty
  final String deviceType;

  bool get hasWeight => weightMac.trim().isNotEmpty;
  bool get hasPrinter => printerMac.trim().isNotEmpty;

  static const empty = BleDeviceAssignment(
    weightMac: '',
    weightName: '',
    printerMac: '',
    printerName: '',
    adapterConfigured: false,
    deviceType: '',
  );
}

enum BleDeviceSlot { weight, printer }

class BleDeviceStore {
  BleDeviceStore(this._prefs);

  final PrefsService _prefs;

  BleDeviceAssignment load() {
    return BleDeviceAssignment(
      weightMac: _prefs.getString(StorageKeys.prefWeightDevice),
      weightName: _prefs.getString(StorageKeys.prefWeightName),
      printerMac: _prefs.getString(StorageKeys.prefPrinterDevice),
      printerName: _prefs.getString(StorageKeys.prefPrinterName),
      adapterConfigured: _prefs.getBool(StorageKeys.prefAdapterAddressKey),
      deviceType: _prefs.getString(StorageKeys.prefBluetoothDeviceType),
    );
  }

  Future<void> saveDevice({
    required BleDeviceSlot slot,
    required String mac,
    required String name,
    required String deviceType,
  }) async {
    final trimmedMac = mac.trim();
    final trimmedName = name.trim().isEmpty
        ? (slot == BleDeviceSlot.weight ? 'IOT Mux' : 'Printer')
        : name.trim();

    switch (slot) {
      case BleDeviceSlot.weight:
        await _prefs.save(StorageKeys.prefWeightDevice, trimmedMac);
        await _prefs.save(StorageKeys.prefWeightName, trimmedName);
        await _prefs.saveBool(StorageKeys.prefAdapterAddressKey, true);
        await _prefs.save(StorageKeys.prefBluetoothDeviceType, deviceType);
      case BleDeviceSlot.printer:
        await _prefs.save(StorageKeys.prefPrinterDevice, trimmedMac);
        await _prefs.save(StorageKeys.prefPrinterName, trimmedName);
    }
  }

  /// Sets `PREF_BLUETOOTH_DEVICE_TYPE` from the saved weight device type hint.
  Future<void> confirmDeviceType(String deviceType) async {
    await _prefs.save(StorageKeys.prefBluetoothDeviceType, deviceType);
  }

  Future<void> reset() async {
    await _prefs.save(StorageKeys.prefWeightDevice, '');
    await _prefs.save(StorageKeys.prefPrinterDevice, '');
    await _prefs.save(StorageKeys.prefPrinterName, '');
    await _prefs.save(StorageKeys.prefWeightName, '');
    await _prefs.save(StorageKeys.prefBluetoothDeviceType, '');
    await _prefs.saveBool(StorageKeys.prefAdapterAddressKey, false);
  }
}
