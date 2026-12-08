import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../models/rp_vlc_models.dart';

class RpVlcRemoteDataSource {
  RpVlcRemoteDataSource({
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

  Future<PaymentCycleResponse> getPaymentCycle({
    required String mccCode,
    required String fromDate,
  }) async {
    final fields = await _authFields();
    fields.addAll({'MCCCode': mccCode, 'FromDate': fromDate});
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.paymentLifeCycle,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty payment cycle response');
    return PaymentCycleResponse.fromJson(data);
  }

  Future<RpVlcListResponse> getRpVlcList({
    required String fromDate,
    required String toDate,
  }) async {
    final fields = await _authFields();
    fields.addAll({'FromDate': fromDate, 'ToDate': toDate});
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getRpVlcList,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty RP VLC list response');
    return RpVlcListResponse.fromJson(data);
  }
}
