import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/core/constants/storage_keys.dart';
import 'package:saras_pro/features/settings/data/terminal_settings_store.dart';
import 'package:saras_pro/features/settings/domain/terminal_settings.dart';

import '../../helpers/test_prefs.dart';

void main() {
  group('TerminalSettingsStore', () {
    test('save persists native preference keys and uppercases brands', () async {
      final prefs = await createTestPrefs();
      final store = TerminalSettingsStore(prefs);

      const values = TerminalSettingsValues(
        weightBrand: 'Everest Digi Scale',
        weightBaud: '2400',
        weightDataBit: '8',
        weightParity: 'None',
        weightStopBit: '1',
        milkBrand: 'Lactoscan',
        milkBaud: '9600',
        milkDataBit: '8',
        milkParity: 'Even',
        milkStopBit: '1',
      );

      expect(values.isComplete, isTrue);
      await store.save(values);

      expect(prefs.getBool(StorageKeys.prefTerminalSettingsNew), isTrue);
      expect(
        prefs.getString(StorageKeys.prefWeightBrand),
        'EVEREST DIGI SCALE',
      );
      expect(prefs.getString(StorageKeys.prefWeightBaud), '2400');
      expect(
        prefs.getString(StorageKeys.prefMilkAnalyzerBrand),
        'LACTOSCAN',
      );
      expect(prefs.getString(StorageKeys.prefMilkAnalyzerParity), 'Even');
    });

    test('reset clears terminal keys', () async {
      final prefs = await createTestPrefs(
        values: {
          StorageKeys.prefWeightBrand: 'EVEREST DIGI SCALE',
          StorageKeys.prefWeightBaud: '2400',
          StorageKeys.prefMilkAnalyzerBrand: 'REIL',
          StorageKeys.prefTerminalSettingsNew: true,
        },
      );
      final store = TerminalSettingsStore(prefs);
      await store.reset();

      expect(store.load(), TerminalSettingsValues.empty);
      expect(prefs.getString(StorageKeys.prefWeightBrand), '');
      expect(prefs.getBool(StorageKeys.prefTerminalSettingsNew), isFalse);
    });

    test('load restores saved values', () async {
      final prefs = await createTestPrefs();
      final store = TerminalSettingsStore(prefs);
      await store.save(
        const TerminalSettingsValues(
          weightBrand: 'Everest Digi Scale',
          weightBaud: '2400',
          weightDataBit: '8',
          weightParity: 'None',
          weightStopBit: '1',
          milkBrand: 'REIL',
          milkBaud: '9600',
          milkDataBit: '7',
          milkParity: 'Odd',
          milkStopBit: '2',
        ),
      );

      final loaded = store.load();
      expect(loaded.weightBaud, '2400');
      expect(loaded.milkBrand, 'REIL');
      expect(loaded.milkStopBit, '2');
    });
  });
}
