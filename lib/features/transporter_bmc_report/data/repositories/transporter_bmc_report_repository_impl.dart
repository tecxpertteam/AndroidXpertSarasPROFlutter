import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/base_repository.dart';
import '../../../../core/services/json_cache_store.dart';
import '../../domain/repositories/transporter_bmc_report_repository.dart';
import '../datasources/transporter_bmc_report_remote_datasource.dart';
import '../models/transporter_bmc_report_models.dart';

class TransporterBmcReportRepositoryImpl
    with BaseRepository
    implements TransporterBmcReportRepository {
  TransporterBmcReportRepositoryImpl({
    required TransporterBmcReportRemoteDataSource remote,
    required JsonCacheStore cache,
  }) : _remote = remote,
       _cache = cache;

  final TransporterBmcReportRemoteDataSource _remote;
  final JsonCacheStore _cache;

  @override
  Future<List<TransporterRouteItem>> getRoutes() async {
    try {
      final routes = await safeApiCall(() async {
        final response = await _remote.getRoutes();
        final list = response.routes ?? const [];
        if (list.isEmpty) {
          throw const ServerException(message: 'No routes found');
        }
        return list;
      });
      await _cache.putJsonList(
        CacheKeys.transporterRoutes,
        routes.map((e) => e.toJson()).toList(growable: false),
      );
      return routes;
    } on NetworkFailure {
      final cached = _cache.getJsonList(CacheKeys.transporterRoutes);
      if (cached != null && cached.isNotEmpty) {
        return cached
            .map(TransporterRouteItem.fromJson)
            .toList(growable: false);
      }
      rethrow;
    }
  }

  @override
  Future<List<TransporterTripRow>> getTrips({
    required String date,
    required String routeCode,
  }) {
    return safeApiCall(() async {
      final response = await _remote.getTrips(date: date, routeCode: routeCode);
      return response.rows ?? const [];
    });
  }
}
