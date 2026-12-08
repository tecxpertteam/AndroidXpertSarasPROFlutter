import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/json_response.dart';
import '../../../../core/services/device_identity_service.dart';
import '../models/common_api_response.dart';
import '../models/location_response.dart';
import '../models/login_response.dart';

abstract class AuthRemoteDataSource {
  Future<LocationResponseData> getLocations();

  Future<LoginResponse> login({
    required String userId,
    required String password,
  });

  Future<CommonApiResponse> getFixedParameter({
    required String strType,
    required String strCode,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({
    required DioClient client,
    required DeviceIdentityService deviceIdentityService,
  }) : _client = client,
       _deviceIdentityService = deviceIdentityService;

  final DioClient _client;
  final DeviceIdentityService _deviceIdentityService;

  @override
  Future<LocationResponseData> getLocations() async {
    final response = await _client.postFormStatic<Map<String, dynamic>>(
      ApiEndpoints.getLocation,
      fields: {'Key': EnvConfig.appKey},
    );
    final data = response.data;
    if (data == null) throw Exception('Empty location response');
    return LocationResponseData.fromJson(data);
  }

  @override
  Future<LoginResponse> login({
    required String userId,
    required String password,
  }) async {
    final device = await _deviceIdentityService.getIdentity();
    final packageInfo = await PackageInfo.fromPlatform();
    // Native sends BuildConfig.VERSION_CODE as APPVersion.
    final versionCode = packageInfo.buildNumber;

    final response = await _client.postFormSession<dynamic>(
      ApiEndpoints.login,
      fields: {
        'Key': EnvConfig.appKey,
        'APPName': EnvConfig.appPackage,
        'APPVersion': versionCode,
        'APPUserCode': userId,
        'APPUserPwd': password,
        'UserID': userId,
        'Pwd': password,
        'AndroidSecureID': device.androidSecureId,
        'AndroidDeviceMfg': device.deviceMfg,
        'AndroidOSVersion': device.osVersion,
      },
    );
    final data = JsonResponse.asMap(response.data);
    if (data == null) throw const ParsingException('Empty login response');
    return LoginResponse.fromJson(data);
  }

  @override
  Future<CommonApiResponse> getFixedParameter({
    required String strType,
    required String strCode,
  }) async {
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getCommonApi,
      fields: {'Key': EnvConfig.appKey, 'strType': strType, 'strCode': strCode},
    );
    final data = response.data;
    if (data == null) throw Exception('Empty common API response');
    return CommonApiResponse.fromJson(data);
  }
}
