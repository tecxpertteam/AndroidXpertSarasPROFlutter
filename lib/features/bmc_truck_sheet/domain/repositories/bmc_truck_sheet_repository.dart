import '../../data/models/bmc_truck_sheet_models.dart';

abstract class BmcTruckSheetRepository {
  Future<BmcTruckSheetData> getTruckSheet({
    required String mccCode,
    required String date,
  });
}
