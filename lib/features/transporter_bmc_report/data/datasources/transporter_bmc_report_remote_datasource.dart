import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/transporter_bmc_report_models.dart';

abstract class TransporterBmcReportRemoteDataSource {
  Future<TransporterRouteResponse> getRoutes();

  Future<TransporterTripResponse> getTrips({
    required String date,
    required String routeCode,
  });
}

class TransporterBmcReportRemoteDataSourceImpl
    implements TransporterBmcReportRemoteDataSource {
  TransporterBmcReportRemoteDataSourceImpl({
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
  Future<TransporterRouteResponse> getRoutes() async {
    final fields = await _authFields();
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.milkCollectionBmcGetUserBulkRoute,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty MilkcollectionBMCDCSGetUserBulkRoute response');
    }
    return TransporterRouteResponse.fromJson(data);
  }

  @override
  Future<TransporterTripResponse> getTrips({
    required String date,
    required String routeCode,
  }) async {
    final fields = await _authFields();
    fields.addAll({'Date': date, 'RouteCode': routeCode});
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.milkCollectionBmcGetMultipleBmc,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty MilkcollectionBMCDCSGetMultipleBMC response');
    }
    return TransporterTripResponse.fromJson(data);
  }
}
