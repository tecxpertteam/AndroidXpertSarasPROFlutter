import '../../data/models/milk_bill_print_models.dart';

abstract class MilkBillPrintRepository {
  Future<List<MilkPurchaseBillItem>> getBills({
    required String fromDate,
    required String toDate,
  });

  Future<List<int>> downloadBillPdf(String filename);
}
