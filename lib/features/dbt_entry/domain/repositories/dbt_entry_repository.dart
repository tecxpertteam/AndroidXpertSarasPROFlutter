import '../../data/models/dbt_entry_models.dart';

abstract class DbtEntryRepository {
  Future<List<MpDataItem>> getActiveFarmers({
    required String mccCode,
    required String vlcCode,
  });

  Future<String> getPaymentCycleToDate({
    required String mccCode,
    required String fromDate,
  });

  Future<({String billedQty, bool locked})> getBilledQty({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  });

  Future<({String qty, String actualQty})> getFarmerQty({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String date,
  });

  Future<({String farmers, String qty, String amount})> getSummary({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  });

  Future<String?> saveEntry({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String fromDate,
    required String toDate,
    required String qty,
    required String latitude,
    required String longitude,
    required String androidSecureId,
    required String deviceMfg,
    required String osVersion,
  });

  Future<String?> deleteEntry({
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
    required String fromDate,
    required String toDate,
  });
}
