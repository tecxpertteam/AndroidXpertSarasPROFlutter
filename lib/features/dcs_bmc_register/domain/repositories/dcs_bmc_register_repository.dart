import '../../data/models/dcs_bmc_register_models.dart';

abstract class DcsBmcRegisterRepository {
  Future<List<DcsRegisterRow>> getDcsRegister({
    required String fromDate,
    required String toDate,
    required String mccCode,
  });

  Future<List<TripRegisterRow>> getTripRegister({
    required String fromDate,
    required String toDate,
    required String mccCode,
  });

  Future<List<RetestingRow>> getRetestingReport({
    required String fromDate,
    required String toDate,
    required String mccCode,
  });

  Future<List<OwnBmcFatSnfRow>> getOwnBmcFatSnf({
    required String fromDate,
    required String toDate,
    required String mccCode,
  });
}
