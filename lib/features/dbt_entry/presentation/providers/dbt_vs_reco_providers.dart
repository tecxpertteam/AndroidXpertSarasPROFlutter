import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/dbt_vs_reco_remote_datasource.dart';
import '../../data/models/dbt_vs_reco_models.dart';
import '../../data/repositories/dbt_vs_reco_repository_impl.dart';
import '../../domain/repositories/dbt_vs_reco_repository.dart';

final dbtVsRecoRemoteDataSourceProvider = Provider<DbtVsRecoRemoteDataSource>((
  ref,
) {
  return DbtVsRecoRemoteDataSourceImpl(
    client: ref.watch(dioClientProvider),
    prefs: ref.watch(prefsServiceProvider),
  );
});

final dbtVsRecoRepositoryProvider = Provider<DbtVsRecoRepository>((ref) {
  return DbtVsRecoRepositoryImpl(ref.watch(dbtVsRecoRemoteDataSourceProvider));
});

/// Native spinner labels → API sends first character (D/Z, A/M/U).
enum DbtVsRecoZoneMode {
  dcsWise('DCS Wise', 'D'),
  zoneWise('Zone Wise', 'Z');

  const DbtVsRecoZoneMode(this.label, this.apiCode);
  final String label;
  final String apiCode;
}

enum DbtVsRecoMatchMode {
  all('All', 'A'),
  matched('Matched', 'M'),
  unmatched('Unmatched', 'U');

  const DbtVsRecoMatchMode(this.label, this.apiCode);
  final String label;
  final String apiCode;
}

class DbtVsRecoState {
  const DbtVsRecoState({
    this.rows = const [],
    this.fromDate,
    this.toDate,
    this.zoneMode = DbtVsRecoZoneMode.dcsWise,
    this.matchMode = DbtVsRecoMatchMode.all,
    this.isBusy = false,
    this.message,
    this.isError = false,
  });

  final List<DbtVsRecoRow> rows;
  final String? fromDate;
  final String? toDate;
  final DbtVsRecoZoneMode zoneMode;
  final DbtVsRecoMatchMode matchMode;
  final bool isBusy;
  final String? message;
  final bool isError;

  bool get isZoneView =>
      rows.isNotEmpty &&
      (rows.first.dcsCode == null || rows.first.dcsCode!.isEmpty);

  DbtVsRecoState copyWith({
    List<DbtVsRecoRow>? rows,
    String? fromDate,
    String? toDate,
    DbtVsRecoZoneMode? zoneMode,
    DbtVsRecoMatchMode? matchMode,
    bool? isBusy,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearToDate = false,
    bool clearRows = false,
  }) {
    return DbtVsRecoState(
      rows: clearRows ? const [] : (rows ?? this.rows),
      fromDate: fromDate ?? this.fromDate,
      toDate: clearToDate ? null : (toDate ?? this.toDate),
      zoneMode: zoneMode ?? this.zoneMode,
      matchMode: matchMode ?? this.matchMode,
      isBusy: isBusy ?? this.isBusy,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final dbtVsRecoControllerProvider =
    StateNotifierProvider.autoDispose<DbtVsRecoController, DbtVsRecoState>((
      ref,
    ) {
      return DbtVsRecoController(ref);
    });

class DbtVsRecoController extends StateNotifier<DbtVsRecoState> {
  DbtVsRecoController(this._ref) : super(const DbtVsRecoState());

  final Ref _ref;

  DbtVsRecoRepository get _repo => _ref.read(dbtVsRecoRepositoryProvider);

  Future<void> selectFromDate(DateTime date) async {
    final from = AppDateUtils.toApiDate(date);
    final mcc = _ref.read(prefsServiceProvider).mccCode;
    state = state.copyWith(
      fromDate: from,
      clearToDate: true,
      clearRows: true,
      clearMessage: true,
      isBusy: true,
    );
    try {
      final toDate = await _repo.getPaymentCycleToDate(
        mccCode: mcc,
        fromDate: from,
      );
      state = state.copyWith(toDate: toDate);
      await _load();
      state = state.copyWith(isBusy: false);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        clearToDate: true,
        clearRows: true,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> setZoneMode(DbtVsRecoZoneMode mode) async {
    if (state.zoneMode == mode) return;
    state = state.copyWith(zoneMode: mode, clearMessage: true);
    if (state.fromDate != null && state.toDate != null) {
      await refresh();
    }
  }

  Future<void> setMatchMode(DbtVsRecoMatchMode mode) async {
    if (state.matchMode == mode) return;
    state = state.copyWith(matchMode: mode, clearMessage: true);
    if (state.fromDate != null && state.toDate != null) {
      await refresh();
    }
  }

  Future<void> refresh() async {
    if (state.fromDate == null || state.toDate == null) {
      state = state.copyWith(message: 'Please select from date', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true, clearRows: true);
    try {
      await _load();
      state = state.copyWith(isBusy: false);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        clearRows: true,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> _load() async {
    final rows = await _repo.getRows(
      fromDate: state.fromDate!,
      toDate: state.toDate!,
      zoneDcsWise: state.zoneMode.apiCode,
      allMatchUnmatch: state.matchMode.apiCode,
    );
    state = state.copyWith(rows: rows);
  }
}
