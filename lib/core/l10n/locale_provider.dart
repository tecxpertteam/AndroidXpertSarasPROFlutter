import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/storage_keys.dart';
import '../di/core_providers.dart';
import '../services/prefs_service.dart';

/// Mirrors native PREF_LANGUAGE (`en` / `hi`).
final appLocaleProvider =
    StateNotifierProvider<AppLocaleController, Locale>((ref) {
  final prefs = ref.watch(prefsServiceProvider);
  final code = prefs.getString(StorageKeys.prefLanguage, 'en');
  return AppLocaleController(prefs: prefs, initial: Locale(_normalize(code)));
});

String _normalize(String code) {
  final c = code.trim().toLowerCase();
  if (c.startsWith('hi')) return 'hi';
  return 'en';
}

class AppLocaleController extends StateNotifier<Locale> {
  AppLocaleController({
    required PrefsService prefs,
    required Locale initial,
  })  : _prefs = prefs,
        super(initial);

  final PrefsService _prefs;

  Future<void> setLanguageCode(String code) async {
    final normalized = _normalize(code);
    await _prefs.save(StorageKeys.prefLanguage, normalized);
    state = Locale(normalized);
  }
}
