import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../models/ledger_report_models.dart';

abstract class LedgerReportRemoteDataSource {
  Future<PaymentCycleResponse> getPaymentCycle({
    required String mccCode,
    required String fromDate,
  });

  Future<LedgerReportResponse> getLedger({
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcUploaderCode,
  });
}

class LedgerReportRemoteDataSourceImpl implements LedgerReportRemoteDataSource {
  LedgerReportRemoteDataSourceImpl({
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

  @override
  Future<LedgerReportResponse> getLedger({
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcUploaderCode,
  }) async {
    final fields = await _authFields();
    fields.addAll({
      'FromDate': fromDate,
      'ToDate': toDate,
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcUploaderCode,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getVendorCustomerLedger,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetVendorCustomerLedger response');
    return LedgerReportResponse.fromJson(data);
  }
}
