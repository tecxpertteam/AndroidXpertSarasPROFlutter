import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/dio_client.dart';
import '../network/network_info.dart';
import '../services/connectivity_service.dart';
import '../services/device_identity_service.dart';
import '../services/json_cache_store.dart';
import '../services/prefs_service.dart';
import '../services/secure_storage_service.dart';
import '../services/session_manager.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences must be overridden in main()');
});

final prefsServiceProvider = Provider<PrefsService>((ref) {
  return PrefsService(ref.watch(sharedPreferencesProvider));
});

final jsonCacheStoreProvider = Provider<JsonCacheStore>((ref) {
  return JsonCacheStore(ref.watch(prefsServiceProvider));
});

final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService();
});

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService();
});

/// Emits current connectivity, then updates on change.
final isOnlineProvider = StreamProvider.autoDispose<bool>((ref) async* {
  final service = ref.watch(connectivityServiceProvider);
  yield await service.hasConnection;
  yield* service.onConnectivityChanged;
});

final networkInfoProvider = Provider<NetworkInfo>((ref) {
  return NetworkInfoImpl(ref.watch(connectivityServiceProvider));
});

final deviceIdentityServiceProvider = Provider<DeviceIdentityService>((ref) {
  return DeviceIdentityService(ref.watch(prefsServiceProvider));
});

final dioClientProvider = Provider<DioClient>((ref) {
  final prefs = ref.watch(prefsServiceProvider);
  final client = DioClient(networkInfo: ref.watch(networkInfoProvider));
  final saved = prefs.sessionBaseUrl;
  if (saved.isNotEmpty) {
    client.setSessionBaseUrl(saved);
  }
  return client;
});

final sessionManagerProvider = Provider<SessionManager>((ref) {
  return SessionManager(
    client: ref.watch(dioClientProvider),
    prefs: ref.watch(prefsServiceProvider),
  );
});
