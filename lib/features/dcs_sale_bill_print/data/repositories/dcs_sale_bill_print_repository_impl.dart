import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/dcs_sale_bill_print_repository.dart';
import '../datasources/dcs_sale_bill_print_remote_datasource.dart';
import '../models/dcs_sale_bill_print_models.dart';

class DcsSaleBillPrintRepositoryImpl
    with BaseRepository
    implements DcsSaleBillPrintRepository {
  DcsSaleBillPrintRepositoryImpl(this._remote);

  final DcsSaleBillPrintRemoteDataSource _remote;

  @override
  Future<List<DcsSaleBillItem>> getBills({
    required String fromDate,
    required String toDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getBills(
        fromDate: fromDate,
        toDate: toDate,
      );
      final bills = response.bills;
      if (bills == null || bills.isEmpty) {
        final err = response.error?.trim();
        if (err != null && err.isNotEmpty) {
          throw ServerException(message: err);
        }
        return const [];
      }
      final ok = (bills.first.result ?? '').toLowerCase() == 'true';
      if (!ok) return const [];
      return bills;
    });
  }

  @override
  Future<List<int>> downloadBillPdf(String filename) {
    return safeApiCall(() async {
      if (filename.trim().isEmpty) {
        throw const ServerException(message: 'Bill file not available');
      }
      return _remote.downloadBillPdf(filename);
    });
  }
}
