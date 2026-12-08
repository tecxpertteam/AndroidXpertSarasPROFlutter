import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../auth/data/models/success_response.dart';
import '../models/zone_report_models.dart';

class ZoneReportRemoteDataSource {
  ZoneReportRemoteDataSource({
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

  Future<ZoneReportListResponse> getSummary({
    required String asOnDate,
    required String maxSno,
    String noOfRecord = '30',
  }) async {
    final fields = await _authFields();
    fields.addAll({
      'NoOfRecord': noOfRecord,
      'MaxSNO': maxSno,
      'AsOnDate': asOnDate,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.milkCollectionBmcGetZoneReport,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty zone report response');
    return ZoneReportListResponse.summary(data);
  }

  Future<ZoneReportListResponse> getRouteWise({
    required String asOnDate,
    required String maxSno,
    String noOfRecord = '30',
  }) async {
    final fields = await _authFields();
    fields.addAll({
      'NoOfRecord': noOfRecord,
      'MaxSNO': maxSno,
      'AsOnDate': asOnDate,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.milkCollectionBmcGetZoneReportRouteWise,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty zone route report response');
    return ZoneReportListResponse.routeWise(data);
  }

  Future<SuccessResponse> unpost({required String pkId}) async {
    final fields = await _authFields();
    fields['PKID'] = pkId;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.milkCollectionBmcUnpostData,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty unpost response');
    return SuccessResponse.fromJson(data);
  }
}
