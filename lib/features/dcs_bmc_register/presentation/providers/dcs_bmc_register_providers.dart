import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/dcs_bmc_register_remote_datasource.dart';
import '../../data/models/dcs_bmc_register_models.dart';
import '../../data/repositories/dcs_bmc_register_repository_impl.dart';
import '../../domain/repositories/dcs_bmc_register_repository.dart';

final dcsBmcRegisterRemoteDataSourceProvider =
    Provider<DcsBmcRegisterRemoteDataSource>((ref) {
      return DcsBmcRegisterRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final dcsBmcRegisterRepositoryProvider = Provider<DcsBmcRegisterRepository>((
  ref,
) {
  return DcsBmcRegisterRepositoryImpl(
    ref.watch(dcsBmcRegisterRemoteDataSourceProvider),
  );
});

class DcsBmcRegisterState {
  const DcsBmcRegisterState({
    this.isBusy = false,
    this.fromDate,
    this.toDate,
    this.reportType,
    this.dcsRows = const [],
    this.tripRows = const [],
    this.qcRows = const [],
    this.ownRows = const [],
    this.hasLoaded = false,
    this.message,
    this.isError = false,
  });

  final bool isBusy;
  final String? fromDate;
  final String? toDate;
  final DcsBmcReportType? reportType;
  final List<DcsRegisterRow> dcsRows;
  final List<TripRegisterRow> tripRows;
  final List<RetestingRow> qcRows;
  final List<OwnBmcFatSnfRow> ownRows;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  bool get hasRows => switch (reportType) {
    DcsBmcReportType.dcs => dcsRows.isNotEmpty,
    DcsBmcReportType.dispatch => tripRows.isNotEmpty,
    DcsBmcReportType.qcReport => qcRows.isNotEmpty,
    DcsBmcReportType.ownBmcFatSnf => ownRows.isNotEmpty,
    null => false,
  };

  DcsBmcRegisterState copyWith({
    bool? isBusy,
    String? fromDate,
    String? toDate,
    DcsBmcReportType? reportType,
    List<DcsRegisterRow>? dcsRows,
    List<TripRegisterRow>? tripRows,
    List<RetestingRow>? qcRows,
    List<OwnBmcFatSnfRow>? ownRows,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearRows = false,
  }) {
    return DcsBmcRegisterState(
      isBusy: isBusy ?? this.isBusy,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      reportType: reportType ?? this.reportType,
      dcsRows: clearRows ? const [] : (dcsRows ?? this.dcsRows),
      tripRows: clearRows ? const [] : (tripRows ?? this.tripRows),
      qcRows: clearRows ? const [] : (qcRows ?? this.qcRows),
      ownRows: clearRows ? const [] : (ownRows ?? this.ownRows),
      hasLoaded: hasLoaded ?? this.hasLoaded,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final dcsBmcRegisterControllerProvider =
    StateNotifierProvider.autoDispose<
      DcsBmcRegisterController,
      DcsBmcRegisterState
    >((ref) {
      return DcsBmcRegisterController(ref);
    });

class DcsBmcRegisterController extends StateNotifier<DcsBmcRegisterState> {
  DcsBmcRegisterController(this._ref)
    : super(
        DcsBmcRegisterState(
          fromDate: AppDateUtils.toApiDate(DateTime.now()),
          toDate: AppDateUtils.toApiDate(DateTime.now()),
        ),
      );

  final Ref _ref;

  DcsBmcRegisterRepository get _repo =>
      _ref.read(dcsBmcRegisterRepositoryProvider);

  void setFromDate(DateTime date) {
    state = state.copyWith(
      fromDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
  }

  void setToDate(DateTime date) {
    state = state.copyWith(
      toDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
  }

  Future<void> selectType(DcsBmcReportType? type) async {
    if (type == null) return;
    state = state.copyWith(
      reportType: type,
      clearMessage: true,
      clearRows: true,
      hasLoaded: false,
    );
    await load();
  }

  Future<void> load() async {
    final type = state.reportType;
    final from = state.fromDate ?? '';
    final to = state.toDate ?? '';
    if (type == null) {
      state = state.copyWith(
        message: 'Please select report type',
        isError: true,
      );
      return;
    }
    if (from.isEmpty || to.isEmpty) {
      state = state.copyWith(
        message: 'Please select from and to date',
        isError: true,
      );
      return;
    }

    state = state.copyWith(isBusy: true, clearMessage: true, clearRows: true);
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final mcc = prefs.mccCode;
      switch (type) {
        case DcsBmcReportType.dcs:
          final rows = await _repo.getDcsRegister(
            fromDate: from,
            toDate: to,
            mccCode: mcc,
          );
          state = state.copyWith(isBusy: false, hasLoaded: true, dcsRows: rows);
        case DcsBmcReportType.dispatch:
          final rows = await _repo.getTripRegister(
            fromDate: from,
            toDate: to,
            mccCode: mcc,
          );
          state = state.copyWith(
            isBusy: false,
            hasLoaded: true,
            tripRows: rows,
          );
        case DcsBmcReportType.qcReport:
          final rows = await _repo.getRetestingReport(
            fromDate: from,
            toDate: to,
            mccCode: mcc,
          );
          state = state.copyWith(isBusy: false, hasLoaded: true, qcRows: rows);
        case DcsBmcReportType.ownBmcFatSnf:
          final rows = await _repo.getOwnBmcFatSnf(
            fromDate: from,
            toDate: to,
            mccCode: mcc,
          );
          state = state.copyWith(isBusy: false, hasLoaded: true, ownRows: rows);
      }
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
