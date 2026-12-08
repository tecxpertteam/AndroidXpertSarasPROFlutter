import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/farmer_registration_repository.dart';
import '../datasources/farmer_registration_remote_datasource.dart';
import '../models/farmer_registration_models.dart';

class FarmerRegistrationRepositoryImpl
    with BaseRepository
    implements FarmerRegistrationRepository {
  FarmerRegistrationRepositoryImpl(this._remote);

  final FarmerRegistrationRemoteDataSource _remote;

  @override
  Future<List<FarmerListItem>> getFarmerList() {
    return safeApiCall(() async {
      final response = await _remote.getFarmerList();
      final list = response.mpData;
      if (list == null || list.isEmpty) {
        throw ServerException(
          message: response.errorMsg?.isNotEmpty == true
              ? response.errorMsg!
              : 'No record found',
        );
      }
      return list;
    });
  }

  @override
  Future<FarmerDetailItem?> getFarmerDetails({required String mpCode}) {
    return safeApiCall(() async {
      final response = await _remote.getFarmerDetails(mpCode: mpCode);
      final item = response.mpData?.firstOrNull;
      if (item == null) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'Unable to load farmer details',
        );
      }
      return item;
    });
  }

  @override
  Future<FarmerMasterBundles> loadMasterBundles() {
    return safeApiCall(() async {
      final cast = await _remote.getCastCategory();
      final districts = await _remote.getDistricts();
      final zones = await _remote.getZones();
      final blocks = await _remote.getBlocks();
      final villages = await _remote.getVillages();
      final panchayats = await _remote.getPanchayats();
      final samitis = await _remote.getSamitis();
      final vidhans = await _remote.getVidhanSabhas();
      return (
        cast: cast,
        districts: districts,
        zones: zones,
        blocks: blocks,
        villages: villages,
        panchayats: panchayats,
        samitis: samitis,
        vidhans: vidhans,
      );
    });
  }

  @override
  Future<({bool lockUploader, bool janMandatory})> loadFixedFlags() {
    return safeApiCall(() async {
      final uploader = await _remote.getFixedParameter(
        strType: ApiParams.androidMpMaster,
        strCode: ApiParams.disableUploaderNo,
      );
      final lock = uploader.getFixedParameter?.firstOrNull?.description == '1';

      final jan = await _remote.getFixedParameter(
        strType: ApiParams.janAadharNoMandatory,
        strCode: ApiParams.janAadharNoMandatory,
      );
      final janMandatory =
          jan.getFixedParameter?.firstOrNull?.description == '1';

      return (lockUploader: lock, janMandatory: janMandatory);
    });
  }

  @override
  Future<String?> lookupBankName({required String ifsc}) {
    return safeApiCall(() => _remote.lookupBankName(ifsc: ifsc));
  }

  @override
  Future<String?> saveMasterData(FarmerSaveRequest request) async {
    try {
      final response = await safeApiCall(() => _remote.saveMasterData(request));
      if (response.response != null && response.response!.isNotEmpty) {
        return null;
      }
      return response.error ?? 'Unable to save farmer';
    } catch (e) {
      final failure = ErrorHandler.mapExceptionToFailure(e);
      return failure.message;
    }
  }
}
