import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/farmer_milk_purchase_remote_datasource.dart';
import '../../data/models/farmer_milk_purchase_models.dart';
import '../../data/repositories/farmer_milk_purchase_repository_impl.dart';
import '../../domain/repositories/farmer_milk_purchase_repository.dart';

final farmerMilkPurchaseRemoteDataSourceProvider =
    Provider<FarmerMilkPurchaseRemoteDataSource>((ref) {
      return FarmerMilkPurchaseRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
      );
    });

final farmerMilkPurchaseRepositoryProvider =
    Provider<FarmerMilkPurchaseRepository>((ref) {
      return FarmerMilkPurchaseRepositoryImpl(
        ref.watch(farmerMilkPurchaseRemoteDataSourceProvider),
      );
    });

class FarmerMilkPurchaseState {
  const FarmerMilkPurchaseState({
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
  final List<FarmerMilkPurchaseRow> rows;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  FarmerMilkPurchaseState copyWith({
    bool? isBusy,
    String? fromDate,
    String? toDate,
    List<FarmerMilkPurchaseRow>? rows,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearRows = false,
  }) {
    return FarmerMilkPurchaseState(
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

final farmerMilkPurchaseControllerProvider =
    StateNotifierProvider.autoDispose<
      FarmerMilkPurchaseController,
      FarmerMilkPurchaseState
    >((ref) {
      return FarmerMilkPurchaseController(ref);
    });

class FarmerMilkPurchaseController
    extends StateNotifier<FarmerMilkPurchaseState> {
  FarmerMilkPurchaseController(this._ref)
    : super(
        FarmerMilkPurchaseState(
          fromDate: AppDateUtils.toApiDate(
            DateTime.now().subtract(const Duration(days: 1)),
          ),
          toDate: AppDateUtils.toApiDate(DateTime.now()),
        ),
      ) {
    load();
  }

  final Ref _ref;

  FarmerMilkPurchaseRepository get _repo =>
      _ref.read(farmerMilkPurchaseRepositoryProvider);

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
