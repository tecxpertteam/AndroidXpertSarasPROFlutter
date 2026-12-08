import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../../farmer_collection_report/data/models/farmer_collection_models.dart';
import '../../domain/repositories/product_medicine_repository.dart';
import '../datasources/product_medicine_remote_datasource.dart';
import '../models/product_medicine_models.dart';

class ProductMedicineRepositoryImpl
    with BaseRepository
    implements ProductMedicineRepository {
  ProductMedicineRepositoryImpl(this._remote);

  final ProductMedicineRemoteDataSource _remote;

  @override
  Future<List<FarmerCollMpItem>> getFarmersWithAll({
    required String mccCode,
    required String vlcCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getFarmersWithAll(
        mccCode: mccCode,
        vlcCode: vlcCode,
      );
      final list = response.farmers ?? const [];
      if (list.isEmpty) {
        throw ServerException(
          message: response.errorMsg?.isNotEmpty == true
              ? response.errorMsg!
              : 'No farmers found',
        );
      }
      return list;
    });
  }

  @override
  Future<List<ProductMedicineRow>> getRegister({
    required String appUserType,
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getRegister(
        appUserType: appUserType,
        fromDate: fromDate,
        toDate: toDate,
        mccCode: mccCode,
        vlcCode: vlcCode,
        mpUploaderCode: mpUploaderCode,
      );
      return response.rows ?? const [];
    });
  }

  @override
  Future<({List<ProductMedicineMp> farmers, List<ProductMedicineItem> items})>
  getCatalog({required String mccCode, required String vlcCode}) {
    return safeApiCall(() async {
      final response = await _remote.getItemAndMpList(
        mccCode: mccCode,
        vlcCode: vlcCode,
      );
      final loving = response.loving?.firstOrNull;
      return (
        farmers: loving?.farmers ?? const <ProductMedicineMp>[],
        items: loving?.items ?? const <ProductMedicineItem>[],
      );
    });
  }

  @override
  Future<ProductMedicineDetail> getData({required String docNo}) {
    return safeApiCall(() async {
      final response = await _remote.getData(docNo: docNo);
      final item = response.data?.firstOrNull;
      if (item == null) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'Unable to load request',
        );
      }
      return item;
    });
  }

  @override
  Future<String?> saveData({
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
    try {
      final response = await safeApiCall(
        () => _remote.saveData(
          appUserType: appUserType,
          currentUserCode: currentUserCode,
          mccCode: mccCode,
          docNo: docNo,
          vlcCode: vlcCode,
          mpUploaderCode: mpUploaderCode,
          itemCode: itemCode,
          qty: qty,
          uom: uom,
        ),
      );
      if ((response.response ?? '').toLowerCase() == 'success') return null;
      return response.error ?? response.response ?? 'Unable to save';
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }

  @override
  Future<String?> deleteData({required String docNo}) async {
    try {
      final response = await safeApiCall(
        () => _remote.deleteData(docNo: docNo),
      );
      if ((response.response ?? '').toLowerCase() == 'success') return null;
      return response.error ?? response.response ?? 'Unable to delete';
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }
}
