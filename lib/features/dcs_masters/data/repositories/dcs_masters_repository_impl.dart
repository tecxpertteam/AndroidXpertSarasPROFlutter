import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/network/base_repository.dart';
import '../../../dbt_entry/data/models/dbt_admin_models.dart';
import '../../domain/repositories/dcs_masters_repository.dart';
import '../datasources/dcs_masters_remote_datasource.dart';
import '../models/dcs_masters_models.dart';

class DcsMastersRepositoryImpl
    with BaseRepository
    implements DcsMastersRepository {
  DcsMastersRepositoryImpl(this._remote);

  final DcsMastersRemoteDataSource _remote;

  @override
  Future<List<VlcDataItem>> getVlcList({required String mccCode}) {
    return safeApiCall(() async {
      final response = await _remote.getVlcList(mccCode: mccCode);
      final list = response.vlcData;
      if (list == null || list.isEmpty) {
        throw const ServerException(message: 'No DCS found');
      }
      return list;
    });
  }

  @override
  Future<DcsMasterDetail> getMasterData({required String vlcUploaderCode}) {
    return safeApiCall(() async {
      final response = await _remote.getMasterData(
        vlcUploaderCode: vlcUploaderCode,
      );
      final item = response.data?.firstOrNull;
      if (item == null) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'Unable to load DCS details',
        );
      }
      return item;
    });
  }

  @override
  Future<List<MccListItem>> getMccList() {
    return safeApiCall(() async {
      final response = await _remote.getMccList();
      final list = response.items ?? const [];
      if (list.isNotEmpty &&
          (list.first.result ?? '').toLowerCase() != 'true') {
        throw ServerException(
          message: response.errorMsg?.isNotEmpty == true
              ? response.errorMsg!
              : 'Unable to load MCC list',
        );
      }
      return list;
    });
  }

  @override
  Future<String?> saveMasterData({
    required String vlcCodeUploader,
    required String vlcName,
    required String mcc,
    required String mccName,
    required String phone1,
    required String active,
    required String manualFarmerCollection,
  }) async {
    try {
      final response = await safeApiCall(
        () => _remote.saveMasterData(
          jsonData: {
            'VLC_Code_VLC_Uploader': vlcCodeUploader,
            'VLC_Name': vlcName,
            'MCC': mcc,
            'MCC_NAME': mccName,
            'Phone1': phone1,
            'Active': active,
            'Manual_Farmer_Collection': manualFarmerCollection,
          },
        ),
      );
      if ((response.response ?? '').toLowerCase() == 'success') {
        return null;
      }
      return response.error ?? response.response ?? 'Unable to save DCS';
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }
}
