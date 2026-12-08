import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/product_status_remote_datasource.dart';
import '../../data/models/product_status_models.dart';
import '../../data/repositories/product_status_repository_impl.dart';
import '../../domain/repositories/product_status_repository.dart';

final productStatusRemoteDataSourceProvider =
    Provider<ProductStatusRemoteDataSource>((ref) {
      return ProductStatusRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final productStatusRepositoryProvider = Provider<ProductStatusRepository>((
  ref,
) {
  return ProductStatusRepositoryImpl(
    ref.watch(productStatusRemoteDataSourceProvider),
  );
});

class ProductStatusState {
  const ProductStatusState({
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
  final List<ProductStatusRow> rows;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  ProductStatusState copyWith({
    bool? isBusy,
    String? fromDate,
    String? toDate,
    List<ProductStatusRow>? rows,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearRows = false,
  }) {
    return ProductStatusState(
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

final productStatusControllerProvider =
    StateNotifierProvider.autoDispose<
      ProductStatusController,
      ProductStatusState
    >((ref) {
      return ProductStatusController(ref);
    });

class ProductStatusController extends StateNotifier<ProductStatusState> {
  ProductStatusController(this._ref)
    : super(
        ProductStatusState(
          fromDate: AppDateUtils.toApiDate(
            DateTime.now().subtract(const Duration(days: 1)),
          ),
          toDate: AppDateUtils.toApiDate(DateTime.now()),
        ),
      ) {
    load();
  }

  final Ref _ref;

  ProductStatusRepository get _repo =>
      _ref.read(productStatusRepositoryProvider);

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
