import '../../data/models/farmer_collection_models.dart';

abstract class FarmerCollectionRepository {
  Future<List<FarmerCollMpItem>> getFarmerList();

  Future<List<FarmerCollLedgerRow>> getLedger({
    required String fromDate,
    required String toDate,
    required String mpUploaderCode,
  });

  Future<bool> showRateAndAmount();
}
