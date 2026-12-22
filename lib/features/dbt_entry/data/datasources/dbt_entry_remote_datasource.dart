import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/dbt_entry_models.dart';

abstract class DbtEntryRemoteDataSource {
  Future<MpActiveListResponse> getActiveFarmers({
    required String mccCode,
    required String vlcCode,
  });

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

  Future<MpIncentiveEntryResponse> getFarmerQty({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
  });

  Future<SummaryResponse> getSummary({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  });

  Future<SubmitResponse> saveEntry({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String fromDate,
    required String toDate,
    required String qty,
    required String latitude,
    required String longitude,
    required String androidSecureId,
    required String deviceMfg,
    required String osVersion,
  });

  Future<DbtDeleteResponse> deleteEntry({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String fromDate,
    required String toDate,
  });
}

class DbtEntryRemoteDataSourceImpl implements DbtEntryRemoteDataSource {
  DbtEntryRemoteDataSourceImpl({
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
  Future<MpActiveListResponse> getActiveFarmers({
    required String mccCode,
    required String vlcCode,
  }) async {
    final data = await _post(ApiEndpoints.mpGetActiveList, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
    });
    return MpActiveListResponse.fromJson(data);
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
  Future<MpIncentiveEntryResponse> getFarmerQty({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
  }) async {
    final data = await _post(ApiEndpoints.mpIncentiveEntryGetQty, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'MPUploaderCode': mpUploaderCode,
      'Date': date,
    });
    return MpIncentiveEntryResponse.fromJson(data);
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
  Future<SubmitResponse> saveEntry({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String fromDate,
    required String toDate,
    required String qty,
    required String latitude,
    required String longitude,
    required String androidSecureId,
    required String deviceMfg,
    required String osVersion,
  }) async {
    final data = await _post(ApiEndpoints.mpIncentiveSaveData, {
      'CurrentUserCode': _prefs.currentUserCode,
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'MPUploaderCode': mpUploaderCode,
      'FromDate': fromDate,
      'ToDate': toDate,
      'Qty': qty,
      'Latitude': latitude,
      'Longitude': longitude,
      'ANDROID_SECURE_ID': androidSecureId,
      'ANDROID_DEVICE_MODEL_MANUFACTURER': deviceMfg,
      'ANDROID_DEVICE_OS_VERSION': osVersion,
      'Source': 'M',
    });
    return SubmitResponse.fromJson(data);
  }

  @override
  Future<DbtDeleteResponse> deleteEntry({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String fromDate,
    required String toDate,
  }) async {
    final data = await _post(ApiEndpoints.mpIncentiveDeleteData, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'MPUploaderCode': mpUploaderCode,
      'FromDate': fromDate,
      'ToDate': toDate,
      'Source': 'M',
    });
    return DbtDeleteResponse.fromJson(data);
  }
}
