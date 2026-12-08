import '../../../farmer_collection_report/data/models/farmer_collection_models.dart';
import '../../../product_medicine/data/models/product_medicine_models.dart';
import '../../data/models/service_request_models.dart';

abstract class ServiceRequestRepository {
  Future<List<FarmerCollMpItem>> getFarmersWithAll({
    required String mccCode,
    required String vlcCode,
  });

  Future<List<ProductMedicineMp>> getCatalogFarmers({
    required String mccCode,
    required String vlcCode,
  });

  Future<List<ServiceRequestRow>> getRegister({
    required String appUserType,
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcCode,
    required String mpUploaderCode,
  });

  Future<ServiceRequestDetail> getData({required String docNo});

  Future<String?> saveData({
    required String appUserType,
    required String currentUserCode,
    required String mccCode,
    required String docNo,
    required String vlcCode,
    required String mpUploaderCode,
    required String type,
    required String remarks,
  });

  Future<String?> deleteData({required String docNo});
}
