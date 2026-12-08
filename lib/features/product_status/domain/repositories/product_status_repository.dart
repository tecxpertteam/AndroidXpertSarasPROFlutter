import '../../data/models/product_status_models.dart';

abstract class ProductStatusRepository {
  Future<List<ProductStatusRow>> getProductStatus({
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcUploaderCode,
  });
}
