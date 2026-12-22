import 'dart:convert';

import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../auth/data/models/common_api_response.dart';
import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../models/farmer_shift_models.dart';

abstract class FarmerShiftRemoteDataSource {
  Future<MpActiveListResponse> getActiveFarmers({
    required String mccCode,
    required String vlcCode,
  });

  Future<CommonApiResponse> getFixedParameter({
    required String strType,
    required String strCode,
  });

  Future<FatSnfResponse> getQtyFatSnf({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
  });

  Future<ShiftSummaryResponse> getShiftSummary({
    required String mccCode,
    required String vlcCode,
    required String date,
    required String shift,
  });

  Future<ShiftTotalResponse> getShiftSummaryTotal({
    required String mccCode,
    required String vlcCode,
    required String date,
    required String shift,
  });

  Future<ShiftDeleteResponse> deleteData({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
  });

  Future<ShiftBulkSaveResponse> saveBulk({
    required String mccCode,
    required String vlcCode,
    required String currentUserCode,
    required List<Map<String, dynamic>> jsonData,
  });

  /// IoT shift windows (`GetFixedParameterDCSMilkCollection`).
  Future<Map<String, dynamic>> getFixedParameterDcsMilkCollection();

  /// IoT single-row save (`MPSaveData` / native `FinalSubmitDTO`).
  Future<Map<String, dynamic>> saveMpData({
    required String mccCode,
    required String vlcCode,
    required String currentUserCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
    required String qty,
    required String fat,
    required String snf,
    required String currentLat,
    required String currentLong,
    required String uom,
  });
}

class FarmerShiftRemoteDataSourceImpl implements FarmerShiftRemoteDataSource {
  FarmerShiftRemoteDataSourceImpl({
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

  Future<Map<String, dynamic>> _post(
    String path,
    Map<String, dynamic> extra,
  ) async {
    final fields = await _authFields();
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
  Future<CommonApiResponse> getFixedParameter({
    required String strType,
    required String strCode,
  }) async {
    final data = await _post(ApiEndpoints.getCommonApi, {
      'strType': strType,
      'strCode': strCode,
    });
    return CommonApiResponse.fromJson(data);
  }

  @override
  Future<FatSnfResponse> getQtyFatSnf({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
  }) async {
    final data = await _post(ApiEndpoints.mpGetQtyFatSnf, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'MPUploaderCode': mpUploaderCode,
      'Date': date,
      'Shift': shift,
      'MilkType': milkType,
    });
    return FatSnfResponse.fromJson(data);
  }

  @override
  Future<ShiftSummaryResponse> getShiftSummary({
    required String mccCode,
    required String vlcCode,
    required String date,
    required String shift,
  }) async {
    final data = await _post(ApiEndpoints.mpGetShiftSummary, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'Date': date,
      'Shift': shift,
    });
    return ShiftSummaryResponse.fromJson(data);
  }

  @override
  Future<ShiftTotalResponse> getShiftSummaryTotal({
    required String mccCode,
    required String vlcCode,
    required String date,
    required String shift,
  }) async {
    final data = await _post(ApiEndpoints.mpGetShiftSummaryTotal, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'Date': date,
      'Shift': shift,
    });
    return ShiftTotalResponse.fromJson(data);
  }

  @override
  Future<ShiftDeleteResponse> deleteData({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
  }) async {
    final data = await _post(ApiEndpoints.mpDeleteData, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'MPUploaderCode': mpUploaderCode,
      'Date': date,
      'Shift': shift,
      'MilkType': milkType,
    });
    return ShiftDeleteResponse.fromJson(data);
  }

  @override
  Future<ShiftBulkSaveResponse> saveBulk({
    required String mccCode,
    required String vlcCode,
    required String currentUserCode,
    required List<Map<String, dynamic>> jsonData,
  }) async {
    final recordsWithSource = jsonData
        .map((record) => {...record, 'Source': 'M'})
        .toList();
    final data = await _post(ApiEndpoints.vlcDataUploader, {
      'CurrentUserCode': currentUserCode,
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'JSonData': jsonEncode(recordsWithSource),
      'isBulkEntry': false,
    });
    return ShiftBulkSaveResponse.fromJson(data);
  }

  @override
  Future<Map<String, dynamic>> getFixedParameterDcsMilkCollection() {
    return _post(ApiEndpoints.getFixedParameterDcsMilkCollection, {});
  }

  @override
  Future<Map<String, dynamic>> saveMpData({
    required String mccCode,
    required String vlcCode,
    required String currentUserCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
    required String qty,
    required String fat,
    required String snf,
    required String currentLat,
    required String currentLong,
    required String uom,
  }) {
    return _post(ApiEndpoints.mpSaveData, {
      'CurrentUserCode': currentUserCode,
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'MPUploaderCode': mpUploaderCode,
      'Date': date,
      'Shift': shift,
      'MilkType': milkType,
      'Qty': qty,
      'FAT': fat,
      'SNF': snf,
      'CurrentLat': currentLat,
      'CurrentLong': currentLong,
      'UOM': uom,
      'Source': 'M',
    });
  }
}
