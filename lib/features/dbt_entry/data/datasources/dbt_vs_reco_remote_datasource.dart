import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/dbt_entry_models.dart';
import '../models/dbt_vs_reco_models.dart';

abstract class DbtVsRecoRemoteDataSource {
  Future<PaymentCycleResponse> getPaymentCycle({
    required String mccCode,
    required String fromDate,
  });

  Future<MpIncentiveEntryVsRecoResponse> getVsReco({
    required String fromDate,
    required String toDate,
    required String zoneDcsWise,
    required String allMatchUnmatch,
  });
}

class DbtVsRecoRemoteDataSourceImpl implements DbtVsRecoRemoteDataSource {
  DbtVsRecoRemoteDataSourceImpl({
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
  Future<PaymentCycleResponse> getPaymentCycle({
    required String mccCode,
    required String fromDate,
  }) async {
    final fields = await _baseFields();
    fields.addAll({'MCCCode': mccCode, 'FromDate': fromDate});
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.paymentLifeCycle,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty payment cycle response');
    return PaymentCycleResponse.fromJson(data);
  }

  @override
  Future<MpIncentiveEntryVsRecoResponse> getVsReco({
    required String fromDate,
    required String toDate,
    required String zoneDcsWise,
    required String allMatchUnmatch,
  }) async {
    final fields = await _baseFields();
    fields.addAll({
      'FromDate': fromDate,
      'ToDate': toDate,
      'ZoneDcswise': zoneDcsWise,
      'AllMatchUnmatch': allMatchUnmatch,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mpIncentiveEntryVsReco,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty DBT Vs Reco response');
    return MpIncentiveEntryVsRecoResponse.fromJson(data);
  }
}
