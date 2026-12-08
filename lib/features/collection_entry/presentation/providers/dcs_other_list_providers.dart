import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/models/collection_entry_models.dart';
import 'collection_entry_providers.dart';

class DcsOtherListState {
  const DcsOtherListState({
    this.isBusy = true,
    this.items = const [],
    this.query = '',
    this.message,
    this.isError = false,
  });

  final bool isBusy;
  final List<VlcListOtherItem> items;
  final String query;
  final String? message;
  final bool isError;

  List<VlcListOtherItem> get filtered {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return items;
    return items.where((i) {
      final name = (i.vlcName ?? '').toLowerCase();
      final code = (i.vlcCodeUploader ?? '').toLowerCase();
      return name.contains(q) || code.contains(q);
    }).toList();
  }

  DcsOtherListState copyWith({
    bool? isBusy,
    List<VlcListOtherItem>? items,
    String? query,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return DcsOtherListState(
      isBusy: isBusy ?? this.isBusy,
      items: items ?? this.items,
      query: query ?? this.query,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final dcsOtherListControllerProvider =
    StateNotifierProvider.autoDispose<
      DcsOtherListController,
      DcsOtherListState
    >((ref) {
      return DcsOtherListController(ref);
    });

class DcsOtherListController extends StateNotifier<DcsOtherListState> {
  DcsOtherListController(this._ref) : super(const DcsOtherListState()) {
    load();
  }

  final Ref _ref;

  Future<void> load() async {
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final mcc = _ref.read(prefsServiceProvider).mccCode;
      final items = await _ref
          .read(collectionEntryRepositoryProvider)
          .getVlcListOfOthersBmc(mccCode: mcc);
      state = state.copyWith(isBusy: false, items: items);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        items: const [],
        message: failure.message,
        isError: true,
      );
    }
  }

  void setSearchQuery(String value) {
    state = state.copyWith(query: value, clearMessage: true);
  }
}
