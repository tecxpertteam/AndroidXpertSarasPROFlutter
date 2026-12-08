import '../../data/models/dbt_admin_models.dart';

abstract class DbtAdminRepository {
  Future<List<VlcDataItem>> getVlcList({required String mccCode});

  Future<List<VlcDataItem>> getVlcListAll({required String mccCode});

  /// Returns true when Multiple Entry Screen Admin description == "1".
  Future<bool> isApprovedBulkMode();
}
