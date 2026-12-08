import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../models/milk_bill_print_models.dart';

abstract class MilkBillPrintRemoteDataSource {
  Future<MilkPurchaseBillResponse> getBills({
    required String fromDate,
    required String toDate,
  });

  Future<List<int>> downloadBillPdf(String filename);
}

class MilkBillPrintRemoteDataSourceImpl
    implements MilkBillPrintRemoteDataSource {
  MilkBillPrintRemoteDataSourceImpl({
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
  Future<MilkPurchaseBillResponse> getBills({
    required String fromDate,
    required String toDate,
  }) async {
    final fields = await _authFields();
    fields.addAll({'FromDate': fromDate, 'ToDate': toDate});
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.getMilkPurchaseBill,
      fields: fields,
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty GetMilkPurchaseBill response');
    }
    return MilkPurchaseBillResponse.fromJson(data);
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
