import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/dbt_vs_reco_repository.dart';
import '../datasources/dbt_vs_reco_remote_datasource.dart';
import '../models/dbt_vs_reco_models.dart';

class DbtVsRecoRepositoryImpl
    with BaseRepository
    implements DbtVsRecoRepository {
  DbtVsRecoRepositoryImpl(this._remote);

  final DbtVsRecoRemoteDataSource _remote;

  @override
  Future<String> getPaymentCycleToDate({
    required String mccCode,
    required String fromDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getPaymentCycle(
        mccCode: mccCode,
        fromDate: fromDate,
      );
      final code = response.paymentCycle?.firstOrNull?.code;
      if (code == null || code.isEmpty) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'Payment cycle not found',
        );
      }
      return code;
    });
  }

  @override
  Future<List<DbtVsRecoRow>> getRows({
    required String fromDate,
    required String toDate,
    required String zoneDcsWise,
    required String allMatchUnmatch,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getVsReco(
        fromDate: fromDate,
        toDate: toDate,
        zoneDcsWise: zoneDcsWise,
        allMatchUnmatch: allMatchUnmatch,
      );
      final list = response.rows;
      if (list == null || list.isEmpty) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'No data found',
        );
      }
      return list;
    });
  }
}
