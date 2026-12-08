import '../../data/models/dbt_register_models.dart';

abstract class DbtRegisterRepository {
  /// Native Skip Payment Cycle description == "1".
  Future<bool> canSkipPaymentCycle();

  Future<String> getPaymentCycleToDate({
    required String mccCode,
    required String fromDate,
  });

  Future<List<DbtSummaryRow>> getSummaryRows({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  });

  Future<List<DbtMonthlyItem>> getMonthlyRows({
    required String mpCode,
    required String fromDate,
    required String toDate,
  });
}
