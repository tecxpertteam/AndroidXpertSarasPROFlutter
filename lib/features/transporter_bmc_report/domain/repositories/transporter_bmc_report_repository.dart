import '../../data/models/transporter_bmc_report_models.dart';

abstract class TransporterBmcReportRepository {
  Future<List<TransporterRouteItem>> getRoutes();

  Future<List<TransporterTripRow>> getTrips({
    required String date,
    required String routeCode,
  });
}
