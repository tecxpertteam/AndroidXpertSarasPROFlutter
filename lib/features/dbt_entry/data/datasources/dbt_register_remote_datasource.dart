import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../auth/data/models/common_api_response.dart';
import '../models/dbt_entry_models.dart';
import '../models/dbt_register_models.dart';

abstract class DbtRegisterRemoteDataSource {
  Future<CommonApiResponse> getSkipPaymentCycleFlag();

  Future<PaymentCycleResponse> getPaymentCycle({
    required String mccCode,
    required String fromDate,
  });

  Future<DbtGetSummaryResponse> getSummary({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  });

  Future<DbtMonthlyResponse> getMonthlyReport({
    required String mpCode,
    required String fromDate,
    required String toDate,
  });
}

class DbtRegisterRemoteDataSourceImpl implements DbtRegisterRemoteDataSource {
  DbtRegisterRemoteDataSourceImpl({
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
  Future<CommonApiResponse> getSkipPaymentCycleFlag() async {
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getCommonApi,
      fields: {
        'Key': EnvConfig.appKey,
        'strType': ApiParams.androidMpEntry,
        'strCode': ApiParams.skipPaymentCycle,
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty Skip Payment Cycle response');
    return CommonApiResponse.fromJson(data);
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
  Future<DbtGetSummaryResponse> getSummary({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  }) async {
    final fields = await _baseFields();
    // Native: when MCC == ALL, send empty MCC/VLC.
    final isAll = mccCode.toUpperCase() == 'ALL';
    fields.addAll({
      'MCCCode': isAll ? '' : mccCode,
      'VLCUploaderCode': isAll ? '' : vlcCode,
      'FromDate': fromDate,
      'ToDate': toDate,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mpIncentiveEntryGetSummary,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty DBT summary response');
    return DbtGetSummaryResponse.fromJson(data);
  }

  @override
  Future<DbtMonthlyResponse> getMonthlyReport({
    required String mpCode,
    required String fromDate,
    required String toDate,
  }) async {
    final fields = await _baseFields();
    fields.addAll({'MPCode': mpCode, 'FromDate': fromDate, 'ToDate': toDate});
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.dbtMonthFarmerMilkPurchaseRegister,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty DBT monthly report response');
    return DbtMonthlyResponse.fromJson(data);
  }
}
