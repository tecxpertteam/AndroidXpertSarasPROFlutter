import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/dbt_admin_repository.dart';
import '../datasources/dbt_admin_remote_datasource.dart';
import '../models/dbt_admin_models.dart';

class DbtAdminRepositoryImpl with BaseRepository implements DbtAdminRepository {
  DbtAdminRepositoryImpl(this._remote);

  final DbtAdminRemoteDataSource _remote;

  @override
  Future<List<VlcDataItem>> getVlcList({required String mccCode}) {
    return safeApiCall(() async {
      final response = await _remote.getVlcList(mccCode: mccCode);
      final list = response.vlcData;
      if (list == null || list.isEmpty) {
        throw const ServerException(message: 'No VLC found');
      }
      return list;
    });
  }

  @override
  Future<List<VlcDataItem>> getVlcListAll({required String mccCode}) {
    return safeApiCall(() async {
      final response = await _remote.getVlcListAll(mccCode: mccCode);
      final list = response.vlcList;
      if (list == null || list.isEmpty) {
        throw const ServerException(message: 'No VLC found');
      }
      return list;
    });
  }

  @override
  Future<bool> isApprovedBulkMode() {
    return safeApiCall(() async {
      final response = await _remote.getMultipleScreenAdminFlag();
      final desc = response.getFixedParameter?.firstOrNull?.description;
      return desc == '1';
    });
  }
}
