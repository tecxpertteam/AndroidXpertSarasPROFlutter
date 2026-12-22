import 'dart:convert';

import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/approved_dbt_models.dart';
import '../models/dbt_entry_models.dart';

abstract class ApprovedDbtRemoteDataSource {
  Future<PaymentCycleResponse> getPaymentCycle({
    required String mccCode,
    required String fromDate,
  });

  Future<MpIncentiveBilledResponse> getBilledQty({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  });

  Future<ApproveBulkResponse> getBulkData({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
  });

  Future<BulkSaveResponse> saveBulkData({required String jsonData});

  Future<DayWiseApproveResponse> dayWiseApprove({
    required String vlcCode,
    required String pkId,
    required String latitude,
    required String longitude,
    required String address,
  });

  Future<SummaryResponse> getSummary({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  });

  String buildBulkJson({
    required String vlcCode,
    required String mccCode,
    required String fromDate,
    required String toDate,
    required List<BulkFarmerItem> farmers,
  });
}

class ApprovedDbtRemoteDataSourceImpl implements ApprovedDbtRemoteDataSource {
  ApprovedDbtRemoteDataSourceImpl({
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
  Future<MpIncentiveBilledResponse> getBilledQty({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  }) async {
    final data = await _post(ApiEndpoints.mpIncentiveBilledQty, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'FromDate': fromDate,
      'ToDate': toDate,
    });
    return MpIncentiveBilledResponse.fromJson(data);
  }

  @override
  Future<ApproveBulkResponse> getBulkData({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
  }) async {
    final data = await _post(ApiEndpoints.approvedGetDataBulk, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'FromDate': fromDate,
    });
    return ApproveBulkResponse.fromJson(data);
  }

  @override
  Future<BulkSaveResponse> saveBulkData({required String jsonData}) async {
    final data = await _post(ApiEndpoints.postBulkData, {'JSonData': jsonData});
    return BulkSaveResponse.fromJson(data);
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

  @override
  Future<SummaryResponse> getSummary({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  }) async {
    final data = await _post(ApiEndpoints.mpIncentiveEntrySummary, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'FromDate': fromDate,
      'ToDate': toDate,
    });
    return SummaryResponse.fromJson(data);
  }

  @override
  String buildBulkJson({
    required String vlcCode,
    required String mccCode,
    required String fromDate,
    required String toDate,
    required List<BulkFarmerItem> farmers,
  }) {
    final user = _prefs.getString(StorageKeys.prefAppUserCode);
    final pwd = _prefs.getString(StorageKeys.prefAppUserPassword);
    final list = farmers
        .map(
          (f) => {
            'APPUserCode': user,
            'APPUserPwd': pwd,
            'VLCUploaderCode': vlcCode,
            'MCCCode': mccCode,
            'MPUploaderCode': f.mpCodeVlcUploader,
            'FromDate': fromDate,
            'ToDate': toDate,
            'Qty': f.qty,
            'Source': 'M',
          },
        )
        .toList();
    return jsonEncode(list);
  }
}
