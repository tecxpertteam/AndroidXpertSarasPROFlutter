import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../auth/data/models/common_api_response.dart';
import '../models/farmer_collection_models.dart';

abstract class FarmerCollectionRemoteDataSource {
  Future<FarmerCollListResponse> getFarmerList();

  Future<FarmerCollLedgerResponse> getLedger({
    required String fromDate,
    required String toDate,
    required String mpUploaderCode,
  });

  Future<CommonApiResponse> getShowRateAmountFlag();
}

class FarmerCollectionRemoteDataSourceImpl
    implements FarmerCollectionRemoteDataSource {
  FarmerCollectionRemoteDataSourceImpl({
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
  Future<FarmerCollListResponse> getFarmerList() async {
    final fields = await _authFields();
    fields.addAll({
      'MCCCode': _prefs.mccCode,
      'VLCUploaderCode': _prefs.vlcCodeUploader,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mpGetListWithAll,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty farmer collection list response');
    return FarmerCollListResponse.fromJson(data);
  }

  @override
  Future<FarmerCollLedgerResponse> getLedger({
    required String fromDate,
    required String toDate,
    required String mpUploaderCode,
  }) async {
    final fields = await _authFields();
    fields.addAll({
      'MCCCode': _prefs.mccCode,
      'FromDate': fromDate,
      'ToDate': toDate,
      'VLCUploaderCode': _prefs.vlcCodeUploader,
      'MPUploaderCode': mpUploaderCode,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mpGetLedger,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty farmer ledger response');
    return FarmerCollLedgerResponse.fromJson(data);
  }

  @override
  Future<CommonApiResponse> getShowRateAmountFlag() async {
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getCommonApi,
      fields: {
        'Key': EnvConfig.appKey,
        'strType': ApiParams.showRateAmountFarmerCollection,
        'strCode': ApiParams.showRateAmountFarmerCollection,
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty show rate/amount flag response');
    return CommonApiResponse.fromJson(data);
  }
}
