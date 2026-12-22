import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/transporter_bill_print_repository.dart';
import '../datasources/transporter_bill_print_remote_datasource.dart';
import '../models/transporter_bill_print_models.dart';

class TransporterBillPrintRepositoryImpl
    with BaseRepository
    implements TransporterBillPrintRepository {
  TransporterBillPrintRepositoryImpl(this._remote);

  final TransporterBillPrintRemoteDataSource _remote;

  @override
  Future<List<TransporterBillItem>> getBills({
    required String fromDate,
    required String toDate,
    required String dateFilterType,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getBills(
        fromDate: fromDate,
        toDate: toDate,
        dateFilterType: dateFilterType,
      );
      return response.bills ?? const [];
    });
  }

  @override
  Future<List<int>> downloadBillPdf(String filename) {
    return safeApiCall(() => _remote.downloadBillPdf(filename));
  }
}
