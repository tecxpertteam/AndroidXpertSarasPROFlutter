import '../../../dbt_entry/data/models/dbt_admin_models.dart';
import '../../data/models/dcs_masters_models.dart';

abstract class DcsMastersRepository {
  Future<List<VlcDataItem>> getVlcList({required String mccCode});

  Future<DcsMasterDetail> getMasterData({required String vlcUploaderCode});

  Future<List<MccListItem>> getMccList();

  /// Returns null on success, otherwise error message.
  Future<String?> saveMasterData({
    required String vlcCodeUploader,
    required String vlcName,
    required String mcc,
    required String mccName,
    required String phone1,
    required String active,
    required String manualFarmerCollection,
  });
}
