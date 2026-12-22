import 'dart:async';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../../core/services/session_manager.dart';
import '../../domain/entities/login_session.dart';
import '../../domain/entities/union_location.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/location_response.dart';
import '../union_locations_cache.dart';

class AuthRepositoryImpl with BaseRepository implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required PrefsService prefs,
    required DioClient dioClient,
    required SessionManager sessionManager,
    required UnionLocationsCache unionCache,
  }) : _remote = remoteDataSource,
       _prefs = prefs,
       _dioClient = dioClient,
       _sessionManager = sessionManager,
       _unionCache = unionCache;

  final AuthRemoteDataSource _remote;
  final PrefsService _prefs;
  final DioClient _dioClient;
  final SessionManager _sessionManager;
  final UnionLocationsCache _unionCache;

  List<UnionLocation> _mapLovingResponse(LocationResponseData response) {
    if (response.loving.isEmpty) {
      throw const ServerException(message: 'Unable to load unions');
    }
    if (response.loving.first.result?.toLowerCase() != 'true') {
      throw const ServerException(message: 'Unable to load unions');
    }
    return response.loving
        .where(
          (e) => (e.code ?? '').isNotEmpty && (e.locationName ?? '').isNotEmpty,
        )
        .map(
          (e) => UnionLocation(
            code: e.code!,
            name: e.locationName!,
            result: e.result,
          ),
        )
        .toList();
  }

  Future<List<UnionLocation>> _fetchLocationsRemote() {
    return safeApiCall(() async {
      final response = await _remote.getLocations().timeout(
        const Duration(seconds: 8),
        onTimeout: () =>
            throw const NetworkException('Union list request timed out'),
      );
      return _mapLovingResponse(response);
    });
  }

  @override
  Future<List<UnionLocation>> getLocations() async {
    final cached = _unionCache.load();
    final local = cached ?? await _unionCache.loadSeed();

    // Instant dropdown when VPN/DNS blocks the API (common on field devices).
    if (local != null) {
      if (cached == null) await _unionCache.save(local);
      unawaited(() async {
        try {
          final fresh = await _fetchLocationsRemote();
          await _unionCache.save(fresh);
        } catch (_) {}
      }());
      return local;
    }

    final locations = await _fetchLocationsRemote();
    await _unionCache.save(locations);
    return locations;
  }

  @override
  Future<void> selectLocation(UnionLocation location) {
    return safeApiCall(() async {
      final milkUrl = EnvConfig.buildMilkProcurementUrl(location.code);
      final posUrl = EnvConfig.buildPointOfSalesUrl(location.code);

      await _prefs.save(StorageKeys.prefBaseUrl, milkUrl);
      await _prefs.save(StorageKeys.prefPointOfSalesUrl, posUrl);
      await _prefs.save(StorageKeys.prefSelectedLocationCode, location.code);

      _dioClient.updateSessionBaseUrl(location.code);
    });
  }

  @override
  Future<bool> shouldShowForgotPassword() {
    return safeApiCall(() async {
      final response = await _remote
          .getFixedParameter(
            strType: ApiParams.forgotType,
            strCode: ApiParams.forgotCode,
          )
          .timeout(
            const Duration(seconds: 8),
            onTimeout: () => throw const NetworkException('Request timed out'),
          );
      final description = response.getFixedParameter?.firstOrNull?.description;
      return description == '1';
    });
  }

  @override
  Future<bool> isForceUpdateRequired(String versionCode) {
    return safeApiCall(() async {
      final response = await _remote
          .getFixedParameter(
            strType: ApiParams.androidAppVersion,
            strCode: ApiParams.androidAppPackage,
          )
          .timeout(
            const Duration(seconds: 8),
            onTimeout: () => throw const NetworkException('Request timed out'),
          );
      final description = response.getFixedParameter?.firstOrNull?.description;
      if (description == null || description == '0') return false;
      return description != versionCode;
    });
  }

  @override
  Future<LoginSession> login({
    required String userId,
    required String password,
  }) {
    return safeApiCall(() async {
      // Native checks multi-login setting, then always proceeds to login
      // (even when that setting call fails).
      try {
        await _remote.getFixedParameter(
          strType: ApiParams.stopMultipleLoginInApp,
          strCode: ApiParams.stopMultipleLoginInApp,
        );
      } catch (_) {
        // Match native Status.ERROR → still call login with device info.
      }

      final response = await _remote.login(userId: userId, password: password);
      final items = response.loginData;
      if (items == null || items.isEmpty) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'Invalid login credentials',
        );
      }

      final data = items.first;
      await _prefs.save(StorageKeys.prefMccCode, data.mccCode);
      await _prefs.save(StorageKeys.prefMccName, data.mccName);
      await _prefs.save(StorageKeys.prefUserAppType, data.userAppType);
      await _prefs.save(StorageKeys.prefVendorCode, data.vendorCode);
      await _prefs.save(
        StorageKeys.prefVlcCodeUploader,
        data.vlcCodeVlcUploader,
      );
      await _prefs.save(StorageKeys.prefVendorName, data.vendorName);
      await _prefs.save(StorageKeys.prefCurrentUserCode, data.currentUserCode);
      await _prefs.save(StorageKeys.prefCurrentUserName, data.currentUserName);
      await _prefs.save(
        StorageKeys.prefMccCodeVlcUploader,
        data.mccCodeVlcUploader,
      );
      await _prefs.save(
        StorageKeys.prefDcsMilkCollectionType,
        data.manualFarmerCollection,
      );
      await _prefs.save(StorageKeys.prefMpCode, data.mpCode);
      await _prefs.save(
        StorageKeys.prefMpCodeVlcUploader,
        data.mpCodeVlcUploader,
      );
      await _prefs.save(StorageKeys.prefMpName, data.mpName);
      await _prefs.save(StorageKeys.prefResult, data.result);
      await _prefs.save(StorageKeys.prefZoneCode, data.zoneCode);
      await _prefs.save(StorageKeys.prefZoneName, data.zoneName);
      await _prefs.save(StorageKeys.prefAppUserCode, userId);
      await _prefs.save(StorageKeys.prefAppUserPassword, password);
      await _prefs.save(StorageKeys.loginStatus, 'true');

      // Native LoginActivity.sessionUpdate — fire-and-forget; never block login.
      // ignore: unawaited_futures
      _sessionManager.registerSession(userCode: userId, password: password);

      return LoginSession(
        userAppType: data.userAppType ?? '',
        currentUserName: data.currentUserName ?? '',
        currentUserCode: data.currentUserCode ?? '',
        mccName: data.mccName ?? '',
        mccCode: data.mccCode ?? '',
      );
    });
  }

  @override
  Future<void> logout() {
    return safeApiCall(() => _prefs.clearSession());
  }

  @override
  Future<bool> isAuthenticated() async => _prefs.isLoggedIn;

  @override
  PostLoginDestination destinationFor(String userAppType) {
    return postLoginDestinationFor(userAppType);
  }
}
