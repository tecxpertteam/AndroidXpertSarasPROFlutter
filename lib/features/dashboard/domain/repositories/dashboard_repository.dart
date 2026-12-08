import '../../data/models/banner_models.dart';
import '../../data/models/customer_care_models.dart';

abstract class DashboardRepository {
  /// Loads native dashboard flags that control menu visibility.
  Future<void> loadDashboardSettings();

  Future<CustomerCareItem> getCustomerCare();

  /// Type V dashboard carousel — empty list falls back to placeholders.
  Future<List<LedgerDashboardItem>> getLedgerDashboard();
}
