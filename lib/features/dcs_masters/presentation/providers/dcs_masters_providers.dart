import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../dbt_entry/data/models/dbt_admin_models.dart';
import '../../data/datasources/dcs_masters_remote_datasource.dart';
import '../../data/models/dcs_masters_models.dart';
import '../../data/repositories/dcs_masters_repository_impl.dart';
import '../../domain/repositories/dcs_masters_repository.dart';

final dcsMastersRemoteDataSourceProvider = Provider<DcsMastersRemoteDataSource>(
  (ref) {
    return DcsMastersRemoteDataSourceImpl(
      client: ref.watch(dioClientProvider),
      prefs: ref.watch(prefsServiceProvider),
    );
  },
);

final dcsMastersRepositoryProvider = Provider<DcsMastersRepository>((ref) {
  return DcsMastersRepositoryImpl(
    ref.watch(dcsMastersRemoteDataSourceProvider),
  );
});

class DcsListState {
  const DcsListState({
    this.all = const [],
    this.visible = const [],
    this.query = '',
    this.isLoading = false,
    this.message,
    this.isError = false,
  });

  final List<VlcDataItem> all;
  final List<VlcDataItem> visible;
  final String query;
  final bool isLoading;
  final String? message;
  final bool isError;

  DcsListState copyWith({
    List<VlcDataItem>? all,
    List<VlcDataItem>? visible,
    String? query,
    bool? isLoading,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return DcsListState(
      all: all ?? this.all,
      visible: visible ?? this.visible,
      query: query ?? this.query,
      isLoading: isLoading ?? this.isLoading,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final dcsListControllerProvider =
    StateNotifierProvider.autoDispose<DcsListController, DcsListState>((ref) {
      return DcsListController(ref);
    });

class DcsListController extends StateNotifier<DcsListState> {
  DcsListController(this._ref) : super(const DcsListState());

  final Ref _ref;

  DcsMastersRepository get _repo => _ref.read(dcsMastersRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final mcc = _ref.read(prefsServiceProvider).mccCode;
      final list = await _repo.getVlcList(mccCode: mcc);
      state = state.copyWith(
        all: list,
        visible: _filter(list, state.query),
        isLoading: false,
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        all: const [],
        visible: const [],
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  void search(String query) {
    state = state.copyWith(query: query, visible: _filter(state.all, query));
  }

  List<VlcDataItem> _filter(List<VlcDataItem> source, String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return source;
    return source.where((item) {
      final code = (item.vlcCodeUploader ?? item.vlcCode ?? '').toLowerCase();
      final name = (item.vlcName ?? '').toLowerCase();
      return code.contains(q) || name.contains(q);
    }).toList();
  }
}

class DcsEditArgs {
  const DcsEditArgs({required this.vlcCode, required this.vlcName});

  final String vlcCode;
  final String vlcName;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DcsEditArgs &&
          vlcCode == other.vlcCode &&
          vlcName == other.vlcName;

  @override
  int get hashCode => Object.hash(vlcCode, vlcName);
}

class DcsEditState {
  const DcsEditState({
    this.isLoading = true,
    this.isBusy = false,
    this.uploaderCode = '',
    this.vendorName = '',
    this.mobile = '',
    this.noOfFarmer = '',
    this.mccOptions = const [],
    this.mccCode = '',
    this.mccName = '',
    this.active = true,
    this.autoFarmerCollection = false,
    this.message,
    this.isError = false,
    this.saved = false,
  });

  final bool isLoading;
  final bool isBusy;
  final String uploaderCode;
  final String vendorName;
  final String mobile;
  final String noOfFarmer;
  final List<MccListItem> mccOptions;
  final String mccCode;
  final String mccName;
  final bool active;
  final bool autoFarmerCollection;
  final String? message;
  final bool isError;
  final bool saved;

  DcsEditState copyWith({
    bool? isLoading,
    bool? isBusy,
    String? uploaderCode,
    String? vendorName,
    String? mobile,
    String? noOfFarmer,
    List<MccListItem>? mccOptions,
    String? mccCode,
    String? mccName,
    bool? active,
    bool? autoFarmerCollection,
    String? message,
    bool? isError,
    bool? saved,
    bool clearMessage = false,
  }) {
    return DcsEditState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      uploaderCode: uploaderCode ?? this.uploaderCode,
      vendorName: vendorName ?? this.vendorName,
      mobile: mobile ?? this.mobile,
      noOfFarmer: noOfFarmer ?? this.noOfFarmer,
      mccOptions: mccOptions ?? this.mccOptions,
      mccCode: mccCode ?? this.mccCode,
      mccName: mccName ?? this.mccName,
      active: active ?? this.active,
      autoFarmerCollection: autoFarmerCollection ?? this.autoFarmerCollection,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      saved: saved ?? this.saved,
    );
  }
}

final dcsEditControllerProvider = StateNotifierProvider.autoDispose
    .family<DcsEditController, DcsEditState, DcsEditArgs>((ref, args) {
      return DcsEditController(ref, args);
    });

class DcsEditController extends StateNotifier<DcsEditState> {
  DcsEditController(this._ref, this.args) : super(const DcsEditState()) {
    load();
  }

  final Ref _ref;
  final DcsEditArgs args;

  DcsMastersRepository get _repo => _ref.read(dcsMastersRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final detail = await _repo.getMasterData(vlcUploaderCode: args.vlcCode);
      List<MccListItem> mccs = const [];
      try {
        mccs = await _repo.getMccList();
      } catch (_) {
        mccs = const [];
      }
      state = state.copyWith(
        isLoading: false,
        uploaderCode: detail.vlcCodeUploader ?? args.vlcCode,
        vendorName: detail.vendorName ?? detail.vlcName ?? args.vlcName,
        mobile: detail.phone1 ?? '',
        noOfFarmer: detail.noOfFarmer ?? '',
        mccOptions: mccs,
        mccCode: detail.mcc ?? '',
        mccName: detail.mccName ?? '',
        active: detail.active == '1',
        autoFarmerCollection: detail.manualFarmerCollection == '1',
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  void updateField({
    String? vendorName,
    String? mobile,
    String? mccCode,
    String? mccName,
    bool? active,
    bool? autoFarmerCollection,
  }) {
    state = state.copyWith(
      vendorName: vendorName,
      mobile: mobile,
      mccCode: mccCode,
      mccName: mccName,
      active: active,
      autoFarmerCollection: autoFarmerCollection,
      clearMessage: true,
    );
  }

  void selectMcc(String? code) {
    if (code == null) return;
    final match = state.mccOptions.where((e) => e.mccCode == code).firstOrNull;
    state = state.copyWith(
      mccCode: code,
      mccName: match?.mccName ?? '',
      clearMessage: true,
    );
  }

  String? _validate() {
    if (state.vendorName.trim().isEmpty) return 'Please enter vendor name';
    if (state.mobile.trim().isEmpty) return 'Please enter phone number';
    if (state.mobile.trim().length < 10) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  Future<void> save() async {
    final error = _validate();
    if (error != null) {
      state = state.copyWith(message: error, isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    final saveError = await _repo.saveMasterData(
      vlcCodeUploader: state.uploaderCode.trim(),
      vlcName: state.vendorName.trim(),
      mcc: state.mccCode,
      mccName: state.mccName,
      phone1: state.mobile.trim(),
      active: state.active ? '1' : '0',
      manualFarmerCollection: state.autoFarmerCollection ? '1' : '0',
    );
    if (saveError != null) {
      state = state.copyWith(isBusy: false, message: saveError, isError: true);
      return;
    }
    state = state.copyWith(
      isBusy: false,
      saved: true,
      message: 'Success',
      isError: false,
    );
  }
}
