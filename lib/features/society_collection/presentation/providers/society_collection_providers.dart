import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/society_collection_remote_datasource.dart';
import '../../data/models/society_collection_models.dart';
import '../../data/repositories/society_collection_repository_impl.dart';
import '../../domain/repositories/society_collection_repository.dart';

final societyCollectionRemoteDataSourceProvider =
    Provider<SocietyCollectionRemoteDataSource>((ref) {
      return SocietyCollectionRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final societyCollectionRepositoryProvider =
    Provider<SocietyCollectionRepository>((ref) {
      return SocietyCollectionRepositoryImpl(
        ref.watch(societyCollectionRemoteDataSourceProvider),
      );
    });

class SocietyCollectionArgs {
  const SocietyCollectionArgs({this.initialDate});

  /// Optional dashboard banner date (`dd-MMM-yyyy` or parseable API date).
  final String? initialDate;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SocietyCollectionArgs && initialDate == other.initialDate;

  @override
  int get hashCode => initialDate.hashCode;
}

class SocietyCollectionState {
  const SocietyCollectionState({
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
  final List<SocietyCollectionRow> rows;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  SocietyCollectionState copyWith({
    bool? isBusy,
    String? fromDate,
    String? toDate,
    List<SocietyCollectionRow>? rows,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearRows = false,
  }) {
    return SocietyCollectionState(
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

final societyCollectionControllerProvider = StateNotifierProvider.autoDispose
    .family<
      SocietyCollectionController,
      SocietyCollectionState,
      SocietyCollectionArgs
    >((ref, args) {
      return SocietyCollectionController(ref, args);
    });

class SocietyCollectionController
    extends StateNotifier<SocietyCollectionState> {
  SocietyCollectionController(this._ref, this.args) : super(_initial(args)) {
    load();
  }

  final Ref _ref;
  final SocietyCollectionArgs args;

  SocietyCollectionRepository get _repo =>
      _ref.read(societyCollectionRepositoryProvider);

  static SocietyCollectionState _initial(SocietyCollectionArgs args) {
    final seed = args.initialDate;
    final parsed = AppDateUtils.tryParseApi(seed);
    if (parsed != null) {
      final d = AppDateUtils.toApiDate(parsed);
      return SocietyCollectionState(fromDate: d, toDate: d);
    }
    final now = DateTime.now();
    return SocietyCollectionState(
      fromDate: AppDateUtils.toApiDate(now.subtract(const Duration(days: 1))),
      toDate: AppDateUtils.toApiDate(now),
    );
  }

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
      final rows = await _repo.getLedger(
        fromDate: from,
        toDate: to,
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
