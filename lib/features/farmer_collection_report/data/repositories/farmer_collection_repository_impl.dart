import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/farmer_collection_repository.dart';
import '../datasources/farmer_collection_remote_datasource.dart';
import '../models/farmer_collection_models.dart';

class FarmerCollectionRepositoryImpl
    with BaseRepository
    implements FarmerCollectionRepository {
  FarmerCollectionRepositoryImpl(this._remote);

  final FarmerCollectionRemoteDataSource _remote;

  @override
  Future<List<FarmerCollMpItem>> getFarmerList() {
    return safeApiCall(() async {
      final response = await _remote.getFarmerList();
      final list = response.farmers;
      if (list == null || list.isEmpty) {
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
  Future<List<FarmerCollLedgerRow>> getLedger({
    required String fromDate,
    required String toDate,
    required String mpUploaderCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getLedger(
        fromDate: fromDate,
        toDate: toDate,
        mpUploaderCode: mpUploaderCode,
      );
      return response.rows ?? const [];
    });
  }

  @override
  Future<bool> showRateAndAmount() {
    return safeApiCall(() async {
      final response = await _remote.getShowRateAmountFlag();
      return response.getFixedParameter?.firstOrNull?.description == '1';
    });
  }
}
