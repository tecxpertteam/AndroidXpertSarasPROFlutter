import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../core/services/json_cache_store.dart';
import '../domain/entities/union_location.dart';

class UnionLocationsCache {
  UnionLocationsCache(this._store);

  final JsonCacheStore _store;

  static const _seedAsset = 'assets/data/union_locations.json';

  Future<void> save(List<UnionLocation> locations) {
    final payload = locations
        .map(
          (e) => <String, dynamic>{
            'code': e.code,
            'name': e.name,
            if (e.result != null) 'result': e.result,
          },
        )
        .toList(growable: false);
    return _store.putJsonList(CacheKeys.unionLocations, payload);
  }

  List<UnionLocation>? load() {
    final raw = _store.getJsonList(CacheKeys.unionLocations);
    if (raw == null || raw.isEmpty) return null;
    return _mapList(raw);
  }

  /// Bundled last-known union list when network/DNS fails on first launch.
  Future<List<UnionLocation>?> loadSeed() async {
    try {
      final text = await rootBundle.loadString(_seedAsset);
      final decoded = jsonDecode(text);
      if (decoded is! Map) return null;
      final loving = decoded['Loving'];
      if (loving is! List) return null;
      final maps = loving
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .map(
            (e) => <String, dynamic>{
              'code': e['code']?.toString() ?? '',
              'name': e['Location_Name']?.toString() ?? '',
              'result': e['Result']?.toString(),
            },
          )
          .toList(growable: false);
      return _mapList(maps);
    } catch (_) {
      return null;
    }
  }

  List<UnionLocation>? _mapList(List<Map<String, dynamic>> raw) {
    final list = <UnionLocation>[];
    for (final map in raw) {
      final code = map['code']?.toString() ?? '';
      final name = map['name']?.toString() ?? '';
      if (code.isEmpty || name.isEmpty) continue;
      list.add(
        UnionLocation(
          code: code,
          name: name,
          result: map['result']?.toString(),
        ),
      );
    }
    return list.isEmpty ? null : list;
  }
}
