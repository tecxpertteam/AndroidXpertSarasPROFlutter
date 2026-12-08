import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/farmer_milk_purchase_repository.dart';
import '../datasources/farmer_milk_purchase_remote_datasource.dart';
import '../models/farmer_milk_purchase_models.dart';

class FarmerMilkPurchaseRepositoryImpl
    with BaseRepository
    implements FarmerMilkPurchaseRepository {
  FarmerMilkPurchaseRepositoryImpl(this._remote);

  final FarmerMilkPurchaseRemoteDataSource _remote;

  @override
  Future<List<FarmerMilkPurchaseRow>> getRegister({
    required String mpCode,
    required String fromDate,
    required String toDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getRegister(
        mpCode: mpCode,
        fromDate: fromDate,
        toDate: toDate,
      );
      final rows = response.rows ?? const [];
      if (rows.isEmpty && response.error?.isNotEmpty == true) {
        throw ServerException(message: response.error!);
      }
      return rows;
    });
  }
}
