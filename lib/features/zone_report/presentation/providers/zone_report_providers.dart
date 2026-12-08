import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/base_repository.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/zone_report_remote_datasource.dart';
import '../../data/models/zone_report_models.dart';

enum ZoneReportViewMode { summary, routeWise }

final zoneReportRemoteDataSourceProvider = Provider<ZoneReportRemoteDataSource>(
  (ref) {
    return ZoneReportRemoteDataSource(
      client: ref.watch(dioClientProvider),
      prefs: ref.watch(prefsServiceProvider),
    );
  },
);

class ZoneReportState {
  const ZoneReportState({
    this.asOnDate,
    this.viewMode = ZoneReportViewMode.summary,
    this.items = const [],
    this.searchQuery = '',
    this.isBusy = false,
    this.isLoadingMore = false,
    this.canLoadMore = false,
    this.message,
    this.isError = false,
  });

  final String? asOnDate;
  final ZoneReportViewMode viewMode;
  final List<ZoneReportRow> items;
  final String searchQuery;
  final bool isBusy;
  final bool isLoadingMore;
  final bool canLoadMore;
  final String? message;
  final bool isError;

  List<ZoneReportRow> get filteredItems {
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return items;
    return items.where((row) {
      if (viewMode == ZoneReportViewMode.routeWise) {
        return (row.routeCode ?? '').toLowerCase().contains(q);
      }
      return (row.routeCode ?? '').toLowerCase().contains(q) ||
          (row.mccName ?? '').toLowerCase().contains(q) ||
          (row.mccCodeVlcUploader ?? '').toLowerCase().contains(q);
    }).toList();
  }

  ZoneReportState copyWith({
    String? asOnDate,
    ZoneReportViewMode? viewMode,
    List<ZoneReportRow>? items,
    String? searchQuery,
    bool? isBusy,
    bool? isLoadingMore,
    bool? canLoadMore,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return ZoneReportState(
      asOnDate: asOnDate ?? this.asOnDate,
      viewMode: viewMode ?? this.viewMode,
      items: items ?? this.items,
      searchQuery: searchQuery ?? this.searchQuery,
      isBusy: isBusy ?? this.isBusy,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      canLoadMore: canLoadMore ?? this.canLoadMore,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final zoneReportControllerProvider =
    StateNotifierProvider.autoDispose<ZoneReportController, ZoneReportState>(
      (ref) => ZoneReportController(ref)..bootstrap(),
    );

class ZoneReportController extends StateNotifier<ZoneReportState>
    with BaseRepository {
  ZoneReportController(this._ref) : super(const ZoneReportState());

  final Ref _ref;
  String _pageCursor = '0';

  ZoneReportRemoteDataSource get _remote =>
      _ref.read(zoneReportRemoteDataSourceProvider);

  Future<void> bootstrap() async {
    state = state.copyWith(asOnDate: AppDateUtils.toApiDate(DateTime.now()));
    await reload();
  }

  Future<void> setAsOnDate(DateTime date) async {
    state = state.copyWith(
      asOnDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await reload();
  }

  Future<void> setViewMode(ZoneReportViewMode mode) async {
    if (state.viewMode == mode) return;
    state = state.copyWith(viewMode: mode, searchQuery: '', clearMessage: true);
    await reload();
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<void> reload() async {
    _pageCursor = '0';
    state = state.copyWith(
      isBusy: true,
      items: const [],
      canLoadMore: false,
      clearMessage: true,
    );
    await _fetchPage(append: false);
  }

  Future<void> loadMore() async {
    if (!state.canLoadMore || state.isLoadingMore || state.isBusy) return;
    state = state.copyWith(isLoadingMore: true, clearMessage: true);
    await _fetchPage(append: true);
  }

  Future<void> _fetchPage({required bool append}) async {
    final date = state.asOnDate ?? '';
    if (date.isEmpty) {
      state = state.copyWith(isBusy: false, isLoadingMore: false);
      return;
    }
    try {
      final response = await safeApiCall(() {
        if (state.viewMode == ZoneReportViewMode.summary) {
          return _remote.getSummary(asOnDate: date, maxSno: _pageCursor);
        }
        return _remote.getRouteWise(asOnDate: date, maxSno: _pageCursor);
      });
      final page = response.rows ?? const <ZoneReportRow>[];
      final merged = append ? [...state.items, ...page] : page;
      final lastSno = page.isEmpty ? '0' : (page.last.sno ?? '0');
      final canMore = lastSno.isNotEmpty && lastSno != '0' && page.isNotEmpty;
      if (canMore) _pageCursor = lastSno;

      state = state.copyWith(
        isBusy: false,
        isLoadingMore: false,
        items: merged,
        canLoadMore: canMore,
        isError: page.isEmpty && !append,
        message: page.isEmpty && !append
            ? (response.errorMsg ?? 'No data found')
            : null,
        clearMessage: !(page.isEmpty && !append),
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        isLoadingMore: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> unpost(ZoneReportRow row) async {
    final pk = row.pkId ?? '';
    if (pk.isEmpty) {
      state = state.copyWith(message: 'Unable to unpost', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final result = await safeApiCall(() => _remote.unpost(pkId: pk));
      if ((result.response ?? '').toLowerCase() == 'success') {
        state = state.copyWith(
          isBusy: false,
          message: 'Unposted successfully',
          isError: false,
        );
        await reload();
        return;
      }
      state = state.copyWith(
        isBusy: false,
        message: result.error ?? result.response ?? 'Unable to unpost',
        isError: true,
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
  }
}
