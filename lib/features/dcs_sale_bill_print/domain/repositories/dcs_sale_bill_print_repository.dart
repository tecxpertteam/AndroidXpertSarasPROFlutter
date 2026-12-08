import '../../data/models/dcs_sale_bill_print_models.dart';

abstract class DcsSaleBillPrintRepository {
  Future<List<DcsSaleBillItem>> getBills({
    required String fromDate,
    required String toDate,
  });

  Future<List<int>> downloadBillPdf(String filename);
}
