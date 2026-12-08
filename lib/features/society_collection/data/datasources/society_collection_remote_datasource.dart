import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/society_collection_models.dart';

abstract class SocietyCollectionRemoteDataSource {
  Future<SocietyCollectionResponse> getLedger({
    required String fromDate,
    required String toDate,
    required String vlcUploaderCode,
  });
}

class SocietyCollectionRemoteDataSourceImpl
    implements SocietyCollectionRemoteDataSource {
  SocietyCollectionRemoteDataSourceImpl({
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
  Future<SocietyCollectionResponse> getLedger({
    required String fromDate,
    required String toDate,
    required String vlcUploaderCode,
  }) async {
    final fields = await _authFields();
    // Native ActSocietyCollection always passes MCCCode = null.
    fields.addAll({
      'MCCCode': '',
      'FromDate': fromDate,
      'ToDate': toDate,
      'VLCUploaderCode': vlcUploaderCode,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getLedger,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty GetLedger response');
    return SocietyCollectionResponse.fromJson(data);
  }
}
