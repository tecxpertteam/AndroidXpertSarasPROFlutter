import 'dart:convert';

import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../dbt_entry/data/models/dbt_admin_models.dart';
import '../models/dcs_masters_models.dart';

abstract class DcsMastersRemoteDataSource {
  Future<NewVlcListResponse> getVlcList({required String mccCode});

  Future<DcsMasterDetailResponse> getMasterData({
    required String vlcUploaderCode,
  });

  Future<MccListResponse> getMccList();

  Future<DcsMasterSaveResponse> saveMasterData({
    required Map<String, dynamic> jsonData,
  });
}

class DcsMastersRemoteDataSourceImpl implements DcsMastersRemoteDataSource {
  DcsMastersRemoteDataSourceImpl({
    required DioClient client,
    required PrefsService prefs,
  }) : _client = client,
       _prefs = prefs;

  final DioClient _client;
  final PrefsService _prefs;

  Future<Map<String, dynamic>> _authFields() async {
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
    final fields = await _authFields();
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
  Future<DcsMasterDetailResponse> getMasterData({
    required String vlcUploaderCode,
  }) async {
    final fields = await _authFields();
    fields['VLCUploaderCode'] = vlcUploaderCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.vspVlcMasterGetData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty VSPVLCMasterGetData response');
    return DcsMasterDetailResponse.fromJson(data);
  }

  @override
  Future<MccListResponse> getMccList() async {
    final fields = await _authFields();
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mccGetList,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty MCCGetList response');
    return MccListResponse.fromJson(data);
  }

  @override
  Future<DcsMasterSaveResponse> saveMasterData({
    required Map<String, dynamic> jsonData,
  }) async {
    final fields = await _authFields();
    fields['JSonData'] = jsonEncode(jsonData);
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.vspVlcMasterSaveData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty VSPVLCMasterSaveData response');
    return DcsMasterSaveResponse.fromJson(data);
  }
}
