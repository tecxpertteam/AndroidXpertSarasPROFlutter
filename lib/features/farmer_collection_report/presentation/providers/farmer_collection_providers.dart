import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/farmer_collection_remote_datasource.dart';
import '../../data/models/farmer_collection_models.dart';
import '../../data/repositories/farmer_collection_repository_impl.dart';
import '../../domain/repositories/farmer_collection_repository.dart';

final farmerCollectionRemoteDataSourceProvider =
    Provider<FarmerCollectionRemoteDataSource>((ref) {
      return FarmerCollectionRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final farmerCollectionRepositoryProvider = Provider<FarmerCollectionRepository>(
  (ref) {
    return FarmerCollectionRepositoryImpl(
      ref.watch(farmerCollectionRemoteDataSourceProvider),
    );
  },
);

class FarmerCollectionState {
  const FarmerCollectionState({
    this.farmers = const [],
    this.rows = const [],
    this.fromDate,
    this.toDate,
    this.selectedMpUploaderCode = '',
    this.showRateAmount = false,
    this.isBusy = false,
    this.message,
    this.isError = false,
  });

  final List<FarmerCollMpItem> farmers;
  final List<FarmerCollLedgerRow> rows;
  final String? fromDate;
  final String? toDate;

  /// Empty string = ALL (native sends `""` for MPUploaderCode).
  final String selectedMpUploaderCode;
  final bool showRateAmount;
  final bool isBusy;
  final String? message;
  final bool isError;

  FarmerCollectionState copyWith({
    List<FarmerCollMpItem>? farmers,
    List<FarmerCollLedgerRow>? rows,
    String? fromDate,
    String? toDate,
    String? selectedMpUploaderCode,
    bool? showRateAmount,
    bool? isBusy,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearRows = false,
  }) {
    return FarmerCollectionState(
      farmers: farmers ?? this.farmers,
      rows: clearRows ? const [] : (rows ?? this.rows),
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      selectedMpUploaderCode:
          selectedMpUploaderCode ?? this.selectedMpUploaderCode,
      showRateAmount: showRateAmount ?? this.showRateAmount,
      isBusy: isBusy ?? this.isBusy,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final farmerCollectionControllerProvider =
    StateNotifierProvider.autoDispose<
      FarmerCollectionController,
      FarmerCollectionState
    >((ref) {
      return FarmerCollectionController(ref);
    });

class FarmerCollectionController extends StateNotifier<FarmerCollectionState> {
  FarmerCollectionController(this._ref) : super(_initialState()) {
    _bootstrap();
  }

  final Ref _ref;

  FarmerCollectionRepository get _repo =>
      _ref.read(farmerCollectionRepositoryProvider);

  static FarmerCollectionState _initialState() {
    final now = DateTime.now();
    final yesterday = now.subtract(const Duration(days: 1));
    return FarmerCollectionState(
      fromDate: AppDateUtils.toApiDate(yesterday),
      toDate: AppDateUtils.toApiDate(now),
    );
  }

  Future<void> _bootstrap() async {
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      List<FarmerCollMpItem> farmers = const [];
      try {
        farmers = await _repo.getFarmerList();
      } catch (e) {
        final failure = e is Failure
            ? e
            : ErrorHandler.mapExceptionToFailure(e);
        state = state.copyWith(message: failure.message, isError: true);
      }

      var showRate = false;
      try {
        showRate = await _repo.showRateAndAmount();
      } catch (_) {
        showRate = false;
      }

      state = state.copyWith(farmers: farmers, showRateAmount: showRate);
      await _loadLedger();
      state = state.copyWith(isBusy: false);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> setFromDate(DateTime date) async {
    state = state.copyWith(
      fromDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await refresh();
  }

  Future<void> setToDate(DateTime date) async {
    state = state.copyWith(
      toDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await refresh();
  }

  Future<void> selectFarmer(String? mpUploaderCode) async {
    state = state.copyWith(
      selectedMpUploaderCode: mpUploaderCode ?? '',
      clearMessage: true,
    );
    await refresh();
  }

  Future<void> refresh() async {
    if (state.fromDate == null || state.fromDate!.isEmpty) {
      state = state.copyWith(message: 'Please select from date', isError: true);
      return;
    }
    if (state.toDate == null || state.toDate!.isEmpty) {
      state = state.copyWith(message: 'Please select to date', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true, clearRows: true);
    try {
      await _loadLedger();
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

  Future<void> _loadLedger() async {
    final rows = await _repo.getLedger(
      fromDate: state.fromDate!,
      toDate: state.toDate!,
      mpUploaderCode: state.selectedMpUploaderCode,
    );
    state = state.copyWith(rows: rows);
  }
}
