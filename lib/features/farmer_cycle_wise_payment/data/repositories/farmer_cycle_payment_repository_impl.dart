import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/farmer_cycle_payment_repository.dart';
import '../datasources/farmer_cycle_payment_remote_datasource.dart';
import '../models/farmer_cycle_payment_models.dart';

class FarmerCyclePaymentRepositoryImpl
    with BaseRepository
    implements FarmerCyclePaymentRepository {
  FarmerCyclePaymentRepositoryImpl(this._remote);

  final FarmerCyclePaymentRemoteDataSource _remote;

  @override
  Future<List<FarmerCyclePaymentRow>> getRegister({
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
