import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/notification_models.dart';

abstract class NotificationRemoteDataSource {
  Future<NotificationListResponse> getRegister();

  Future<NotificationDetailResponse> getDetail(String documentNo);

  Future<NotificationAttachmentResponse> getAttachments(String documentNo);

  Future<List<int>> downloadAttachment(String filename);
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  NotificationRemoteDataSourceImpl({
    required DioClient client,
    required PrefsService prefs,
  }) : _client = client,
       _prefs = prefs;

  final DioClient _client;
  final PrefsService _prefs;

  String get _posUrl => _prefs.getString(StorageKeys.prefPointOfSalesUrl);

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
  Future<NotificationListResponse> getRegister() async {
    final response = await _client.postFormPointOfSales<Map<String, dynamic>>(
      ApiEndpoints.notificationGetRegister,
      baseUrl: _posUrl,
      fields: await _authFields(),
    );
    final data = response.data;
    if (data == null) throw Exception('Empty NotificationGetRegister response');
    return NotificationListResponse.fromJson(data);
  }

  @override
  Future<NotificationDetailResponse> getDetail(String documentNo) async {
    final fields = await _authFields();
    fields['Document_No'] = documentNo;
    final response = await _client.postFormPointOfSales<Map<String, dynamic>>(
      ApiEndpoints.notificationGetData,
      baseUrl: _posUrl,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty NotificationGetData response');
    return NotificationDetailResponse.fromJson(data);
  }

  @override
  Future<NotificationAttachmentResponse> getAttachments(
    String documentNo,
  ) async {
    final fields = await _authFields();
    fields['Document_No'] = documentNo;
    final response = await _client.postFormPointOfSales<Map<String, dynamic>>(
      ApiEndpoints.notificationGetAttachment,
      baseUrl: _posUrl,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty NotificationGetAttachment response');
    }
    return NotificationAttachmentResponse.fromJson(data);
  }

  @override
  Future<List<int>> downloadAttachment(String filename) {
    return _client.downloadImageBytes(
      path: ApiEndpoints.fileDownload,
      filename: filename,
      apiKey: EnvConfig.appKey,
    );
  }
}
