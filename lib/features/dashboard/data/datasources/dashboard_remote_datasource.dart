import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../auth/data/models/common_api_response.dart';
import '../models/banner_models.dart';
import '../models/customer_care_models.dart';

abstract class DashboardRemoteDataSource {
  Future<CommonApiResponse> getFixedParameter({
    required String strType,
    required String strCode,
  });

  Future<CustomerCareResponse> getCustomerCare();

  Future<BannerResponse> getLedgerDashboard({required String vlcUploaderCode});
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  DashboardRemoteDataSourceImpl({
    required DioClient client,
    required PrefsService prefs,
  }) : _client = client,
       _prefs = prefs;

  final DioClient _client;
  final PrefsService _prefs;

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
    if (data == null) throw Exception('Empty dashboard settings response');
    return CommonApiResponse.fromJson(data);
  }

  @override
  Future<CustomerCareResponse> getCustomerCare() async {
    final info = await PackageInfo.fromPlatform();
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getCustomerCareDetail,
      fields: {
        'Key': EnvConfig.appKey,
        'APPName': EnvConfig.appPackage,
        'APPVersion': info.buildNumber,
        'APPUserCode': _prefs.getString(StorageKeys.prefAppUserCode),
        'APPUserPwd': _prefs.getString(StorageKeys.prefAppUserPassword),
        // Native DashBoardActivity hardcodes AppType "P".
        'AppType': 'P',
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetCustomerCareDetail response');
    return CustomerCareResponse.fromJson(data);
  }

  @override
  Future<BannerResponse> getLedgerDashboard({
    required String vlcUploaderCode,
  }) async {
    final info = await PackageInfo.fromPlatform();
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getLedgerDashboard,
      fields: {
        'Key': EnvConfig.appKey,
        'APPName': EnvConfig.appPackage,
        'APPVersion': info.buildNumber,
        'APPUserCode': _prefs.getString(StorageKeys.prefAppUserCode),
        'APPUserPwd': _prefs.getString(StorageKeys.prefAppUserPassword),
        'VLCUploaderCode': vlcUploaderCode,
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetLedgerDashboard response');
    return BannerResponse.fromJson(data);
  }
}
