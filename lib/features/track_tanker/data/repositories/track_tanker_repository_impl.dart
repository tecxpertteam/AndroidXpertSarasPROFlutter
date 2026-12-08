import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/track_tanker_repository.dart';
import '../datasources/track_tanker_remote_datasource.dart';
import '../models/track_tanker_models.dart';

class TrackTankerRepositoryImpl
    with BaseRepository
    implements TrackTankerRepository {
  TrackTankerRepositoryImpl(this._remote);

  final TrackTankerRemoteDataSource _remote;

  @override
  Future<List<TrackTankerLocationItem>> getLocationPoints({
    String vehicleNo = kTrackTankerVehicleNo,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getLocation(vehicleNo: vehicleNo);
      final points = response.points ?? const [];
      if (points.isEmpty) {
        throw const ServerException(message: 'No data found');
      }
      final first = points.first;
      if ((first.result ?? '').toLowerCase() != 'true') {
        throw const ServerException(message: 'No data found');
      }
      return points;
    });
  }
}
