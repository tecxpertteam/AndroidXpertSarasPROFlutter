import 'package:package_info_plus/package_info_plus.dart';

import '../../features/auth/data/models/success_response.dart';
import '../config/env_config.dart';
import '../constants/api_endpoints.dart';
import '../constants/storage_keys.dart';
import '../network/dio_client.dart';
import 'prefs_service.dart';

/// Mirrors native `SessionManager` + login `sessionUpdate`.
class SessionManager {
  SessionManager({
    required DioClient client,
    required PrefsService prefs,
  })  : _client = client,
        _prefs = prefs;

  final DioClient _client;
  final PrefsService _prefs;

  static bool isSessionExpiredMessage(String? message) {
    return (message ?? '').trim().toLowerCase() == 'session expired';
  }

  Future<Map<String, dynamic>> _fields({
    required String userCode,
    required String password,
  }) async {
    final info = await PackageInfo.fromPlatform();
    return {
      'Key': EnvConfig.appKey,
      'APPName': EnvConfig.appPackage,
      'APPVersion': info.buildNumber,
      'APPUserCode': userCode,
      'APPUserPwd': password,
    };
  }

  /// Native `LoginActivity.sessionUpdate` — fire-and-forget register.
  Future<void> registerSession({
    required String userCode,
    required String password,
  }) async {
    final posUrl = _prefs.getString(StorageKeys.prefPointOfSalesUrl);
    if (posUrl.isEmpty) return;
    try {
      await _client.postFormPointOfSales<Map<String, dynamic>>(
        ApiEndpoints.activeUserSession,
        baseUrl: posUrl,
        fields: await _fields(userCode: userCode, password: password),
      );
    } catch (_) {
      // Native ignores success/failure.
    }
  }

  /// Native `SessionManager.checkSession` — `Result == true` means force logout.
  Future<bool> shouldForceLogout() async {
    final posUrl = _prefs.getString(StorageKeys.prefPointOfSalesUrl);
    final user = _prefs.getString(StorageKeys.prefAppUserCode);
    final pwd = _prefs.getString(StorageKeys.prefAppUserPassword);
    if (posUrl.isEmpty || user.isEmpty) return false;
    try {
      final response = await _client.postFormPointOfSales<Map<String, dynamic>>(
        ApiEndpoints.activeUserSession,
        baseUrl: posUrl,
        fields: await _fields(userCode: user, password: pwd),
      );
      final data = response.data;
      if (data == null) return false;
      final parsed = SuccessResponse.fromJson(data);
      final result = parsed.loving?.firstOrNull?.result;
      return (result ?? '').toLowerCase() == 'true';
    } catch (_) {
      return false;
    }
  }

  Future<void> forceLogout() => _prefs.clearSession();
}
