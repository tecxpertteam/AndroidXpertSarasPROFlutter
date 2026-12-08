import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/farmer_profile_repository.dart';
import '../datasources/farmer_profile_remote_datasource.dart';
import '../models/farmer_profile_models.dart';

class FarmerProfileRepositoryImpl
    with BaseRepository
    implements FarmerProfileRepository {
  FarmerProfileRepositoryImpl(this._remote);

  final FarmerProfileRemoteDataSource _remote;

  @override
  Future<FarmerProfileItem> getProfile({required String mpCode}) {
    return safeApiCall(() async {
      final response = await _remote.getProfile(mpCode: mpCode);
      final item = response.rows?.firstOrNull;
      if (item == null) {
        throw ServerException(
          message: response.error?.isNotEmpty == true
              ? response.error!
              : 'No profile data found',
        );
      }
      return item;
    });
  }
}
