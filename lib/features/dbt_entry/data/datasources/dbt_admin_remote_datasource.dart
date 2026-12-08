import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../auth/data/models/common_api_response.dart';
import '../models/dbt_admin_models.dart';

abstract class DbtAdminRemoteDataSource {
  Future<NewVlcListResponse> getVlcList({required String mccCode});

  Future<VlcListAllResponse> getVlcListAll({required String mccCode});

  Future<CommonApiResponse> getMultipleScreenAdminFlag();
}

class DbtAdminRemoteDataSourceImpl implements DbtAdminRemoteDataSource {
  DbtAdminRemoteDataSourceImpl({
    required DioClient client,
    required PrefsService prefs,
  }) : _client = client,
       _prefs = prefs;

  final DioClient _client;
  final PrefsService _prefs;

  Future<Map<String, dynamic>> _baseFields() async {
    final info = await PackageInfo.fromPlatform();
    return {
      'Key': EnvConfig.appKey,
      'APPName': EnvConfig.appPackage,
      'APPVersion': info.buildNumber,
      'APPUserCode': _prefs.getString(StorageKeys.prefAppUserCode),
      'APPUserPwd': _prefs.getString(StorageKeys.prefAppUserPassword),
    };
  }

  @override
  Future<NewVlcListResponse> getVlcList({required String mccCode}) async {
    final fields = await _baseFields();
    fields['MCCCode'] = mccCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getVlcList,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetVLCList response');
    return NewVlcListResponse.fromJson(data);
  }

  @override
  Future<VlcListAllResponse> getVlcListAll({required String mccCode}) async {
    final fields = await _baseFields();
    fields['MCCCode'] = mccCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getVlcListAll,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetVLCListWithALL response');
    return VlcListAllResponse.fromJson(data);
  }

  @override
  Future<CommonApiResponse> getMultipleScreenAdminFlag() async {
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getCommonApi,
      fields: {
        'Key': EnvConfig.appKey,
        'strType': ApiParams.androidMpEntry,
        'strCode': ApiParams.multipleScreenAdmin,
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty Multiple Screen Admin response');
    return CommonApiResponse.fromJson(data);
  }
}
