import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/farmer_profile_models.dart';

abstract class FarmerProfileRemoteDataSource {
  Future<FarmerProfileResponse> getProfile({required String mpCode});
}

class FarmerProfileRemoteDataSourceImpl
    implements FarmerProfileRemoteDataSource {
  FarmerProfileRemoteDataSourceImpl({
    required DioClient client,
    required PrefsService prefs,
  }) : _client = client,
       _prefs = prefs;

  final DioClient _client;
  final PrefsService _prefs;

  @override
  Future<FarmerProfileResponse> getProfile({required String mpCode}) async {
    final info = await PackageInfo.fromPlatform();
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.vspVlcMasterGetFarmerData,
      fields: {
        'Key': EnvConfig.appKey,
        'APPName': EnvConfig.appPackage,
        'APPVersion': info.buildNumber,
        'APPUserCode': _prefs.getString(StorageKeys.prefAppUserCode),
        'APPUserPwd': _prefs.getString(StorageKeys.prefAppUserPassword),
        'MPCode': mpCode,
      },
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty VSPVLCMasterGetFarmerData response');
    }
    return FarmerProfileResponse.fromJson(data);
  }
}
