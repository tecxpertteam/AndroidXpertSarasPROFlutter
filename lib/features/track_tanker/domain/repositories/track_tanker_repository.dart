import '../../data/datasources/track_tanker_remote_datasource.dart';
import '../../data/models/track_tanker_models.dart';

abstract class TrackTankerRepository {
  Future<List<TrackTankerLocationItem>> getLocationPoints({
    String vehicleNo = kTrackTankerVehicleNo,
  });
}
