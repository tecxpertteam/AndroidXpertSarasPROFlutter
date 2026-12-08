import 'dart:convert';

import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/cattle_models.dart';

abstract class CattleRemoteDataSource {
  Future<CattleListResponse> getCattleList({required String mpCode});

  Future<CattleSaveResponse> saveCattleData({
    required String milchAnimalCount,
    required List<Map<String, dynamic>> jsonData,
  });
}

class CattleRemoteDataSourceImpl implements CattleRemoteDataSource {
  CattleRemoteDataSourceImpl({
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
  Future<CattleListResponse> getCattleList({required String mpCode}) async {
    final fields = await _authFields();
    fields['MPCode'] = mpCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.farmerCattleGetList,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty FarmerCattleGetList response');
    return CattleListResponse.fromJson(data);
  }

  @override
  Future<CattleSaveResponse> saveCattleData({
    required String milchAnimalCount,
    required List<Map<String, dynamic>> jsonData,
  }) async {
    final fields = await _authFields();
    fields['MilchAnimalCount'] = milchAnimalCount;
    fields['JSonData'] = jsonEncode(jsonData);
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.farmerCattleSaveData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty FarmerCattleSaveData response');
    return CattleSaveResponse.fromJson(data);
  }
}
