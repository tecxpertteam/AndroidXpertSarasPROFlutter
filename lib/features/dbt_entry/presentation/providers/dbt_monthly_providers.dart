import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/models/dbt_register_models.dart';
import '../../domain/repositories/dbt_register_repository.dart';
import 'dbt_register_providers.dart';

class DbtMonthlyArgs {
  const DbtMonthlyArgs({
    required this.vlcCode,
    required this.vlcName,
    required this.mccCode,

    /// Native ActivityDBTFarmerRegister passes VLC uploader as MPCode.
    String? mpCode,
  }) : mpCode = mpCode ?? vlcCode;

  final String vlcCode;
  final String vlcName;
  final String mccCode;
  final String mpCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DbtMonthlyArgs &&
          vlcCode == other.vlcCode &&
          vlcName == other.vlcName &&
          mccCode == other.mccCode &&
          mpCode == other.mpCode;

  @override
  int get hashCode => Object.hash(vlcCode, vlcName, mccCode, mpCode);
}

class DbtMonthlyState {
  const DbtMonthlyState({
    this.rows = const [],
    this.fromDate,
    this.toDate,
    this.canSkipCycle = false,
    this.isBusy = false,
    this.message,
    this.isError = false,
  });

  final List<DbtMonthlyItem> rows;
  final String? fromDate;
  final String? toDate;
  final bool canSkipCycle;
  final bool isBusy;
  final String? message;
  final bool isError;

  DbtMonthlyState copyWith({
    List<DbtMonthlyItem>? rows,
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
    return DbtMonthlyState(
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

final dbtMonthlyControllerProvider = StateNotifierProvider.autoDispose
    .family<DbtMonthlyController, DbtMonthlyState, DbtMonthlyArgs>((ref, args) {
      return DbtMonthlyController(ref, args);
    });

class DbtMonthlyController extends StateNotifier<DbtMonthlyState> {
  DbtMonthlyController(this._ref, this.args) : super(const DbtMonthlyState());

  final Ref _ref;
  final DbtMonthlyArgs args;

  DbtRegisterRepository get _repo => _ref.read(dbtRegisterRepositoryProvider);

  Future<void> selectFromDate(DateTime date) async {
    final from = AppDateUtils.toApiDate(date);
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
        state = state.copyWith(isBusy: false);
        return;
      }
      final toDate = await _repo.getPaymentCycleToDate(
        mccCode: args.mccCode,
        fromDate: from,
      );
      state = state.copyWith(toDate: toDate);
      await _load(from, toDate);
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
    final to = AppDateUtils.toApiDate(date);
    state = state.copyWith(
      toDate: to,
      clearRows: true,
      clearMessage: true,
      isBusy: true,
    );
    try {
      await _load(state.fromDate!, to);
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

  Future<void> _load(String from, String to) async {
    final rows = await _repo.getMonthlyRows(
      mpCode: args.mpCode,
      fromDate: from,
      toDate: to,
    );
    state = state.copyWith(rows: rows);
  }
}
