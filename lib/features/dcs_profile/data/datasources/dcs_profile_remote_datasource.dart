import 'dart:convert';
import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../../core/utils/native_photo_upload.dart';
import '../../../auth/data/models/common_api_response.dart';
import '../../../dbt_entry/data/models/dbt_photo_models.dart';
import '../models/dcs_profile_models.dart';

abstract class DcsProfileRemoteDataSource {
  Future<DcsProfileResponse> getProfile({required String vlcUploaderCode});

  Future<String> uploadImageFile(File file);

  Future<DcsProfileSaveResponse> updateVendorImage({
    required String vlcUploaderCode,
    required String latitude,
    required String longitude,
    required String fileInfo,
  });

  Future<List<AmcuBrandItem>> getAmcuBrands();

  Future<List<AmcuBrandItem>> getWeighingBrands();

  Future<String?> getAmcuHeading(String strCode);

  Future<DcsProfileSaveResponse> updateAmcuData({
    required String vlcUploaderCode,
    required Map<String, dynamic> jsonData,
  });

  Future<List<int>> downloadImage(String filename);
}

class DcsProfileRemoteDataSourceImpl implements DcsProfileRemoteDataSource {
  DcsProfileRemoteDataSourceImpl({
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
  Future<DcsProfileResponse> getProfile({
    required String vlcUploaderCode,
  }) async {
    final fields = await _authFields();
    fields['VLCUploaderCode'] = vlcUploaderCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.vspVlcMasterGetData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty VSPVLCMasterGetData response');
    return DcsProfileResponse.fromJson(data);
  }

  @override
  Future<String> uploadImageFile(File file) async {
    final formData = await NativePhotoUpload.dcsFormData(file);
    final response = await _client.postMultipartImage<Map<String, dynamic>>(
      ApiEndpoints.fileUpload,
      formData: formData,
      apiKey: EnvConfig.appKey,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty image upload response');
    final parsed = ImageSuccessResponse.fromJson(data);
    if (parsed.result?.toLowerCase() != 'true') {
      throw Exception(
        parsed.data?.firstOrNull?.message?.isNotEmpty == true
            ? parsed.data!.first.message!
            : 'Image upload failed',
      );
    }
    final fileInfo = parsed.data?.firstOrNull?.result;
    if (fileInfo == null || fileInfo.isEmpty) {
      throw Exception('Image id missing from upload response');
    }
    return fileInfo;
  }

  @override
  Future<DcsProfileSaveResponse> updateVendorImage({
    required String vlcUploaderCode,
    required String latitude,
    required String longitude,
    required String fileInfo,
  }) async {
    final fields = await _authFields();
    fields.addAll({
      'VLCUploaderCode': vlcUploaderCode,
      'JSonData': jsonEncode({
        'Latitude': latitude,
        'Longitude': longitude,
        'File_Info': fileInfo,
      }),
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.dcsUpdateVendorImage,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty DCSUpdateVendorImage response');
    return DcsProfileSaveResponse.fromJson(data);
  }

  @override
  Future<List<AmcuBrandItem>> getAmcuBrands() async {
    final fields = await _authFields();
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getAmcuList,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetAMCUList response');
    return AmcuBrandListResponse.fromJson(data).items ?? const [];
  }

  @override
  Future<List<AmcuBrandItem>> getWeighingBrands() async {
    final fields = await _authFields();
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getWeighingBrandsList,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetWeighingBrandsList response');
    return WeighingBrandListResponse.fromJson(data).items ?? const [];
  }

  @override
  Future<String?> getAmcuHeading(String strCode) async {
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getCommonApi,
      fields: {
        'Key': EnvConfig.appKey,
        'strType': 'Android AMCU Details',
        'strCode': strCode,
      },
    );
    final data = response.data;
    if (data == null) return null;
    final parsed = CommonApiResponse.fromJson(data);
    final desc = parsed.getFixedParameter?.firstOrNull?.description?.trim();
    if (desc == null || desc.isEmpty) return null;
    return desc;
  }

  @override
  Future<DcsProfileSaveResponse> updateAmcuData({
    required String vlcUploaderCode,
    required Map<String, dynamic> jsonData,
  }) async {
    final fields = await _authFields();
    fields.addAll({
      'VLCUploaderCode': vlcUploaderCode,
      'JSonData': jsonEncode(jsonData),
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.dcsUpdateAmcuImage,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty DCSUpdateAMCUImage response');
    return DcsProfileSaveResponse.fromJson(data);
  }

  @override
  Future<List<int>> downloadImage(String filename) {
    return _client.downloadImageBytes(
      path: ApiEndpoints.fileDownload,
      filename: filename,
      apiKey: EnvConfig.appKey,
    );
  }
}
