import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../farmer_collection_report/data/models/farmer_collection_models.dart';
import '../../../product_medicine/data/models/product_medicine_models.dart';
import '../models/service_request_models.dart';

abstract class ServiceRequestRemoteDataSource {
  Future<FarmerCollListResponse> getFarmersWithAll({
    required String mccCode,
    required String vlcCode,
  });

  Future<ProductMedicineCatalogResponse> getItemAndMpList({
    required String mccCode,
    required String vlcCode,
  });

  Future<ServiceRequestListResponse> getRegister({
    required String appUserType,
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
  });

  Future<ServiceRequestDetailResponse> getData({required String docNo});

  Future<ServiceRequestSaveResponse> saveData({
    required String appUserType,
    required String currentUserCode,
    required String mccCode,
    required String docNo,
    required String vlcCode,
    required String mpUploaderCode,
    required String type,
    required String remarks,
  });

  Future<ServiceRequestSaveResponse> deleteData({required String docNo});
}

class ServiceRequestRemoteDataSourceImpl
    implements ServiceRequestRemoteDataSource {
  ServiceRequestRemoteDataSourceImpl({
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

  Future<Map<String, dynamic>> _post(
    String path,
    Map<String, dynamic> extra,
  ) async {
    final fields = await _authFields();
    fields.addAll(extra);
    final response = await _client.postFormSession<Map<String, dynamic>>(
      path,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty response from $path');
    return data;
  }

  @override
  Future<FarmerCollListResponse> getFarmersWithAll({
    required String mccCode,
    required String vlcCode,
  }) async {
    final data = await _post(ApiEndpoints.mpGetListWithAll, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
    });
    return FarmerCollListResponse.fromJson(data);
  }

  @override
  Future<ProductMedicineCatalogResponse> getItemAndMpList({
    required String mccCode,
    required String vlcCode,
  }) async {
    final data = await _post(ApiEndpoints.mccSaleRequestGetItemAndMpList, {
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
    });
    return ProductMedicineCatalogResponse.fromJson(data);
  }

  @override
  Future<ServiceRequestListResponse> getRegister({
    required String appUserType,
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
  }) async {
    final data = await _post(ApiEndpoints.serviceRequestGetRegister, {
      'AppUserType': appUserType,
      'FromDate': fromDate,
      'ToDate': toDate,
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'MPUploaderCode': mpUploaderCode,
    });
    return ServiceRequestListResponse.fromJson(data);
  }

  @override
  Future<ServiceRequestDetailResponse> getData({required String docNo}) async {
    final data = await _post(ApiEndpoints.serviceRequestGetData, {
      'DocNo': docNo,
    });
    return ServiceRequestDetailResponse.fromJson(data);
  }

  @override
  Future<ServiceRequestSaveResponse> saveData({
    required String appUserType,
    required String currentUserCode,
    required String mccCode,
    required String docNo,
    required String vlcCode,
    required String mpUploaderCode,
    required String type,
    required String remarks,
  }) async {
    final data = await _post(ApiEndpoints.serviceRequestSaveData, {
      'AppUserType': appUserType,
      'CurrentUserCode': currentUserCode,
      'MCCCode': mccCode,
      'DocNo': docNo,
      'VLCUploaderCode': vlcCode,
      'MPUploaderCode': mpUploaderCode,
      'Type': type,
      'Remarks': remarks,
    });
    return ServiceRequestSaveResponse.fromJson(data);
  }

  @override
  Future<ServiceRequestSaveResponse> deleteData({required String docNo}) async {
    final data = await _post(ApiEndpoints.serviceRequestDeleteData, {
      'DocNo': docNo,
    });
    return ServiceRequestSaveResponse.fromJson(data);
  }
}
