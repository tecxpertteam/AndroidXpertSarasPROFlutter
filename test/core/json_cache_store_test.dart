import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/core/constants/storage_keys.dart';
import 'package:saras_pro/core/services/json_cache_store.dart';
import 'package:saras_pro/features/auth/data/union_locations_cache.dart';
import 'package:saras_pro/features/auth/domain/entities/union_location.dart';

import '../helpers/test_prefs.dart';

void main() {
  group('JsonCacheStore / UnionLocationsCache', () {
    test('round-trips union locations', () async {
      final prefs = await createTestPrefs();
      final cache = UnionLocationsCache(JsonCacheStore(prefs));

      await cache.save(const [
        UnionLocation(code: 'U1', name: 'Union One', result: 'true'),
        UnionLocation(code: 'U2', name: 'Union Two'),
      ]);

      final loaded = cache.load();
      expect(loaded, isNotNull);
      expect(loaded!.length, 2);
      expect(loaded.first.code, 'U1');
      expect(loaded.first.name, 'Union One');
      expect(
        prefs.getString(StorageKeys.cacheUnionLocations),
        contains('Union One'),
      );
    });

    test('returns null when empty', () async {
      final prefs = await createTestPrefs();
      final cache = UnionLocationsCache(JsonCacheStore(prefs));
      expect(cache.load(), isNull);
    });

    test('putJsonMap / getJsonMap round-trip', () async {
      final prefs = await createTestPrefs();
      final store = JsonCacheStore(prefs);
      await store.putJsonMap(CacheKeys.customerCare, {
        'CustomerCareNo1': '123',
        'CustomerCarePerson1': 'Desk',
        'Result': 'true',
      });
      final map = store.getJsonMap(CacheKeys.customerCare);
      expect(map?['CustomerCareNo1'], '123');
      expect(map?['CustomerCarePerson1'], 'Desk');
    });

    test('putJsonList round-trips route-like maps', () async {
      final prefs = await createTestPrefs();
      final store = JsonCacheStore(prefs);
      await store.putJsonList(CacheKeys.transporterRoutes, [
        {'Code': 'R1', 'Name': 'Route 1'},
        {'Code': 'R2', 'Name': 'Route 2'},
      ]);
      final list = store.getJsonList(CacheKeys.transporterRoutes);
      expect(list?.length, 2);
      expect(list?.first['Name'], 'Route 1');
    });
  });
}
