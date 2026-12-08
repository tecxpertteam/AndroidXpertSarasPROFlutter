import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/dcs_bmc_register_repository.dart';
import '../datasources/dcs_bmc_register_remote_datasource.dart';
import '../models/dcs_bmc_register_models.dart';

class DcsBmcRegisterRepositoryImpl
    with BaseRepository
    implements DcsBmcRegisterRepository {
  DcsBmcRegisterRepositoryImpl(this._remote);

  final DcsBmcRegisterRemoteDataSource _remote;

  List<T> _gate<T>({
    required List<T>? rows,
    required String? Function(T row) resultOf,
    String? error,
  }) {
    final list = rows ?? const [];
    if (list.isEmpty || resultOf(list.first) == null) {
      throw ServerException(
        message: error?.isNotEmpty == true ? error! : 'No data found',
      );
    }
    return list;
  }

  @override
  Future<List<DcsRegisterRow>> getDcsRegister({
    required String fromDate,
    required String toDate,
    required String mccCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getDcsRegister(
        fromDate: fromDate,
        toDate: toDate,
        mccCode: mccCode,
      );
      return _gate(
        rows: response.rows,
        resultOf: (r) => r.result,
        error: response.error,
      );
    });
  }

  @override
  Future<List<TripRegisterRow>> getTripRegister({
    required String fromDate,
    required String toDate,
    required String mccCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getTripRegister(
        fromDate: fromDate,
        toDate: toDate,
        mccCode: mccCode,
      );
      return _gate(
        rows: response.rows,
        resultOf: (r) => r.result,
        error: response.error,
      );
    });
  }

  @override
  Future<List<RetestingRow>> getRetestingReport({
    required String fromDate,
    required String toDate,
    required String mccCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getRetestingReport(
        fromDate: fromDate,
        toDate: toDate,
        mccCode: mccCode,
      );
      return _gate(rows: response.rows, resultOf: (r) => r.result);
    });
  }

  @override
  Future<List<OwnBmcFatSnfRow>> getOwnBmcFatSnf({
    required String fromDate,
    required String toDate,
    required String mccCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getOwnBmcFatSnf(
        fromDate: fromDate,
        toDate: toDate,
        mccCode: mccCode,
      );
      return _gate(rows: response.rows, resultOf: (r) => r.result);
    });
  }
}
