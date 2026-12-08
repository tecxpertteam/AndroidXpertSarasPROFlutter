import '../../data/models/farmer_cycle_payment_models.dart';

abstract class FarmerCyclePaymentRepository {
  Future<List<FarmerCyclePaymentRow>> getRegister({
    required String mpCode,
    required String fromDate,
    required String toDate,
  });
}
