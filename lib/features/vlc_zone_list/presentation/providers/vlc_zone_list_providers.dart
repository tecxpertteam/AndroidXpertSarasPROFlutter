import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/base_repository.dart';
import '../../data/datasources/vlc_zone_list_remote_datasource.dart';
import '../../data/models/vlc_zone_list_models.dart';

final vlcZoneListRemoteDataSourceProvider =
    Provider<VlcZoneListRemoteDataSource>((ref) {
      return VlcZoneListRemoteDataSource(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

class VlcZoneListState {
  const VlcZoneListState({
    this.items = const [],
    this.searchQuery = '',
    this.isBusy = false,
    this.message,
    this.isError = false,
  });

  final List<VlcZoneListItem> items;
  final String searchQuery;
  final bool isBusy;
  final String? message;
  final bool isError;

  List<VlcZoneListItem> get filteredItems {
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return items;
    return items.where((item) {
      return (item.vlcCodeUploader ?? '').toLowerCase().contains(q) ||
          (item.vlcName ?? '').toLowerCase().contains(q);
    }).toList();
  }

  VlcZoneListState copyWith({
    List<VlcZoneListItem>? items,
    String? searchQuery,
    bool? isBusy,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return VlcZoneListState(
      items: items ?? this.items,
      searchQuery: searchQuery ?? this.searchQuery,
      isBusy: isBusy ?? this.isBusy,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final vlcZoneListControllerProvider =
    StateNotifierProvider.autoDispose<VlcZoneListController, VlcZoneListState>(
      (ref) => VlcZoneListController(ref)..load(),
    );

class VlcZoneListController extends StateNotifier<VlcZoneListState>
    with BaseRepository {
  VlcZoneListController(this._ref) : super(const VlcZoneListState());

  final Ref _ref;

  VlcZoneListRemoteDataSource get _remote =>
      _ref.read(vlcZoneListRemoteDataSourceProvider);

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<void> load() async {
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final response = await safeApiCall(() => _remote.getVlcListOfZone());
      final list = response.items ?? const <VlcZoneListItem>[];
      state = state.copyWith(
        isBusy: false,
        items: list,
        isError: list.isEmpty,
        message: list.isEmpty ? 'No data found' : null,
        clearMessage: list.isNotEmpty,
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
