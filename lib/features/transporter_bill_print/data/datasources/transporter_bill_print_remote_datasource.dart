import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/transporter_bill_print_models.dart';

abstract class TransporterBillPrintRemoteDataSource {
  Future<TransporterBillResponse> getBills({
    required String fromDate,
    required String toDate,
    required String dateFilterType,
  });

  Future<List<int>> downloadBillPdf(String filename);
}

class TransporterBillPrintRemoteDataSourceImpl
    implements TransporterBillPrintRemoteDataSource {
  TransporterBillPrintRemoteDataSourceImpl({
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
  Future<TransporterBillResponse> getBills({
    required String fromDate,
    required String toDate,
    required String dateFilterType,
  }) async {
    final fields = await _authFields();
    fields.addAll({
      'FromDate': fromDate,
      'ToDate': toDate,
      'DateFilterType': dateFilterType,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getTransporterBill,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty GetTransporterBill response');
    }
    return TransporterBillResponse.fromJson(data);
  }

  @override
  Future<List<int>> downloadBillPdf(String filename) {
    return _client.downloadImageBytes(
      path: ApiEndpoints.fileDownload,
      filename: filename,
      apiKey: EnvConfig.appKey,
    );
  }
}
