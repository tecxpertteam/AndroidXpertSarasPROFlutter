import '../../data/models/dcs_demand_models.dart';

abstract class DcsDemandRepository {
  Future<List<DemandItemCode>> getItemCodes();

  Future<ItemPriceRow?> getItemPrice({
    required String date,
    required String itemCode,
    required String itemUom,
  });

  Future<List<DcsDemandRow>> getDemandReport({
    required String vendorCode,
    required String fromDate,
    required String toDate,
  });

  Future<List<DcsApprovedDemandRow>> getApprovedReport({
    required String vendorCode,
    required String fromDate,
    required String toDate,
  });

  Future<String?> saveDemand({
    required String vendorCode,
    required String pkId,
    required Map<String, dynamic> row,
  });

  Future<List<DcsAddDemandDataItem>> getDcsAddDemandData({
    required String vendorCode,
    required String date,
  });

  Future<String?> saveDcsAddDemandData({
    required String vendorCode,
    required String date,
    required List<Map<String, dynamic>> jsonData,
  });
}
