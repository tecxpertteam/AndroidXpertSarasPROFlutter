import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/vlc_zone_list_models.dart';

class VlcZoneListRemoteDataSource {
  VlcZoneListRemoteDataSource({
    required DioClient client,
    required PrefsService prefs,
  }) : _client = client,
       _prefs = prefs;

  final DioClient _client;
  final PrefsService _prefs;

  Future<VlcZoneListResponse> getVlcListOfZone({String? zoneCode}) async {
    final info = await PackageInfo.fromPlatform();
    final fields = <String, dynamic>{
      'Key': EnvConfig.appKey,
      'APPName': EnvConfig.appPackage,
      'APPVersion': info.buildNumber,
      'APPUserCode': _prefs.getString(StorageKeys.prefAppUserCode),
      'APPUserPwd': _prefs.getString(StorageKeys.prefAppUserPassword),
      'ZoneCode': zoneCode ?? '',
    };
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getVlcListOfZone,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty VLC zone list response');
    return VlcZoneListResponse.fromJson(data);
  }
}
