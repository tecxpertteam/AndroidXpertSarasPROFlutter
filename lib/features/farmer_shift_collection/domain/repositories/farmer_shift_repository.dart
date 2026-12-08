import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../../data/models/farmer_shift_models.dart';

abstract class FarmerShiftRepository {
  Future<List<MpDataItem>> getActiveFarmers({
    required String mccCode,
    required String vlcCode,
  });

  Future<bool> showRateAmount();

  /// Returns allowed UOM codes: `LTR`, `KG`, or both.
  Future<List<String>> getUomOptions();

  Future<FatSnfItem?> getQtyFatSnf({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
  });

  Future<List<ShiftSummaryRow>> getShiftSummary({
    required String mccCode,
    required String vlcCode,
    required String date,
    required String shift,
  });

  Future<ShiftTotalItem?> getShiftSummaryTotal({
    required String mccCode,
    required String vlcCode,
    required String date,
    required String shift,
  });

  Future<String?> deleteData({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
  });

  Future<String?> saveEntry({
    required String mccCode,
    required String vlcCode,
    required String currentUserCode,
    required Map<String, dynamic> record,
  });

  /// IoT `MPSaveData`. On success returns `(error: null, rate, amount)`.
  Future<({String? error, String? rate, String? amount})> saveIotEntry({
    required String mccCode,
    required String vlcCode,
    required String currentUserCode,
    required String mpUploaderCode,
    required String date,
    required String shift,
    required String milkType,
    required String qty,
    required String fat,
    required String snf,
    required String currentLat,
    required String currentLong,
    required String uom,
  });
}
