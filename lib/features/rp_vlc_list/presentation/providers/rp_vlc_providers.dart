import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/base_repository.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/rp_vlc_remote_datasource.dart';
import '../../data/models/rp_vlc_models.dart';

final rpVlcRemoteDataSourceProvider = Provider<RpVlcRemoteDataSource>((ref) {
  return RpVlcRemoteDataSource(
    client: ref.watch(dioClientProvider),
    prefs: ref.watch(prefsServiceProvider),
  );
});

class RpVlcListState {
  const RpVlcListState({
    this.fromDate,
    this.toDate,
    this.items = const [],
    this.isBusy = false,
    this.message,
    this.isError = false,
  });

  final String? fromDate;
  final String? toDate;
  final List<RpVlcItem> items;
  final bool isBusy;
  final String? message;
  final bool isError;

  RpVlcListState copyWith({
    String? fromDate,
    String? toDate,
    List<RpVlcItem>? items,
    bool? isBusy,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearToDate = false,
    bool clearItems = false,
  }) {
    return RpVlcListState(
      fromDate: fromDate ?? this.fromDate,
      toDate: clearToDate ? null : (toDate ?? this.toDate),
      items: clearItems ? const [] : (items ?? this.items),
      isBusy: isBusy ?? this.isBusy,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final rpVlcListControllerProvider =
    StateNotifierProvider.autoDispose<RpVlcListController, RpVlcListState>(
      (ref) => RpVlcListController(ref),
    );

class RpVlcListController extends StateNotifier<RpVlcListState>
    with BaseRepository {
  RpVlcListController(this._ref) : super(const RpVlcListState());

  final Ref _ref;

  RpVlcRemoteDataSource get _remote => _ref.read(rpVlcRemoteDataSourceProvider);

  Future<void> setFromDate(DateTime date) async {
    final from = AppDateUtils.toApiDate(date);
    state = state.copyWith(
      fromDate: from,
      clearToDate: true,
      clearItems: true,
      clearMessage: true,
      isBusy: true,
    );
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final cycle = await safeApiCall(
        () => _remote.getPaymentCycle(mccCode: prefs.mccCode, fromDate: from),
      );
      final to = cycle.paymentCycle?.firstOrNull?.code;
      if (to == null || to.isEmpty) {
        state = state.copyWith(
          isBusy: false,
          message: cycle.error ?? 'No data found',
          isError: true,
          clearItems: true,
        );
        return;
      }
      state = state.copyWith(toDate: to);
      await _loadList(from, to);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
        clearItems: true,
      );
    }
  }

  Future<void> _loadList(String from, String to) async {
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final response = await safeApiCall(
        () => _remote.getRpVlcList(fromDate: from, toDate: to),
      );
      final items = response.items ?? const [];
      if (items.isEmpty) {
        state = state.copyWith(
          isBusy: false,
          items: const [],
          message: response.errorMsg ?? 'No data found',
          isError: true,
        );
        return;
      }
      state = state.copyWith(isBusy: false, items: items, isError: false);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
        clearItems: true,
      );
    }
  }
}
