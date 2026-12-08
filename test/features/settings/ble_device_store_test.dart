import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/core/constants/storage_keys.dart';
import 'package:saras_pro/features/settings/data/ble_device_store.dart';

import '../../helpers/test_prefs.dart';

void main() {
  group('BleDeviceStore', () {
    test('saveDevice weight sets MAC, name, adapter flag and type', () async {
      final prefs = await createTestPrefs();
      final store = BleDeviceStore(prefs);

      await store.saveDevice(
        slot: BleDeviceSlot.weight,
        mac: 'AA:BB:CC:DD:EE:FF',
        name: 'Mux-1',
        deviceType: 'ble',
      );

      final loaded = store.load();
      expect(loaded.weightMac, 'AA:BB:CC:DD:EE:FF');
      expect(loaded.weightName, 'Mux-1');
      expect(loaded.adapterConfigured, isTrue);
      expect(loaded.deviceType, 'ble');
      expect(prefs.getBool(StorageKeys.prefAdapterAddressKey), isTrue);
      expect(prefs.getString(StorageKeys.prefBluetoothDeviceType), 'ble');
    });

    test('saveDevice printer does not clear weight', () async {
      final prefs = await createTestPrefs();
      final store = BleDeviceStore(prefs);

      await store.saveDevice(
        slot: BleDeviceSlot.weight,
        mac: '11:22:33:44:55:66',
        name: 'IOT Mux',
        deviceType: 'classic',
      );
      await store.saveDevice(
        slot: BleDeviceSlot.printer,
        mac: 'AA:BB:CC:DD:EE:00',
        name: 'TP',
        deviceType: 'classic',
      );

      final loaded = store.load();
      expect(loaded.hasWeight, isTrue);
      expect(loaded.hasPrinter, isTrue);
      expect(loaded.printerName, 'TP');
      expect(loaded.deviceType, 'classic');
    });

    test('reset clears pairing prefs', () async {
      final prefs = await createTestPrefs(
        values: {
          StorageKeys.prefWeightDevice: 'AA:BB:CC:DD:EE:FF',
          StorageKeys.prefWeightName: 'Mux',
          StorageKeys.prefPrinterDevice: '11:22:33:44:55:66',
          StorageKeys.prefPrinterName: 'P',
          StorageKeys.prefBluetoothDeviceType: 'ble',
          StorageKeys.prefAdapterAddressKey: true,
        },
      );
      final store = BleDeviceStore(prefs);
      await store.reset();

      final loaded = store.load();
      expect(loaded.hasWeight, isFalse);
      expect(loaded.hasPrinter, isFalse);
      expect(loaded.adapterConfigured, isFalse);
      expect(loaded.deviceType, '');
      expect(prefs.getBool(StorageKeys.prefAdapterAddressKey), isFalse);
    });
  });
}
