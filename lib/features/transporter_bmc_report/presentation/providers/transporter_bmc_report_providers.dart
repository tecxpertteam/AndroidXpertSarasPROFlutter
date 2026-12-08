import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/transporter_bmc_report_remote_datasource.dart';
import '../../data/models/transporter_bmc_report_models.dart';
import '../../data/repositories/transporter_bmc_report_repository_impl.dart';
import '../../domain/repositories/transporter_bmc_report_repository.dart';

final transporterBmcReportRemoteDataSourceProvider =
    Provider<TransporterBmcReportRemoteDataSource>((ref) {
      return TransporterBmcReportRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final transporterBmcReportRepositoryProvider =
    Provider<TransporterBmcReportRepository>((ref) {
      return TransporterBmcReportRepositoryImpl(
        remote: ref.watch(transporterBmcReportRemoteDataSourceProvider),
        cache: ref.watch(jsonCacheStoreProvider),
      );
    });

class TransporterBmcReportState {
  const TransporterBmcReportState({
    this.isLoading = true,
    this.isBusy = false,
    this.date,
    this.routes = const [],

    /// Native sends dropdown **Name** as `RouteCode`.
    this.selectedRouteName,
    this.rows = const [],
    this.hasLoaded = false,
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final bool isBusy;
  final String? date;
  final List<TransporterRouteItem> routes;
  final String? selectedRouteName;
  final List<TransporterTripRow> rows;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  TransporterBmcReportState copyWith({
    bool? isLoading,
    bool? isBusy,
    String? date,
    List<TransporterRouteItem>? routes,
    String? selectedRouteName,
    List<TransporterTripRow>? rows,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearRows = false,
    bool clearRoute = false,
  }) {
    return TransporterBmcReportState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      date: date ?? this.date,
      routes: routes ?? this.routes,
      selectedRouteName: clearRoute
          ? null
          : (selectedRouteName ?? this.selectedRouteName),
      rows: clearRows ? const [] : (rows ?? this.rows),
      hasLoaded: hasLoaded ?? this.hasLoaded,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final transporterBmcReportControllerProvider =
    StateNotifierProvider.autoDispose<
      TransporterBmcReportController,
      TransporterBmcReportState
    >((ref) {
      return TransporterBmcReportController(ref);
    });

class TransporterBmcReportController
    extends StateNotifier<TransporterBmcReportState> {
  TransporterBmcReportController(this._ref)
    : super(
        TransporterBmcReportState(date: AppDateUtils.toApiDate(DateTime.now())),
      ) {
    bootstrap();
  }

  final Ref _ref;

  TransporterBmcReportRepository get _repo =>
      _ref.read(transporterBmcReportRepositoryProvider);

  Future<void> bootstrap() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final routes = await _repo.getRoutes();
      state = state.copyWith(isLoading: false, routes: routes);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> setDate(DateTime date) async {
    state = state.copyWith(
      date: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    if (state.selectedRouteName != null) {
      await loadTrips();
    }
  }

  Future<void> selectRoute(String? routeName) async {
    if (routeName == null || routeName.isEmpty) return;
    state = state.copyWith(selectedRouteName: routeName, clearMessage: true);
    await loadTrips();
  }

  Future<void> loadTrips() async {
    final date = state.date ?? '';
    final route = state.selectedRouteName ?? '';
    if (date.isEmpty) {
      state = state.copyWith(message: 'Please select date', isError: true);
      return;
    }
    if (route.isEmpty) {
      state = state.copyWith(message: 'Please select route', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final rows = await _repo.getTrips(date: date, routeCode: route);
      state = state.copyWith(isBusy: false, hasLoaded: true, rows: rows);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        hasLoaded: true,
        clearRows: true,
        message: failure.message,
        isError: true,
      );
    }
  }
}
