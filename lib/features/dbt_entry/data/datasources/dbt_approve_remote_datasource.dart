import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/approved_dbt_models.dart';
import '../models/dbt_approve_models.dart';
import '../models/dbt_entry_models.dart';

abstract class DbtApproveRemoteDataSource {
  Future<PaymentCycleResponse> getPaymentCycle({
    required String mccCode,
    required String fromDate,
  });

  Future<DbtDcsRecoStatusResponse> getRecoStatus({
    required String vlcCode,
    required String fromDate,
    required String toDate,
  });

  Future<MessageRulesResponse> getCustomMessages();

  Future<DayWiseApproveResponse> dayWiseApprove({
    required String vlcCode,
    required String pkId,
    required String latitude,
    required String longitude,
    required String address,
  });
}

class DbtApproveRemoteDataSourceImpl implements DbtApproveRemoteDataSource {
  DbtApproveRemoteDataSourceImpl({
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

  Future<Map<String, dynamic>> _post(
    String path,
    Map<String, dynamic> extra,
  ) async {
    final fields = await _baseFields();
    fields.addAll(extra);
    final response = await _client.postFormSession<Map<String, dynamic>>(
      path,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty response from $path');
    return data;
  }

  @override
  Future<PaymentCycleResponse> getPaymentCycle({
    required String mccCode,
    required String fromDate,
  }) async {
    final data = await _post(ApiEndpoints.paymentLifeCycle, {
      'MCCCode': mccCode,
      'FromDate': fromDate,
    });
    return PaymentCycleResponse.fromJson(data);
  }

  @override
  Future<DbtDcsRecoStatusResponse> getRecoStatus({
    required String vlcCode,
    required String fromDate,
    required String toDate,
  }) async {
    final data = await _post(ApiEndpoints.dayWiseDbtRecoStatus, {
      'VLCUploaderCode': vlcCode,
      'FromDate': fromDate,
      'ToDate': toDate,
    });
    return DbtDcsRecoStatusResponse.fromJson(data);
  }

  @override
  Future<MessageRulesResponse> getCustomMessages() async {
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.dayWiseDbtCustomMessage,
      fields: {'Key': EnvConfig.appKey},
    );
    final data = response.data;
    if (data == null) throw Exception('Empty custom message response');
    return MessageRulesResponse.fromJson(data);
  }

  @override
  Future<DayWiseApproveResponse> dayWiseApprove({
    required String vlcCode,
    required String pkId,
    required String latitude,
    required String longitude,
    required String address,
  }) async {
    final data = await _post(ApiEndpoints.dayWiseDbtApprove, {
      'VLCUploaderCode': vlcCode,
      'PKID': pkId,
      'LocLatitude': latitude,
      'LocLongitude': longitude,
      'LocAddress': address,
      'Source': 'M',
    });
    return DayWiseApproveResponse.fromJson(data);
  }
}
