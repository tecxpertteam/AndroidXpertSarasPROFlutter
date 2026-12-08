import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../../core/utils/native_photo_upload.dart';
import '../models/dbt_photo_models.dart';

abstract class DbtPhotoRemoteDataSource {
  /// Multipart upload → returns FileInfo id string.
  Future<String> uploadImageFile(File file);

  /// MPIncentiveEntrySaveAttachmentData — null = success.
  Future<String?> saveAttachment({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String totalFarmers,
    required String fileInfo,
  });
}

class DbtPhotoRemoteDataSourceImpl implements DbtPhotoRemoteDataSource {
  DbtPhotoRemoteDataSourceImpl({
    required DioClient client,
    required PrefsService prefs,
  }) : _client = client,
       _prefs = prefs;

  final DioClient _client;
  final PrefsService _prefs;

  @override
  Future<String> uploadImageFile(File file) async {
    final formData = await NativePhotoUpload.namedFormData(file);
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
  Future<String?> saveAttachment({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String totalFarmers,
    required String fileInfo,
  }) async {
    final info = await PackageInfo.fromPlatform();
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mpSaveAttachmentsData,
      fields: {
        'Key': EnvConfig.appKey,
        'APPName': EnvConfig.appPackage,
        'APPVersion': info.buildNumber,
        'APPUserCode': _prefs.getString(StorageKeys.prefAppUserCode),
        'APPUserPwd': _prefs.getString(StorageKeys.prefAppUserPassword),
        'MCCCode': mccCode,
        'VLCUploaderCode': vlcCode,
        'FromDate': fromDate,
        'TotalFarmers': totalFarmers,
        'FileInfo': fileInfo,
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty save attachment response');
    final parsed = PostImageResponse.fromJson(data);
    final loving = parsed.loving?.firstOrNull;
    if (loving?.result?.toLowerCase() == 'true') {
      return null;
    }
    return loving?.errorMsg?.isNotEmpty == true
        ? loving!.errorMsg
        : 'Unable to save purchase register photo';
  }
}
