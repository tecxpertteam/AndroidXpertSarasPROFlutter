import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/tanker_testing_remote_datasource.dart';
import '../../data/models/tanker_testing_models.dart';
import '../../data/repositories/tanker_testing_repository_impl.dart';
import '../../domain/repositories/tanker_testing_repository.dart';

final tankerTestingRemoteDataSourceProvider =
    Provider<TankerTestingRemoteDataSource>((ref) {
      return TankerTestingRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final tankerTestingRepositoryProvider = Provider<TankerTestingRepository>((
  ref,
) {
  return TankerTestingRepositoryImpl(
    ref.watch(tankerTestingRemoteDataSourceProvider),
  );
});

class TankerTestingState {
  const TankerTestingState({
    this.isLoading = true,
    this.fromDate,
    this.toDate,
    this.rows = const [],
    this.hasLoaded = false,
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final String? fromDate;
  final String? toDate;
  final List<TankerTestingRow> rows;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  TankerTestingState copyWith({
    bool? isLoading,
    String? fromDate,
    String? toDate,
    List<TankerTestingRow>? rows,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearRows = false,
  }) {
    return TankerTestingState(
      isLoading: isLoading ?? this.isLoading,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      rows: clearRows ? const [] : (rows ?? this.rows),
      hasLoaded: hasLoaded ?? this.hasLoaded,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final tankerTestingControllerProvider =
    StateNotifierProvider.autoDispose<
      TankerTestingController,
      TankerTestingState
    >((ref) {
      return TankerTestingController(ref);
    });

class TankerTestingController extends StateNotifier<TankerTestingState> {
  TankerTestingController(this._ref)
    : super(
        TankerTestingState(
          fromDate: AppDateUtils.toApiDate(DateTime.now()),
          toDate: AppDateUtils.toApiDate(DateTime.now()),
        ),
      ) {
    load();
  }

  final Ref _ref;

  TankerTestingRepository get _repo =>
      _ref.read(tankerTestingRepositoryProvider);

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
    if (from.isEmpty) {
      state = state.copyWith(message: 'Please select from date', isError: true);
      return;
    }
    if (to.isEmpty) {
      state = state.copyWith(message: 'Please select to date', isError: true);
      return;
    }
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final rows = await _repo.getDetails(fromDate: from, toDate: to);
      state = state.copyWith(isLoading: false, hasLoaded: true, rows: rows);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        hasLoaded: true,
        clearRows: true,
        message: failure.message,
        isError: true,
      );
    }
  }
}
