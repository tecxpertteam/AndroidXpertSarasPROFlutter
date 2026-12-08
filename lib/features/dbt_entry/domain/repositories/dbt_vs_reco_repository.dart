import '../../data/models/dbt_vs_reco_models.dart';

abstract class DbtVsRecoRepository {
  Future<String> getPaymentCycleToDate({
    required String mccCode,
    required String fromDate,
  });

  Future<List<DbtVsRecoRow>> getRows({
    required String fromDate,
    required String toDate,
    required String zoneDcsWise,
    required String allMatchUnmatch,
  });
}
