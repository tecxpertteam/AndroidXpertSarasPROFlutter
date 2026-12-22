import 'dart:convert';

import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/dcs_demand_models.dart';

abstract class DcsDemandRemoteDataSource {
  Future<ItemCodeListResponse> getItemCodes();

  Future<ItemPriceResponse> getItemPrice({
    required String date,
    required String itemCode,
    required String itemUom,
  });

  Future<DcsDemandReportResponse> getDemandReport({
    required String vendorCode,
    required String fromDate,
    required String toDate,
  });

  Future<DcsApprovedDemandResponse> getApprovedReport({
    required String vendorCode,
    required String fromDate,
    required String toDate,
  });

  Future<DcsDemandSaveResponse> saveDemand({
    required String vendorCode,
    required String pkId,
    required List<Map<String, dynamic>> jsonData,
  });

  Future<GetDcsAddDemandDataResponse> getDcsAddDemandData({
    required String vendorCode,
    required String date,
  });

  Future<SaveDcsAddDemandResponse> saveDcsAddDemandData({
    required String vendorCode,
    required String date,
    required List<Map<String, dynamic>> jsonData,
  });
}

class DcsDemandRemoteDataSourceImpl implements DcsDemandRemoteDataSource {
  DcsDemandRemoteDataSourceImpl({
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
  Future<ItemCodeListResponse> getItemCodes() async {
    final data = await _post(ApiEndpoints.getItemCodeList, {});
    return ItemCodeListResponse.fromJson(data);
  }

  @override
  Future<ItemPriceResponse> getItemPrice({
    required String date,
    required String itemCode,
    required String itemUom,
  }) async {
    final data = await _post(ApiEndpoints.getItemPrice, {
      'strDate': date,
      'strItemCode': itemCode,
      'strItemUom': itemUom,
    });
    return ItemPriceResponse.fromJson(data);
  }

  @override
  Future<DcsDemandReportResponse> getDemandReport({
    required String vendorCode,
    required String fromDate,
    required String toDate,
  }) async {
    final data = await _post(ApiEndpoints.getDcsDemandReport, {
      'strVendorCode': vendorCode,
      'strFromDate': fromDate,
      'strToDate': toDate,
    });
    return DcsDemandReportResponse.fromJson(data);
  }

  @override
  Future<DcsApprovedDemandResponse> getApprovedReport({
    required String vendorCode,
    required String fromDate,
    required String toDate,
  }) async {
    final data = await _post(ApiEndpoints.getDcsDemandApprovedReport, {
      'strVendorCode': vendorCode,
      'strFromDate': fromDate,
      'strToDate': toDate,
    });
    return DcsApprovedDemandResponse.fromJson(data);
  }

  @override
  Future<DcsDemandSaveResponse> saveDemand({
    required String vendorCode,
    required String pkId,
    required List<Map<String, dynamic>> jsonData,
  }) async {
    final data = await _post(ApiEndpoints.dcsDemandSaveData, {
      'strVendorCode': vendorCode,
      'pkId': pkId,
      'JSonData': jsonEncode(jsonData),
    });
    return DcsDemandSaveResponse.fromJson(data);
  }

  @override
  Future<GetDcsAddDemandDataResponse> getDcsAddDemandData({
    required String vendorCode,
    required String date,
  }) async {
    final data = await _post(ApiEndpoints.getDcsAddDemandData, {
      'strVendorCode': vendorCode,
      'strDate': date,
    });
    return GetDcsAddDemandDataResponse.fromJson(data);
  }

  @override
  Future<SaveDcsAddDemandResponse> saveDcsAddDemandData({
    required String vendorCode,
    required String date,
    required List<Map<String, dynamic>> jsonData,
  }) async {
    final data = await _post(ApiEndpoints.dcsAddDemandSaveData, {
      'strVendorCode': vendorCode,
      'strDate': date,
      'JSonData': jsonEncode(jsonData),
    });
    return SaveDcsAddDemandResponse.fromJson(data);
  }
}
