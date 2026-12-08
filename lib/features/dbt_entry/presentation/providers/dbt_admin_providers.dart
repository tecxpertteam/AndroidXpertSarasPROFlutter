import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/datasources/dbt_admin_remote_datasource.dart';
import '../../data/models/dbt_admin_models.dart';
import '../../data/repositories/dbt_admin_repository_impl.dart';
import '../../domain/repositories/dbt_admin_repository.dart';

final dbtAdminRemoteDataSourceProvider = Provider<DbtAdminRemoteDataSource>((
  ref,
) {
  return DbtAdminRemoteDataSourceImpl(
    client: ref.watch(dioClientProvider),
    prefs: ref.watch(prefsServiceProvider),
  );
});

final dbtAdminRepositoryProvider = Provider<DbtAdminRepository>((ref) {
  return DbtAdminRepositoryImpl(ref.watch(dbtAdminRemoteDataSourceProvider));
});

class DbtAdminArgs {
  const DbtAdminArgs({required this.fromScreen, required this.toolbarName});

  /// "1" = DBT Entry list (GetVLCList); else register list (GetVLCListWithALL).
  final String fromScreen;
  final String toolbarName;

  bool get isEntryFlow => fromScreen == '1';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DbtAdminArgs &&
          fromScreen == other.fromScreen &&
          toolbarName == other.toolbarName;

  @override
  int get hashCode => Object.hash(fromScreen, toolbarName);
}

enum DbtAdminNavTarget { approvedBulk, dbtEntry, dbtRegister }

class DbtAdminNavEvent {
  const DbtAdminNavEvent({
    required this.target,
    required this.vlcCode,
    required this.vlcName,
    required this.mccCode,
  });

  final DbtAdminNavTarget target;
  final String vlcCode;
  final String vlcName;
  final String mccCode;
}

class DbtAdminState {
  const DbtAdminState({
    this.items = const [],
    this.filtered = const [],
    this.query = '',
    this.isLoading = false,
    this.isResolving = false,
    this.message,
    this.isError = false,
    this.navEvent,
  });

  final List<VlcDataItem> items;
  final List<VlcDataItem> filtered;
  final String query;
  final bool isLoading;
  final bool isResolving;
  final String? message;
  final bool isError;
  final DbtAdminNavEvent? navEvent;

  DbtAdminState copyWith({
    List<VlcDataItem>? items,
    List<VlcDataItem>? filtered,
    String? query,
    bool? isLoading,
    bool? isResolving,
    String? message,
    bool? isError,
    DbtAdminNavEvent? navEvent,
    bool clearMessage = false,
    bool clearNav = false,
  }) {
    return DbtAdminState(
      items: items ?? this.items,
      filtered: filtered ?? this.filtered,
      query: query ?? this.query,
      isLoading: isLoading ?? this.isLoading,
      isResolving: isResolving ?? this.isResolving,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      navEvent: clearNav ? null : (navEvent ?? this.navEvent),
    );
  }
}

final dbtAdminControllerProvider = StateNotifierProvider.autoDispose
    .family<DbtAdminController, DbtAdminState, DbtAdminArgs>((ref, args) {
      return DbtAdminController(ref, args);
    });

class DbtAdminController extends StateNotifier<DbtAdminState> {
  DbtAdminController(this._ref, this.args) : super(const DbtAdminState()) {
    load();
  }

  final Ref _ref;
  final DbtAdminArgs args;

  DbtAdminRepository get _repo => _ref.read(dbtAdminRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true, clearNav: true);
    try {
      final mcc = _ref.read(prefsServiceProvider).mccCode;
      final list = args.isEntryFlow
          ? await _repo.getVlcList(mccCode: mcc)
          : await _repo.getVlcListAll(mccCode: mcc);
      state = state.copyWith(isLoading: false, items: list, filtered: list);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  void search(String query) {
    final q = query.trim();
    if (q.isEmpty) {
      state = state.copyWith(
        query: '',
        filtered: state.items,
        clearMessage: true,
      );
      return;
    }
    final lower = q.toLowerCase();
    final upper = q.toUpperCase();
    final filtered = state.items.where((item) {
      final name = item.vlcName ?? '';
      final code = item.vlcCodeUploader ?? '';
      return name.toLowerCase().contains(lower) ||
          name.toUpperCase().contains(upper) ||
          code.toLowerCase().contains(lower);
    }).toList();
    state = state.copyWith(
      query: q,
      filtered: filtered,
      message: filtered.isEmpty ? 'No record found' : null,
      isError: filtered.isEmpty,
    );
  }

  Future<void> onVlcSelected(VlcDataItem item) async {
    final vlcCode = item.vlcCodeUploader ?? '';
    final vlcName = item.vlcName ?? '';
    final mccCode = item.mcc ?? '';

    if (!args.isEntryFlow) {
      state = state.copyWith(
        navEvent: DbtAdminNavEvent(
          target: DbtAdminNavTarget.dbtRegister,
          vlcCode: vlcCode,
          vlcName: vlcName,
          mccCode: mccCode,
        ),
      );
      return;
    }

    state = state.copyWith(
      isResolving: true,
      clearMessage: true,
      clearNav: true,
    );
    try {
      final bulk = await _repo.isApprovedBulkMode();
      state = state.copyWith(
        isResolving: false,
        navEvent: DbtAdminNavEvent(
          target: bulk
              ? DbtAdminNavTarget.approvedBulk
              : DbtAdminNavTarget.dbtEntry,
          vlcCode: vlcCode,
          vlcName: vlcName,
          mccCode: mccCode,
        ),
      );
    } catch (e) {
      // Native falls back to DBT Entry on missing parameter.
      state = state.copyWith(
        isResolving: false,
        navEvent: DbtAdminNavEvent(
          target: DbtAdminNavTarget.dbtEntry,
          vlcCode: vlcCode,
          vlcName: vlcName,
          mccCode: mccCode,
        ),
      );
    }
  }

  void clearNav() {
    state = state.copyWith(clearNav: true);
  }
}
