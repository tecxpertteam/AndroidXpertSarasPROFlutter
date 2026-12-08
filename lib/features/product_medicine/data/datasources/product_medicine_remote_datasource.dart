import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../farmer_collection_report/data/models/farmer_collection_models.dart';
import '../../domain/sale_request_kind.dart';
import '../models/product_medicine_models.dart';

abstract class ProductMedicineRemoteDataSource {
  Future<FarmerCollListResponse> getFarmersWithAll({
    required String mccCode,
    required String vlcCode,
  });

  Future<ProductMedicineListResponse> getRegister({
    required String appUserType,
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
  });

  Future<ProductMedicineCatalogResponse> getItemAndMpList({
    required String mccCode,
    required String vlcCode,
  });

  Future<ProductMedicineDetailResponse> getData({required String docNo});

  Future<ProductMedicineSaveResponse> saveData({
    required String appUserType,
    required String currentUserCode,
    required String mccCode,
    required String docNo,
    required String vlcCode,
    required String mpUploaderCode,
    required String itemCode,
    required String qty,
    required String uom,
  });

  Future<ProductMedicineSaveResponse> deleteData({required String docNo});
}

class ProductMedicineRemoteDataSourceImpl
    implements ProductMedicineRemoteDataSource {
  ProductMedicineRemoteDataSourceImpl({
    required DioClient client,
    required PrefsService prefs,
    required SaleRequestKind kind,
  }) : _client = client,
       _prefs = prefs,
       _kind = kind;

  final DioClient _client;
  final PrefsService _prefs;
  final SaleRequestKind _kind;

  String get _registerPath => switch (_kind) {
    SaleRequestKind.productMedicine => ApiEndpoints.mccSaleRequestGetRegister,
    SaleRequestKind.farmerSale => ApiEndpoints.mpSaleGetRegister,
  };

  String get _getDataPath => switch (_kind) {
    SaleRequestKind.productMedicine => ApiEndpoints.mccSaleRequestGetData,
    SaleRequestKind.farmerSale => ApiEndpoints.mpSaleGetData,
  };

  String get _savePath => switch (_kind) {
    SaleRequestKind.productMedicine => ApiEndpoints.mccSaleRequestSaveData,
    SaleRequestKind.farmerSale => ApiEndpoints.mpSaleSaveData,
  };

  String get _deletePath => switch (_kind) {
    SaleRequestKind.productMedicine => ApiEndpoints.mccSaleRequestDeleteData,
    SaleRequestKind.farmerSale => ApiEndpoints.mpSaleDeleteData,
  };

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
  Future<ProductMedicineListResponse> getRegister({
    required String appUserType,
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
  }) async {
    final data = await _post(_registerPath, {
      'AppUserType': appUserType,
      'FromDate': fromDate,
      'ToDate': toDate,
      'MCCCode': mccCode,
      'VLCUploaderCode': vlcCode,
      'MPUploaderCode': mpUploaderCode,
    });
    return ProductMedicineListResponse.fromJson(data);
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
  Future<ProductMedicineDetailResponse> getData({required String docNo}) async {
    final data = await _post(_getDataPath, {'DocNo': docNo});
    return ProductMedicineDetailResponse.fromJson(data);
  }

  @override
  Future<ProductMedicineSaveResponse> saveData({
    required String appUserType,
    required String currentUserCode,
    required String mccCode,
    required String docNo,
    required String vlcCode,
    required String mpUploaderCode,
    required String itemCode,
    required String qty,
    required String uom,
  }) async {
    final data = await _post(_savePath, {
      'AppUserType': appUserType,
      'CurrentUserCode': currentUserCode,
      'MCCCode': mccCode,
      'DocNo': docNo,
      'VLCUploaderCode': vlcCode,
      'MPUploaderCode': mpUploaderCode,
      'ItemCode': itemCode,
      'Qty': qty,
      'UOM': uom,
    });
    return ProductMedicineSaveResponse.fromJson(data);
  }

  @override
  Future<ProductMedicineSaveResponse> deleteData({
    required String docNo,
  }) async {
    final data = await _post(_deletePath, {'DocNo': docNo});
    return ProductMedicineSaveResponse.fromJson(data);
  }
}
