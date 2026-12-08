import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/bmc_truck_sheet_remote_datasource.dart';
import '../../data/models/bmc_truck_sheet_models.dart';
import '../../data/repositories/bmc_truck_sheet_repository_impl.dart';
import '../../domain/repositories/bmc_truck_sheet_repository.dart';

final bmcTruckSheetRemoteDataSourceProvider =
    Provider<BmcTruckSheetRemoteDataSource>((ref) {
      return BmcTruckSheetRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final bmcTruckSheetRepositoryProvider = Provider<BmcTruckSheetRepository>((
  ref,
) {
  return BmcTruckSheetRepositoryImpl(
    ref.watch(bmcTruckSheetRemoteDataSourceProvider),
  );
});

class BmcTruckSheetState {
  const BmcTruckSheetState({
    this.isBusy = false,
    this.date,
    this.data,
    this.hasLoaded = false,
    this.message,
    this.isError = false,
  });

  final bool isBusy;
  final String? date;
  final BmcTruckSheetData? data;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  BmcTruckSheetState copyWith({
    bool? isBusy,
    String? date,
    BmcTruckSheetData? data,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearData = false,
  }) {
    return BmcTruckSheetState(
      isBusy: isBusy ?? this.isBusy,
      date: date ?? this.date,
      data: clearData ? null : (data ?? this.data),
      hasLoaded: hasLoaded ?? this.hasLoaded,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final bmcTruckSheetControllerProvider =
    StateNotifierProvider.autoDispose<
      BmcTruckSheetController,
      BmcTruckSheetState
    >((ref) {
      return BmcTruckSheetController(ref);
    });

class BmcTruckSheetController extends StateNotifier<BmcTruckSheetState> {
  BmcTruckSheetController(this._ref)
    : super(BmcTruckSheetState(date: AppDateUtils.toApiDate(DateTime.now())));

  final Ref _ref;

  BmcTruckSheetRepository get _repo =>
      _ref.read(bmcTruckSheetRepositoryProvider);

  Future<void> setDate(DateTime date) async {
    state = state.copyWith(
      date: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await load();
  }

  Future<void> load() async {
    final date = state.date ?? '';
    if (date.isEmpty) {
      state = state.copyWith(message: 'Please select date', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final data = await _repo.getTruckSheet(
        mccCode: prefs.mccCode,
        date: date,
      );
      state = state.copyWith(isBusy: false, data: data, hasLoaded: true);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        hasLoaded: true,
        clearData: true,
        message: failure.message,
        isError: true,
      );
    }
  }
}
