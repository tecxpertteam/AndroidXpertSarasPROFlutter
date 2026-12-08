import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/farmer_sale_register_repository.dart';
import '../datasources/farmer_sale_register_remote_datasource.dart';
import '../models/farmer_sale_register_models.dart';

class FarmerSaleRegisterRepositoryImpl
    with BaseRepository
    implements FarmerSaleRegisterRepository {
  FarmerSaleRegisterRepositoryImpl(this._remote);

  final FarmerSaleRegisterRemoteDataSource _remote;

  @override
  Future<String> getPaymentCycleToDate({
    required String mccCode,
    required String fromDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getPaymentCycle(
        mccCode: mccCode,
        fromDate: fromDate,
      );
      final code = response.paymentCycle?.firstOrNull?.code;
      if (code == null || code.isEmpty) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'Payment cycle not found',
        );
      }
      return code;
    });
  }

  @override
  Future<List<FarmerSaleRegisterRow>> getProductStatus({
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcUploaderCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getProductStatus(
        fromDate: fromDate,
        toDate: toDate,
        mccCode: mccCode,
        vlcUploaderCode: vlcUploaderCode,
      );
      return response.rows ?? const [];
    });
  }
}
