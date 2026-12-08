import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/dbt_register_repository.dart';
import '../datasources/dbt_register_remote_datasource.dart';
import '../models/dbt_register_models.dart';

class DbtRegisterRepositoryImpl
    with BaseRepository
    implements DbtRegisterRepository {
  DbtRegisterRepositoryImpl(this._remote);

  final DbtRegisterRemoteDataSource _remote;

  @override
  Future<bool> canSkipPaymentCycle() {
    return safeApiCall(() async {
      final response = await _remote.getSkipPaymentCycleFlag();
      final desc = response.getFixedParameter?.firstOrNull?.description;
      return desc == '1';
    });
  }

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
  Future<List<DbtSummaryRow>> getSummaryRows({
    required String mccCode,
    required String vlcCode,
    required String fromDate,
    required String toDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getSummary(
        mccCode: mccCode,
        vlcCode: vlcCode,
        fromDate: fromDate,
        toDate: toDate,
      );
      final loving = response.loving?.firstOrNull;
      if (loving?.result?.toLowerCase() != 'true') {
        throw ServerException(
          message: loving?.errorCode?.isNotEmpty == true
              ? loving!.errorCode!
              : 'No record found',
        );
      }
      final rows = loving?.responseCode;
      if (rows == null || rows.isEmpty) {
        throw const ServerException(message: 'No record found');
      }
      return rows;
    });
  }

  @override
  Future<List<DbtMonthlyItem>> getMonthlyRows({
    required String mpCode,
    required String fromDate,
    required String toDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getMonthlyReport(
        mpCode: mpCode,
        fromDate: fromDate,
        toDate: toDate,
      );
      final list = response.dataList;
      if (list == null || list.isEmpty) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'No record found',
        );
      }
      return list;
    });
  }
}
