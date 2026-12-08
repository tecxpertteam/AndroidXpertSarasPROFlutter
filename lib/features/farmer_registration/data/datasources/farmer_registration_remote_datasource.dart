import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../auth/data/models/common_api_response.dart';
import '../models/farmer_registration_models.dart';

abstract class FarmerRegistrationRemoteDataSource {
  Future<FarmerListResponse> getFarmerList();

  Future<FarmerDetailResponse> getFarmerDetails({required String mpCode});

  Future<List<MasterOption>> getCastCategory();

  Future<List<MasterOption>> getDistricts();

  Future<List<MasterOption>> getZones();

  Future<List<MasterOption>> getBlocks();

  Future<List<MasterOption>> getVillages();

  Future<List<MasterOption>> getPanchayats();

  Future<List<MasterOption>> getSamitis();

  Future<List<MasterOption>> getVidhanSabhas();

  Future<CommonApiResponse> getFixedParameter({
    required String strType,
    required String strCode,
  });

  Future<String?> lookupBankName({required String ifsc});

  Future<FarmerSaveResponse> saveMasterData(FarmerSaveRequest request);
}

class FarmerRegistrationRemoteDataSourceImpl
    implements FarmerRegistrationRemoteDataSource {
  FarmerRegistrationRemoteDataSourceImpl({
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

  List<MasterOption> _parseMasterList(
    Map<String, dynamic> data,
    String arrayKey,
  ) {
    final raw = data[arrayKey];
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((e) => MasterOption.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<List<MasterOption>> _getMasterList(
    String endpoint,
    String arrayKey,
  ) async {
    final fields = await _authFields();
    final response = await _client.postFormSession<Map<String, dynamic>>(
      endpoint,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty $endpoint response');
    return _parseMasterList(data, arrayKey);
  }

  @override
  Future<FarmerListResponse> getFarmerList() async {
    final fields = await _authFields();
    fields.addAll({
      'MCCCode': _prefs.mccCode,
      'VLCUploaderCode': _prefs.vlcCodeUploader,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mpGetList,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty farmer list response');
    return FarmerListResponse.fromJson(data);
  }

  @override
  Future<FarmerDetailResponse> getFarmerDetails({
    required String mpCode,
  }) async {
    final fields = await _authFields();
    fields['MPCode'] = mpCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mpMasterGetData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty farmer detail response');
    return FarmerDetailResponse.fromJson(data);
  }

  @override
  Future<List<MasterOption>> getCastCategory() =>
      _getMasterList(ApiEndpoints.mpGetCastCategory, 'MPGetCastCategory');

  @override
  Future<List<MasterOption>> getDistricts() =>
      _getMasterList(ApiEndpoints.mpDistrictList, 'MPDistictList');

  @override
  Future<List<MasterOption>> getZones() =>
      _getMasterList(ApiEndpoints.mpZoneList, 'MPZoneList');

  @override
  Future<List<MasterOption>> getBlocks() =>
      _getMasterList(ApiEndpoints.mpBlockList, 'MPBlockList');

  @override
  Future<List<MasterOption>> getVillages() =>
      _getMasterList(ApiEndpoints.mpRevenueVillageList, 'MPRevenueVillageList');

  @override
  Future<List<MasterOption>> getPanchayats() =>
      _getMasterList(ApiEndpoints.mpGramPanchayatList, 'MPGramPanchayatList');

  @override
  Future<List<MasterOption>> getSamitis() => _getMasterList(
    ApiEndpoints.mpPanchayatSamitiList,
    'MPPanchayatSamitiList',
  );

  @override
  Future<List<MasterOption>> getVidhanSabhas() =>
      _getMasterList(ApiEndpoints.mpVidhanSabhaList, 'MPVidhanSabhaList');

  @override
  Future<CommonApiResponse> getFixedParameter({
    required String strType,
    required String strCode,
  }) async {
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getCommonApi,
      fields: {'Key': EnvConfig.appKey, 'strType': strType, 'strCode': strCode},
    );
    final data = response.data;
    if (data == null) throw Exception('Empty fixed parameter response');
    return CommonApiResponse.fromJson(data);
  }

  @override
  Future<String?> lookupBankName({required String ifsc}) async {
    final response = await _client.postFormStatic<Map<String, dynamic>>(
      ApiEndpoints.getIfsc,
      fields: {'Key': EnvConfig.appKey, 'IFSC': ifsc, 'OutPutType': '2'},
    );
    final data = response.data;
    if (data == null) return null;
    final parsed = BankDetailResponse.fromJson(data);
    final item = parsed.loving?.firstOrNull;
    if (item?.result?.toLowerCase() == 'true') {
      return item?.bank;
    }
    return null;
  }

  @override
  Future<FarmerSaveResponse> saveMasterData(FarmerSaveRequest request) async {
    final fields = await _authFields();
    fields.addAll({
      'CurrentUserCode': _prefs.currentUserCode,
      'MCCCode': _prefs.mccCode,
      'VLCUploaderCode': _prefs.vlcCodeUploader,
      'MPUploaderCode': request.mpUploaderCode,
      'MPName': request.mpName,
      'FatherName': request.fatherName,
      'Gender': request.gender,
      'Address1': request.address1,
      'Address2': '',
      'AadharNo': request.aadharNo,
      'BankName': request.bankName,
      'BankACNo': request.bankAcNo,
      'BankIFSC': request.bankIfsc,
      'Telphone': request.telphone,
      'MPCode': request.mpCode,
      'InActive': request.inActive,
      'MPNameHindi': request.mpNameHindi,
      'MPJanAadharNo': request.mpJanAadharNo,
      'Age': request.age,
      'CastCategory': request.castCategory,
      'DISTRICT_Code': request.districtCode,
      'Zone_Code': request.zoneCode,
      'BLOCK_CODE': request.blockCode,
      'REVENUE_VILLAGE_CODE': request.revenueVillageCode,
      'GRAMPANCHAYAT_CODE': request.gramPanchayatCode,
      'PANCHAYAT_SAMITI_CODE': request.panchayatSamitiCode,
      'VIDHAN_SABHA_CODE': request.vidhanSabhaCode,
      'Latitude': request.latitude,
      'Longitude': request.longitude,
      'ANDROID_SECURE_ID': request.androidSecureId,
      'ANDROID_DEVICE_MODEL_MANUFACTURER': request.deviceMfg,
      'ANDROID_DEVICE_OS_VERSION': request.osVersion,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mpMasterSaveData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty save master response');
    return FarmerSaveResponse.fromJson(data);
  }
}
