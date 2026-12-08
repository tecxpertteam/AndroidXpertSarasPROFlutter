import '../../../bmc_truck_sheet/data/models/bmc_truck_sheet_models.dart';
import '../../data/models/collection_entry_models.dart';

abstract class CollectionEntryRepository {
  Future<List<ShiftVlcItem>> getVlcListWithShift({required String mccCode});

  Future<List<VlcListOtherItem>> getVlcListOfOthersBmc({
    required String mccCode,
  });

  /// `true` when Submit/Post should show (description == "1"); on API error → true.
  Future<bool> isAddPostEnabled();

  Future<List<DcsMobileRow>> getDcsMobileData({
    required String mccCode,
    required String iDate,
  });

  Future<String?> saveDcsMobileData({
    required String mccCode,
    required String iDate,
    required List<Map<String, dynamic>> arrDcs,
  });

  Future<List<BmcDcsFixedParamItem>> getFixedParameterBmcDcs();

  Future<String?> getServerDateTime();

  Future<List<BmcRouteItem>> getBmcBulkRoutes({required String mccCode});

  Future<String?> saveBmcTrip({
    required String mccCode,
    required String iDate,
    required String routeCode,
    required String vehicleNo,
    required String tripNo,
    required String qty,
    required String fatKg,
    required String snfKg,
    required String fat,
    required String snf,
    required String temp,
  });

  Future<BmcTripRow?> getBmcTripData({
    required String mccCode,
    required String routeCode,
    required String iDate,
    required String tripNo,
  });

  Future<BmcTruckSheetData> getBmcDcsDayData({
    required String mccCode,
    required String iDate,
  });

  Future<String?> saveBmcDcsDay({required Map<String, dynamic> jsonData});

  Future<String?> postBmcDcsDay({required String pkId});

  Future<List<BmcSiloOption>> getBmcSiloOptions({required String mccCode});

  Future<String?> getBmcSiloQtyFromGaze({
    required String gazeReadingCode,
    required String reading,
  });

  /// Tanker nos for non-gauge BMC trips (`GetAllTankerList`).
  Future<List<String>> getAllTankerNos({required String mccCode});
}
