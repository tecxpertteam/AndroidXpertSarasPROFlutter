import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/society_collection_repository.dart';
import '../datasources/society_collection_remote_datasource.dart';
import '../models/society_collection_models.dart';

class SocietyCollectionRepositoryImpl
    with BaseRepository
    implements SocietyCollectionRepository {
  SocietyCollectionRepositoryImpl(this._remote);

  final SocietyCollectionRemoteDataSource _remote;

  @override
  Future<List<SocietyCollectionRow>> getLedger({
    required String fromDate,
    required String toDate,
    required String vlcUploaderCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getLedger(
        fromDate: fromDate,
        toDate: toDate,
        vlcUploaderCode: vlcUploaderCode,
      );
      return response.rows ?? const [];
    });
  }
}
