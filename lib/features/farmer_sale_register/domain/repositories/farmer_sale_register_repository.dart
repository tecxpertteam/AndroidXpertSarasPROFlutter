import '../../data/models/farmer_sale_register_models.dart';

abstract class FarmerSaleRegisterRepository {
  Future<String> getPaymentCycleToDate({
    required String mccCode,
    required String fromDate,
  });

  Future<List<FarmerSaleRegisterRow>> getProductStatus({
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcUploaderCode,
  });
}
