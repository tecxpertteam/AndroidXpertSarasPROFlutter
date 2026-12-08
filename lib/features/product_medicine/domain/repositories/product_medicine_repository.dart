import '../../../farmer_collection_report/data/models/farmer_collection_models.dart';
import '../../data/models/product_medicine_models.dart';

abstract class ProductMedicineRepository {
  Future<List<FarmerCollMpItem>> getFarmersWithAll({
    required String mccCode,
    required String vlcCode,
  });

  Future<List<ProductMedicineRow>> getRegister({
    required String appUserType,
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
  });

  Future<({List<ProductMedicineMp> farmers, List<ProductMedicineItem> items})>
  getCatalog({required String mccCode, required String vlcCode});

  Future<ProductMedicineDetail> getData({required String docNo});

  Future<String?> saveData({
    required String appUserType,
    required String currentUserCode,
    required String mccCode,
    required String docNo,
    required String vlcCode,
    required String mpUploaderCode,
    required String itemCode,
    required String qty,
    required String uom,
  });

  Future<String?> deleteData({required String docNo});
}
