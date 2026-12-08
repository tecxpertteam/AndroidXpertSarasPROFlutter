import '../../data/models/farmer_milk_purchase_models.dart';

abstract class FarmerMilkPurchaseRepository {
  Future<List<FarmerMilkPurchaseRow>> getRegister({
    required String mpCode,
    required String fromDate,
    required String toDate,
  });
}
