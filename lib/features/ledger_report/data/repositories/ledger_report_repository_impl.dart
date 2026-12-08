import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/ledger_report_repository.dart';
import '../datasources/ledger_report_remote_datasource.dart';
import '../models/ledger_report_models.dart';

class LedgerReportRepositoryImpl
    with BaseRepository
    implements LedgerReportRepository {
  LedgerReportRepositoryImpl(this._remote);

  final LedgerReportRemoteDataSource _remote;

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
  Future<List<LedgerRow>> getLedger({
    required String fromDate,
    required String toDate,
    required String mccCode,
    required String vlcUploaderCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getLedger(
        fromDate: fromDate,
        toDate: toDate,
        mccCode: mccCode,
        vlcUploaderCode: vlcUploaderCode,
      );
      return response.rows ?? const [];
    });
  }
}
