import 'dart:convert';

import '../constants/storage_keys.dart';
import '../errors/exceptions.dart';
import 'prefs_service.dart';

/// Lightweight JSON cache in SharedPreferences (native has no offline layer).
class JsonCacheStore {
  JsonCacheStore(this._prefs);

  final PrefsService _prefs;

  Future<void> putJsonList(String key, List<Map<String, dynamic>> items) async {
    try {
      await _prefs.save(key, jsonEncode(items));
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  List<Map<String, dynamic>>? getJsonList(String key) {
    final raw = _prefs.getString(key);
    if (raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return null;
      return decoded
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList(growable: false);
    } catch (_) {
      return null;
    }
  }

  Future<void> putJsonMap(String key, Map<String, dynamic> value) async {
    try {
      await _prefs.save(key, jsonEncode(value));
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  Map<String, dynamic>? getJsonMap(String key) {
    final raw = _prefs.getString(key);
    if (raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      return Map<String, dynamic>.from(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<void> remove(String key) => _prefs.save(key, null);
}

/// Well-known cache keys.
class CacheKeys {
  CacheKeys._();

  static const String unionLocations = StorageKeys.cacheUnionLocations;
  static const String customerCare = StorageKeys.cacheCustomerCare;
  static const String transporterRoutes = StorageKeys.cacheTransporterRoutes;
  static const String demandItemCodes = StorageKeys.cacheDemandItemCodes;
}
