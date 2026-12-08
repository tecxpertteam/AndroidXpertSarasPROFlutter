import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/farmer_cycle_payment_remote_datasource.dart';
import '../../data/models/farmer_cycle_payment_models.dart';
import '../../data/repositories/farmer_cycle_payment_repository_impl.dart';
import '../../domain/repositories/farmer_cycle_payment_repository.dart';

final farmerCyclePaymentRemoteDataSourceProvider =
    Provider<FarmerCyclePaymentRemoteDataSource>((ref) {
      return FarmerCyclePaymentRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
      );
    });

final farmerCyclePaymentRepositoryProvider =
    Provider<FarmerCyclePaymentRepository>((ref) {
      return FarmerCyclePaymentRepositoryImpl(
        ref.watch(farmerCyclePaymentRemoteDataSourceProvider),
      );
    });

class FarmerCyclePaymentState {
  const FarmerCyclePaymentState({
    this.isBusy = false,
    this.fromDate,
    this.toDate,
    this.rows = const [],
    this.hasLoaded = false,
    this.message,
    this.isError = false,
  });

  final bool isBusy;
  final String? fromDate;
  final String? toDate;
  final List<FarmerCyclePaymentRow> rows;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  FarmerCyclePaymentState copyWith({
    bool? isBusy,
    String? fromDate,
    String? toDate,
    List<FarmerCyclePaymentRow>? rows,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearRows = false,
  }) {
    return FarmerCyclePaymentState(
      isBusy: isBusy ?? this.isBusy,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      rows: clearRows ? const [] : (rows ?? this.rows),
      hasLoaded: hasLoaded ?? this.hasLoaded,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final farmerCyclePaymentControllerProvider =
    StateNotifierProvider.autoDispose<
      FarmerCyclePaymentController,
      FarmerCyclePaymentState
    >((ref) {
      return FarmerCyclePaymentController(ref);
    });

class FarmerCyclePaymentController
    extends StateNotifier<FarmerCyclePaymentState> {
  FarmerCyclePaymentController(this._ref)
    : super(
        FarmerCyclePaymentState(
          fromDate: AppDateUtils.toApiDate(
            DateTime.now().subtract(const Duration(days: 1)),
          ),
          toDate: AppDateUtils.toApiDate(DateTime.now()),
        ),
      ) {
    load();
  }

  final Ref _ref;

  FarmerCyclePaymentRepository get _repo =>
      _ref.read(farmerCyclePaymentRepositoryProvider);

  Future<void> setFromDate(DateTime date) async {
    state = state.copyWith(
      fromDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await load();
  }

  Future<void> setToDate(DateTime date) async {
    state = state.copyWith(
      toDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await load();
  }

  Future<void> load() async {
    final from = state.fromDate ?? '';
    final to = state.toDate ?? '';
    if (from.isEmpty || to.isEmpty) {
      state = state.copyWith(
        message: 'Please select from and to date',
        isError: true,
      );
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final rows = await _repo.getRegister(
        mpCode: prefs.mpCode,
        fromDate: from,
        toDate: to,
      );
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
