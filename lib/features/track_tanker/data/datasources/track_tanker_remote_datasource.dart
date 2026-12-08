import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/track_tanker_models.dart';

/// Native hardcodes this vehicle in `TankerTrackingActivity`.
const kTrackTankerVehicleNo = 'RJ14GL4689';

abstract class TrackTankerRemoteDataSource {
  Future<TrackTankerLocationResponse> getLocation({
    String vehicleNo = kTrackTankerVehicleNo,
  });
}

class TrackTankerRemoteDataSourceImpl implements TrackTankerRemoteDataSource {
  TrackTankerRemoteDataSourceImpl({
    required DioClient client,
    required PrefsService prefs,
  }) : _client = client,
       _prefs = prefs;

  final DioClient _client;
  final PrefsService _prefs;

  @override
  Future<TrackTankerLocationResponse> getLocation({
    String vehicleNo = kTrackTankerVehicleNo,
  }) async {
    final info = await PackageInfo.fromPlatform();
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getTankerLocation,
      fields: {
        'Key': EnvConfig.appKey,
        'APPName': EnvConfig.appPackage,
        'APPVersion': info.buildNumber,
        'APPUserCode': _prefs.getString(StorageKeys.prefAppUserCode),
        'APPUserPwd': _prefs.getString(StorageKeys.prefAppUserPassword),
        'strVehicleNo': vehicleNo,
      },
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty GetTankerLocation response');
    }
    return TrackTankerLocationResponse.fromJson(data);
  }
}
