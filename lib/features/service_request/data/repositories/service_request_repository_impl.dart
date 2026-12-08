import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../../farmer_collection_report/data/models/farmer_collection_models.dart';
import '../../../product_medicine/data/models/product_medicine_models.dart';
import '../../domain/repositories/service_request_repository.dart';
import '../datasources/service_request_remote_datasource.dart';
import '../models/service_request_models.dart';

class ServiceRequestRepositoryImpl
    with BaseRepository
    implements ServiceRequestRepository {
  ServiceRequestRepositoryImpl(this._remote);

  final ServiceRequestRemoteDataSource _remote;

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
  Future<List<ProductMedicineMp>> getCatalogFarmers({
    required String mccCode,
    required String vlcCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getItemAndMpList(
        mccCode: mccCode,
        vlcCode: vlcCode,
      );
      return response.loving?.firstOrNull?.farmers ?? const [];
    });
  }

  @override
  Future<List<ServiceRequestRow>> getRegister({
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
  Future<ServiceRequestDetail> getData({required String docNo}) {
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
    required String type,
    required String remarks,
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
          type: type,
          remarks: remarks,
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
