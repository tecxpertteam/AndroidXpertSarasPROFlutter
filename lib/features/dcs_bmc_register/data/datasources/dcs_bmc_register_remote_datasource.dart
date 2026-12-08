import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/dcs_bmc_register_models.dart';

abstract class DcsBmcRegisterRemoteDataSource {
  Future<DcsRegisterResponse> getDcsRegister({
    required String fromDate,
    required String toDate,
    required String mccCode,
  });

  Future<TripRegisterResponse> getTripRegister({
    required String fromDate,
    required String toDate,
    required String mccCode,
  });

  Future<RetestingResponse> getRetestingReport({
    required String fromDate,
    required String toDate,
    required String mccCode,
  });

  Future<OwnBmcFatSnfResponse> getOwnBmcFatSnf({
    required String fromDate,
    required String toDate,
    required String mccCode,
  });
}

class DcsBmcRegisterRemoteDataSourceImpl
    implements DcsBmcRegisterRemoteDataSource {
  DcsBmcRegisterRemoteDataSourceImpl({
    required DioClient client,
    required PrefsService prefs,
  }) : _client = client,
       _prefs = prefs;

  final DioClient _client;
  final PrefsService _prefs;

  Future<Map<String, dynamic>> _fields({
    required String fromDate,
    required String toDate,
    required String mccCode,
  }) async {
    final info = await PackageInfo.fromPlatform();
    return {
      'Key': EnvConfig.appKey,
      'APPName': EnvConfig.appPackage,
      'APPVersion': info.buildNumber,
      'APPUserCode': _prefs.getString(StorageKeys.prefAppUserCode),
      'APPUserPwd': _prefs.getString(StorageKeys.prefAppUserPassword),
      'FromDate': fromDate,
      'ToDate': toDate,
      'MCCCode': mccCode,
    };
  }

  Future<Map<String, dynamic>> _post(
    String path, {
    required String fromDate,
    required String toDate,
    required String mccCode,
  }) async {
    final fields = await _fields(
      fromDate: fromDate,
      toDate: toDate,
      mccCode: mccCode,
    );
    final response = await _client.postFormSession<Map<String, dynamic>>(
      path,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty response from $path');
    return data;
  }

  @override
  Future<DcsRegisterResponse> getDcsRegister({
    required String fromDate,
    required String toDate,
    required String mccCode,
  }) async {
    final data = await _post(
      ApiEndpoints.milkCollectionBmcDcsGetRegisterDcs,
      fromDate: fromDate,
      toDate: toDate,
      mccCode: mccCode,
    );
    return DcsRegisterResponse.fromJson(data);
  }

  @override
  Future<TripRegisterResponse> getTripRegister({
    required String fromDate,
    required String toDate,
    required String mccCode,
  }) async {
    final data = await _post(
      ApiEndpoints.milkCollectionBmcDcsGetRegisterTrip,
      fromDate: fromDate,
      toDate: toDate,
      mccCode: mccCode,
    );
    return TripRegisterResponse.fromJson(data);
  }

  @override
  Future<RetestingResponse> getRetestingReport({
    required String fromDate,
    required String toDate,
    required String mccCode,
  }) async {
    final data = await _post(
      ApiEndpoints.milkCollectionBmcDcsGetRetestingReport,
      fromDate: fromDate,
      toDate: toDate,
      mccCode: mccCode,
    );
    return RetestingResponse.fromJson(data);
  }

  @override
  Future<OwnBmcFatSnfResponse> getOwnBmcFatSnf({
    required String fromDate,
    required String toDate,
    required String mccCode,
  }) async {
    final data = await _post(
      ApiEndpoints.milkCollectionBmcDcsOwnBmcReport,
      fromDate: fromDate,
      toDate: toDate,
      mccCode: mccCode,
    );
    return OwnBmcFatSnfResponse.fromJson(data);
  }
}
