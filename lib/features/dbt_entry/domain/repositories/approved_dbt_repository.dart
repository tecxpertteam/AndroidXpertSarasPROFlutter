import '../../data/models/approved_dbt_models.dart';

abstract class ApprovedDbtRepository {
  Future<String> getPaymentCycleToDate({
    required String mccCode,
    required String fromDate,
  });

  Future<({String billedQty, bool locked, String pkId})> getBilledQty({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  });

  Future<List<BulkFarmerItem>> getBulkFarmers({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
  });

  Future<({String farmers, String qty, String amount})> getSummary({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  });

  /// null = success; otherwise error message.
  Future<String?> saveBulk({
    required String vlcCode,
    required String mccCode,
    required String fromDate,
    required String toDate,
    required List<BulkFarmerItem> farmers,
  });

  /// null = success; otherwise error message.
  Future<String?> dayWiseApprove({
    required String vlcCode,
    required String pkId,
    required String latitude,
    required String longitude,
    required String address,
  });
}
