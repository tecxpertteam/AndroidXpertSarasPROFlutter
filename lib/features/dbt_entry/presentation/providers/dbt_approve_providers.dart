import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/dbt_approve_remote_datasource.dart';
import '../../data/repositories/dbt_approve_repository_impl.dart';
import '../../domain/repositories/dbt_approve_repository.dart';

final dbtApproveRemoteDataSourceProvider = Provider<DbtApproveRemoteDataSource>(
  (ref) {
    return DbtApproveRemoteDataSourceImpl(
      client: ref.watch(dioClientProvider),
      prefs: ref.watch(prefsServiceProvider),
    );
  },
);

final dbtApproveRepositoryProvider = Provider<DbtApproveRepository>((ref) {
  return DbtApproveRepositoryImpl(
    ref.watch(dbtApproveRemoteDataSourceProvider),
  );
});

class DbtApproveArgs {
  const DbtApproveArgs({
    required this.vlcCode,
    required this.vlcName,
    required this.mccCode,
  });

  final String vlcCode;
  final String vlcName;
  final String mccCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DbtApproveArgs &&
          vlcCode == other.vlcCode &&
          vlcName == other.vlcName &&
          mccCode == other.mccCode;

  @override
  int get hashCode => Object.hash(vlcCode, vlcName, mccCode);
}

class DbtApproveState {
  const DbtApproveState({
    this.fromDate,
    this.toDate,
    this.qty = '0.0',
    this.mpQty = '0.0',
    this.upQty = '0.0',
    this.downQty = '0.0',
    this.pkId = '',
    this.actionsLocked = false,
    this.message1 = '',
    this.message2 = '',
    this.isBusy = false,
    this.message,
    this.isError = false,
  });

  final String? fromDate;
  final String? toDate;
  final String qty;
  final String mpQty;
  final String upQty;
  final String downQty;
  final String pkId;
  final bool actionsLocked;
  final String message1;
  final String message2;
  final bool isBusy;
  final String? message;
  final bool isError;

  double get downQtyValue => double.tryParse(downQty) ?? 0;

  DbtApproveState copyWith({
    String? fromDate,
    String? toDate,
    String? qty,
    String? mpQty,
    String? upQty,
    String? downQty,
    String? pkId,
    bool? actionsLocked,
    String? message1,
    String? message2,
    bool? isBusy,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearToDate = false,
  }) {
    return DbtApproveState(
      fromDate: fromDate ?? this.fromDate,
      toDate: clearToDate ? null : (toDate ?? this.toDate),
      qty: qty ?? this.qty,
      mpQty: mpQty ?? this.mpQty,
      upQty: upQty ?? this.upQty,
      downQty: downQty ?? this.downQty,
      pkId: pkId ?? this.pkId,
      actionsLocked: actionsLocked ?? this.actionsLocked,
      message1: message1 ?? this.message1,
      message2: message2 ?? this.message2,
      isBusy: isBusy ?? this.isBusy,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final dbtApproveControllerProvider = StateNotifierProvider.autoDispose
    .family<DbtApproveController, DbtApproveState, DbtApproveArgs>((ref, args) {
      return DbtApproveController(ref, args);
    });

class DbtApproveController extends StateNotifier<DbtApproveState> {
  DbtApproveController(this._ref, this.args) : super(const DbtApproveState()) {
    Future.microtask(_bootstrap);
  }

  final Ref _ref;
  final DbtApproveArgs args;

  DbtApproveRepository get _repo => _ref.read(dbtApproveRepositoryProvider);

  Future<void> _bootstrap() async {
    await selectFromDateApi(AppDateUtils.firstDateOfCurrentMonth());
  }

  Future<void> selectFromDate(DateTime date) async {
    await selectFromDateApi(AppDateUtils.toApiDate(date));
  }

  Future<void> selectFromDateApi(String from) async {
    state = state.copyWith(
      fromDate: from,
      clearToDate: true,
      qty: '0.0',
      mpQty: '0.0',
      upQty: '0.0',
      downQty: '0.0',
      pkId: '',
      clearMessage: true,
      isBusy: true,
    );

    late final String toDate;
    try {
      toDate = await _repo.getPaymentCycleToDate(
        mccCode: args.mccCode,
        fromDate: from,
      );
      state = state.copyWith(toDate: toDate);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        clearToDate: true,
        message: failure.message,
        isError: true,
      );
      return;
    }

    try {
      final reco = await _repo.getRecoStatus(
        vlcCode: args.vlcCode,
        fromDate: from,
        toDate: toDate,
      );
      state = state.copyWith(
        qty: reco.qty,
        mpQty: reco.mpQty,
        upQty: reco.upQty,
        downQty: reco.downQty,
        pkId: reco.pkId,
        actionsLocked: reco.locked,
        message: reco.errorMessage,
        isError: reco.errorMessage != null,
        clearMessage: reco.errorMessage == null,
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        qty: '0.0',
        mpQty: '0.0',
        upQty: '0.0',
        downQty: '0.0',
        pkId: '',
        message: failure.message,
        isError: true,
      );
    }

    try {
      final messages = await _repo.getCustomMessages();
      state = state.copyWith(
        message1: messages.message1,
        message2: messages.message2,
      );
    } catch (_) {}

    state = state.copyWith(isBusy: false);
  }

  Future<({String lat, String lng})> _location() async {
    try {
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return (lat: '', lng: '');
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
        ),
      );
      return (lat: pos.latitude.toString(), lng: pos.longitude.toString());
    } catch (_) {
      return (lat: '', lng: '');
    }
  }

  String? validateBeforeApprove() {
    if (state.downQtyValue > 0) {
      return 'Cannot save data if Excess Qty is greater than 0';
    }
    return null;
  }

  Future<void> approve() async {
    final validation = validateBeforeApprove();
    if (validation != null) {
      state = state.copyWith(message: validation, isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final loc = await _location();
      final error = await _repo.approve(
        vlcCode: args.vlcCode,
        pkId: state.pkId,
        latitude: loc.lat,
        longitude: loc.lng,
        address: '',
      );
      if (error != null) {
        state = state.copyWith(isBusy: false, message: error, isError: true);
        return;
      }
      state = state.copyWith(
        isBusy: false,
        qty: '0.0',
        mpQty: '0.0',
        upQty: '0.0',
        downQty: '0.0',
        actionsLocked: true,
        message: 'Data added successfully',
        isError: false,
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
