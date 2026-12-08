import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/bmc_truck_sheet_repository.dart';
import '../datasources/bmc_truck_sheet_remote_datasource.dart';
import '../models/bmc_truck_sheet_models.dart';

class BmcTruckSheetRepositoryImpl
    with BaseRepository
    implements BmcTruckSheetRepository {
  BmcTruckSheetRepositoryImpl(this._remote);

  final BmcTruckSheetRemoteDataSource _remote;

  @override
  Future<BmcTruckSheetData> getTruckSheet({
    required String mccCode,
    required String date,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getTruckSheet(
        mccCode: mccCode,
        date: date,
      );
      final loving = response.loving?.firstOrNull;
      if (loving == null) {
        throw const ServerException(message: 'No data found');
      }
      if ((loving.result ?? '').toLowerCase() != 'true') {
        throw ServerException(
          message: loving.errorCode?.isNotEmpty == true
              ? loving.errorCode!
              : 'No data found',
        );
      }
      return BmcTruckSheetData(
        header: loving.responseCode?.whereType<BmcTruckHeader>().firstOrNull,
        trips:
            loving.responseTrip?.whereType<BmcTruckTrip>().toList() ?? const [],
        dcsRows:
            loving.responseDcs?.whereType<BmcTruckDcs>().toList() ?? const [],
      );
    });
  }
}
