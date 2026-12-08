import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/product_status_repository.dart';
import '../datasources/product_status_remote_datasource.dart';
import '../models/product_status_models.dart';

class ProductStatusRepositoryImpl
    with BaseRepository
    implements ProductStatusRepository {
  ProductStatusRepositoryImpl(this._remote);

  final ProductStatusRemoteDataSource _remote;

  @override
  Future<List<ProductStatusRow>> getProductStatus({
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
