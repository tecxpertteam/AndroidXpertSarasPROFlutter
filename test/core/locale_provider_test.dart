import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/core/constants/storage_keys.dart';
import 'package:saras_pro/core/l10n/locale_provider.dart';

import '../helpers/test_prefs.dart';

void main() {
  group('AppLocaleController', () {
    test('normalizes hi variants and persists PREF_LANGUAGE', () async {
      final prefs = await createTestPrefs(
        values: {StorageKeys.prefLanguage: 'en'},
      );
      final controller = AppLocaleController(
        prefs: prefs,
        initial: const Locale('en'),
      );

      await controller.setLanguageCode('hi-IN');
      expect(controller.state.languageCode, 'hi');
      expect(prefs.getString(StorageKeys.prefLanguage), 'hi');

      await controller.setLanguageCode('EN');
      expect(controller.state.languageCode, 'en');
      expect(prefs.getString(StorageKeys.prefLanguage), 'en');
    });
  });
}
