import '../../data/models/transporter_bill_print_models.dart';

abstract class TransporterBillPrintRepository {
  Future<List<TransporterBillItem>> getBills({
    required String fromDate,
    required String toDate,
    required String dateFilterType,
  });

  Future<List<int>> downloadBillPdf(String filename);
}
