import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/tanker_testing_repository.dart';
import '../datasources/tanker_testing_remote_datasource.dart';
import '../models/tanker_testing_models.dart';

class TankerTestingRepositoryImpl
    with BaseRepository
    implements TankerTestingRepository {
  TankerTestingRepositoryImpl(this._remote);

  final TankerTestingRemoteDataSource _remote;

  @override
  Future<List<TankerTestingRow>> getDetails({
    required String fromDate,
    required String toDate,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getDetails(
        fromDate: fromDate,
        toDate: toDate,
      );
      final rows = response.rows;
      if (rows == null || rows.isEmpty) {
        final err = response.error?.trim();
        if (err != null && err.isNotEmpty) {
          throw ServerException(message: err);
        }
        return const [];
      }
      final ok = (rows.first.result ?? '').toLowerCase() == 'true';
      if (!ok) return const [];

      // Native blanks the last row in the adapter/export (trailing filler).
      if (rows.length > 1) {
        return rows.sublist(0, rows.length - 1);
      }
      return rows;
    });
  }
}
