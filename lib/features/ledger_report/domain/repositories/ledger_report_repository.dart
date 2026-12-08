import '../../data/models/ledger_report_models.dart';

abstract class LedgerReportRepository {
  Future<String> getPaymentCycleToDate({
    required String mccCode,
    required String fromDate,
  });

  Future<List<LedgerRow>> getLedger({
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcUploaderCode,
  });
}
