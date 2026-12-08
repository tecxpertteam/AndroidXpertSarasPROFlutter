import '../../data/models/farmer_registration_models.dart';

typedef FarmerMasterBundles = ({
  List<MasterOption> cast,
  List<MasterOption> districts,
  List<MasterOption> zones,
  List<MasterOption> blocks,
  List<MasterOption> villages,
  List<MasterOption> panchayats,
  List<MasterOption> samitis,
  List<MasterOption> vidhans,
});

abstract class FarmerRegistrationRepository {
  Future<List<FarmerListItem>> getFarmerList();

  Future<FarmerDetailItem?> getFarmerDetails({required String mpCode});

  Future<FarmerMasterBundles> loadMasterBundles();

  Future<({bool lockUploader, bool janMandatory})> loadFixedFlags();

  Future<String?> lookupBankName({required String ifsc});

  /// Returns null on success, otherwise server/error message.
  Future<String?> saveMasterData(FarmerSaveRequest request);
}
