import 'dart:convert';

import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../auth/data/models/common_api_response.dart';
import '../../../bmc_truck_sheet/data/models/bmc_truck_sheet_models.dart';
import '../models/collection_entry_models.dart';

abstract class CollectionEntryRemoteDataSource {
  Future<ShiftListResponse> getVlcListWithShift({required String mccCode});

  Future<VlcListOtherResponse> getVlcListOfOthersBmc({required String mccCode});

  /// Native `callGetButton` — `GetFixedParameter` Add Post functionality.
  Future<CommonApiResponse> getAddPostFunctionality();

  Future<DcsMobileGetResponse> getDcsMobileData({
    required String mccCode,
    required String iDate,
  });

  Future<DcsMobileSaveResponse> saveDcsMobileData({
    required Map<String, dynamic> jsonData,
  });

  Future<BmcDcsFixedParamResponse> getFixedParameterBmcDcs();

  Future<ServerDateTimeResponse> getServerDateTime();

  Future<BmcBulkRouteResponse> getBmcBulkRoutes({required String mccCode});

  Future<BmcSaveResponse> saveBmcTrip({required Map<String, dynamic> jsonData});

  Future<BmcGetDataResponse> getBmcTripData({
    required String mccCode,
    required String routeCode,
    required String iDate,
    required String tripNo,
  });

  Future<BmcTruckSheetResponse> getBmcDcsDayData({
    required String mccCode,
    required String iDate,
  });

  Future<BmcDcsSaveResponse> saveBmcDcsDay({
    required Map<String, dynamic> jsonData,
  });

  Future<BmcDcsPostResponse> postBmcDcsDay({required String pkId});

  Future<BmcSiloDetailResponse> getBmcSiloDetail({required String mccCode});

  Future<BmcSiloQtyFromGazeResponse> getBmcSiloQtyFromGaze({
    required String gazeReadingCode,
    required String reading,
  });

  Future<TankerListResponse> getAllTankerList({required String mccCode});
}

class CollectionEntryRemoteDataSourceImpl
    implements CollectionEntryRemoteDataSource {
  CollectionEntryRemoteDataSourceImpl({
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
  Future<ShiftListResponse> getVlcListWithShift({
    required String mccCode,
  }) async {
    final fields = await _authFields();
    fields['MCCCode'] = mccCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getVlcListWithShift,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetVLCListWithShift response');
    return ShiftListResponse.fromJson(data);
  }

  @override
  Future<VlcListOtherResponse> getVlcListOfOthersBmc({
    required String mccCode,
  }) async {
    final fields = await _authFields();
    fields['MCCCode'] = mccCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getVlcListOfOthersBmc,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty GetVLCListOfOthersBMC response');
    }
    return VlcListOtherResponse.fromJson(data);
  }

  @override
  Future<CommonApiResponse> getAddPostFunctionality() async {
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getCommonApi,
      fields: {
        'Key': EnvConfig.appKey,
        'strType': ApiParams.collectionEntrySettings,
        'strCode': ApiParams.addPostFunctionality,
      },
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty GetFixedParameter Add Post response');
    }
    return CommonApiResponse.fromJson(data);
  }

  @override
  Future<DcsMobileGetResponse> getDcsMobileData({
    required String mccCode,
    required String iDate,
  }) async {
    final fields = await _authFields();
    fields['MCC_Code'] = mccCode;
    fields['IDate'] = iDate;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.dcsMobileGetData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty MilkcollectionDCSMobileGetData response');
    }
    return DcsMobileGetResponse.fromJson(data);
  }

  @override
  Future<DcsMobileSaveResponse> saveDcsMobileData({
    required Map<String, dynamic> jsonData,
  }) async {
    final fields = await _authFields();
    fields['JsonData'] = jsonEncode(jsonData);
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.dcsMobileSaveData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty MilkcollectionDCSMobileSaveData response');
    }
    return DcsMobileSaveResponse.fromJson(data);
  }

  @override
  Future<BmcDcsFixedParamResponse> getFixedParameterBmcDcs() async {
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getFixedParameterBmcDcs,
      fields: {'Key': EnvConfig.appKey},
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetFixedParameterBMCDCS response');
    return BmcDcsFixedParamResponse.fromJson(data);
  }

  @override
  Future<ServerDateTimeResponse> getServerDateTime() async {
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getServerDateTime,
      fields: {'Key': EnvConfig.appKey},
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetServerDateTime response');
    return ServerDateTimeResponse.fromJson(data);
  }

  @override
  Future<BmcBulkRouteResponse> getBmcBulkRoutes({
    required String mccCode,
  }) async {
    final fields = await _authFields();
    fields['MCC_Code'] = mccCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.milkCollectionBmcGetBulkRoute,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty MilkcollectionBMCDCSGetBulkRoute response');
    }
    return BmcBulkRouteResponse.fromJson(data);
  }

  @override
  Future<BmcSaveResponse> saveBmcTrip({
    required Map<String, dynamic> jsonData,
  }) async {
    final fields = await _authFields();
    fields['JSonData'] = jsonEncode(jsonData);
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.milkCollectionBmcSaveData,
      fields: fields,
    );
    final data = response.data;
    if (data == null)
      throw Exception('Empty MilkcollectionBMCSaveData response');
    return BmcSaveResponse.fromJson(data);
  }

  @override
  Future<BmcGetDataResponse> getBmcTripData({
    required String mccCode,
    required String routeCode,
    required String iDate,
    required String tripNo,
  }) async {
    final fields = await _authFields();
    fields['MCC_Code'] = mccCode;
    fields['Route_Code'] = routeCode;
    fields['IDate'] = iDate;
    fields['Trip_No'] = tripNo;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.milkCollectionBmcGetData,
      fields: fields,
    );
    final data = response.data;
    if (data == null)
      throw Exception('Empty MilkcollectionBMCGetData response');
    return BmcGetDataResponse.fromJson(data);
  }

  @override
  Future<BmcTruckSheetResponse> getBmcDcsDayData({
    required String mccCode,
    required String iDate,
  }) async {
    final fields = await _authFields();
    fields['MCC_Code'] = mccCode;
    fields['IDate'] = iDate;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.milkCollectionBmcDcsGetData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty MilkcollectionBMCDCSGetData response');
    }
    return BmcTruckSheetResponse.fromJson(data);
  }

  @override
  Future<BmcDcsSaveResponse> saveBmcDcsDay({
    required Map<String, dynamic> jsonData,
  }) async {
    final fields = await _authFields();
    fields['JSonData'] = jsonEncode(jsonData);
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.milkCollectionBmcDcsSaveData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty MilkcollectionBMCDCSSaveData response');
    }
    return BmcDcsSaveResponse.fromJson(data);
  }

  @override
  Future<BmcDcsPostResponse> postBmcDcsDay({required String pkId}) async {
    final fields = await _authFields();
    fields['PKID'] = pkId;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.milkCollectionBmcDcsPostData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty MilkcollectionBMCDCSPostData response');
    }
    return BmcDcsPostResponse.fromJson(data);
  }

  @override
  Future<BmcSiloDetailResponse> getBmcSiloDetail({
    required String mccCode,
  }) async {
    final fields = await _authFields();
    fields['MCCCode'] = mccCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getBmcSiloDetail,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetBMCSiloDetail response');
    return BmcSiloDetailResponse.fromJson(data);
  }

  @override
  Future<BmcSiloQtyFromGazeResponse> getBmcSiloQtyFromGaze({
    required String gazeReadingCode,
    required String reading,
  }) async {
    final fields = await _authFields();
    fields['GazeReadingCode'] = gazeReadingCode;
    fields['Reading'] = reading;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getBmcSiloQtyFromGaze,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetBMCSiloQtyFromGaze response');
    return BmcSiloQtyFromGazeResponse.fromJson(data);
  }

  @override
  Future<TankerListResponse> getAllTankerList({required String mccCode}) async {
    final fields = await _authFields();
    fields['MCCCode'] = mccCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getAllTankerList,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetAllTankerList response');
    return TankerListResponse.fromJson(data);
  }
}
