import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/farmer_sale_register_remote_datasource.dart';
import '../../data/models/farmer_sale_register_models.dart';
import '../../data/repositories/farmer_sale_register_repository_impl.dart';
import '../../domain/repositories/farmer_sale_register_repository.dart';

final farmerSaleRegisterRemoteDataSourceProvider =
    Provider<FarmerSaleRegisterRemoteDataSource>((ref) {
      return FarmerSaleRegisterRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final farmerSaleRegisterRepositoryProvider =
    Provider<FarmerSaleRegisterRepository>((ref) {
      return FarmerSaleRegisterRepositoryImpl(
        ref.watch(farmerSaleRegisterRemoteDataSourceProvider),
      );
    });

class FarmerSaleRegisterState {
  const FarmerSaleRegisterState({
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
  final List<FarmerSaleRegisterRow> rows;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  FarmerSaleRegisterState copyWith({
    bool? isBusy,
    String? fromDate,
    String? toDate,
    List<FarmerSaleRegisterRow>? rows,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearRows = false,
  }) {
    return FarmerSaleRegisterState(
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

final farmerSaleRegisterControllerProvider =
    StateNotifierProvider.autoDispose<
      FarmerSaleRegisterController,
      FarmerSaleRegisterState
    >((ref) {
      return FarmerSaleRegisterController(ref);
    });

class FarmerSaleRegisterController
    extends StateNotifier<FarmerSaleRegisterState> {
  FarmerSaleRegisterController(this._ref)
    : super(
        FarmerSaleRegisterState(
          fromDate: AppDateUtils.toApiDate(
            DateTime.now().subtract(const Duration(days: 1)),
          ),
          toDate: AppDateUtils.toApiDate(DateTime.now()),
        ),
      ) {
    load();
  }

  final Ref _ref;

  FarmerSaleRegisterRepository get _repo =>
      _ref.read(farmerSaleRegisterRepositoryProvider);

  Future<void> setFromDate(DateTime date) async {
    state = state.copyWith(
      fromDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await _resolveCycleAndLoad();
  }

  Future<void> _resolveCycleAndLoad() async {
    final from = state.fromDate ?? '';
    if (from.isEmpty) return;
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final to = await _repo.getPaymentCycleToDate(
        mccCode: prefs.mccCode,
        fromDate: from,
      );
      state = state.copyWith(toDate: to);
      await load();
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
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
      final rows = await _repo.getProductStatus(
        fromDate: from,
        toDate: to,
        mccCode: prefs.mccCode,
        vlcUploaderCode: prefs.vlcCodeUploader,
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
