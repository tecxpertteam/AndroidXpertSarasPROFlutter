import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/dbt_register_remote_datasource.dart';
import '../../data/models/dbt_register_models.dart';
import '../../data/repositories/dbt_register_repository_impl.dart';
import '../../domain/repositories/dbt_register_repository.dart';

final dbtRegisterRemoteDataSourceProvider =
    Provider<DbtRegisterRemoteDataSource>((ref) {
      return DbtRegisterRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final dbtRegisterRepositoryProvider = Provider<DbtRegisterRepository>((ref) {
  return DbtRegisterRepositoryImpl(
    ref.watch(dbtRegisterRemoteDataSourceProvider),
  );
});

class DbtRegisterArgs {
  const DbtRegisterArgs({
    required this.vlcCode,
    required this.vlcName,
    required this.mccCode,
    this.initialFromDate,
  });

  final String vlcCode;
  final String vlcName;
  final String mccCode;
  final String? initialFromDate;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DbtRegisterArgs &&
          vlcCode == other.vlcCode &&
          vlcName == other.vlcName &&
          mccCode == other.mccCode &&
          initialFromDate == other.initialFromDate;

  @override
  int get hashCode => Object.hash(vlcCode, vlcName, mccCode, initialFromDate);
}

class DbtRegisterState {
  const DbtRegisterState({
    this.rows = const [],
    this.fromDate,
    this.toDate,
    this.canSkipCycle = false,
    this.isBusy = false,
    this.message,
    this.isError = false,
  });

  final List<DbtSummaryRow> rows;
  final String? fromDate;
  final String? toDate;
  final bool canSkipCycle;
  final bool isBusy;
  final String? message;
  final bool isError;

  DbtRegisterState copyWith({
    List<DbtSummaryRow>? rows,
    String? fromDate,
    String? toDate,
    bool? canSkipCycle,
    bool? isBusy,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearToDate = false,
    bool clearRows = false,
  }) {
    return DbtRegisterState(
      rows: clearRows ? const [] : (rows ?? this.rows),
      fromDate: fromDate ?? this.fromDate,
      toDate: clearToDate ? null : (toDate ?? this.toDate),
      canSkipCycle: canSkipCycle ?? this.canSkipCycle,
      isBusy: isBusy ?? this.isBusy,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final dbtRegisterControllerProvider = StateNotifierProvider.autoDispose
    .family<DbtRegisterController, DbtRegisterState, DbtRegisterArgs>((
      ref,
      args,
    ) {
      return DbtRegisterController(ref, args);
    });

class DbtRegisterController extends StateNotifier<DbtRegisterState> {
  DbtRegisterController(this._ref, this.args)
    : super(const DbtRegisterState()) {
    final initial = args.initialFromDate;
    if (initial != null && initial.isNotEmpty) {
      Future.microtask(() => _onFromDateSelected(initial));
    }
  }

  final Ref _ref;
  final DbtRegisterArgs args;

  DbtRegisterRepository get _repo => _ref.read(dbtRegisterRepositoryProvider);

  Future<void> selectFromDate(DateTime date) async {
    await _onFromDateSelected(AppDateUtils.toApiDate(date));
  }

  Future<void> _onFromDateSelected(String from) async {
    state = state.copyWith(
      fromDate: from,
      clearToDate: true,
      clearRows: true,
      clearMessage: true,
      isBusy: true,
    );
    try {
      var canSkip = false;
      try {
        canSkip = await _repo.canSkipPaymentCycle();
      } catch (_) {
        canSkip = false;
      }
      state = state.copyWith(canSkipCycle: canSkip);
      if (canSkip) {
        // Native: wait for manual To Date when skip flag is on.
        state = state.copyWith(isBusy: false);
        return;
      }
      final toDate = await _repo.getPaymentCycleToDate(
        mccCode: args.mccCode,
        fromDate: from,
      );
      state = state.copyWith(toDate: toDate);
      await _loadSummary(from, toDate);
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

  Future<void> selectToDate(DateTime date) async {
    if (state.fromDate == null || state.fromDate!.isEmpty) {
      state = state.copyWith(message: 'Please select from date', isError: true);
      return;
    }
    if (!state.canSkipCycle) {
      state = state.copyWith(
        message: 'Not allowed to update date',
        isError: true,
      );
      return;
    }
    final to = AppDateUtils.toApiDate(date);
    state = state.copyWith(
      toDate: to,
      clearRows: true,
      clearMessage: true,
      isBusy: true,
    );
    try {
      await _loadSummary(state.fromDate!, to);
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

  Future<void> _loadSummary(String from, String to) async {
    final rows = await _repo.getSummaryRows(
      mccCode: args.mccCode,
      vlcCode: args.vlcCode,
      fromDate: from,
      toDate: to,
    );
    state = state.copyWith(rows: rows);
  }
}
