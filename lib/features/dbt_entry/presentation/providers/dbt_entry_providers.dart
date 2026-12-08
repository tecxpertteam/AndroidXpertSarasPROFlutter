import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/dbt_entry_remote_datasource.dart';
import '../../data/models/dbt_entry_models.dart';
import '../../data/repositories/dbt_entry_repository_impl.dart';
import '../../domain/repositories/dbt_entry_repository.dart';
import 'dbt_photo_providers.dart';

final dbtEntryRemoteDataSourceProvider = Provider<DbtEntryRemoteDataSource>((
  ref,
) {
  return DbtEntryRemoteDataSourceImpl(
    client: ref.watch(dioClientProvider),
    prefs: ref.watch(prefsServiceProvider),
  );
});

final dbtEntryRepositoryProvider = Provider<DbtEntryRepository>((ref) {
  return DbtEntryRepositoryImpl(ref.watch(dbtEntryRemoteDataSourceProvider));
});

class DbtEntryArgs {
  const DbtEntryArgs({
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
      other is DbtEntryArgs &&
          vlcCode == other.vlcCode &&
          vlcName == other.vlcName &&
          mccCode == other.mccCode;

  @override
  int get hashCode => Object.hash(vlcCode, vlcName, mccCode);
}

class DbtEntryState {
  const DbtEntryState({
    this.farmers = const [],
    this.selectedFarmer,
    this.fromDate,
    this.toDate,
    this.billedQty = '0',
    this.actionsLocked = false,
    this.qty = '',
    this.actualQty = '0.0',
    this.summaryFarmers = '0',
    this.summaryQty = '0',
    this.summaryAmount = '0',
    this.isLoading = false,
    this.isBusy = false,
    this.message,
    this.isError = false,
    this.needsPurchasePhoto = false,
  });

  final List<MpDataItem> farmers;
  final MpDataItem? selectedFarmer;
  final String? fromDate;
  final String? toDate;
  final String billedQty;
  final bool actionsLocked;
  final String qty;
  final String actualQty;
  final String summaryFarmers;
  final String summaryQty;
  final String summaryAmount;
  final bool isLoading;
  final bool isBusy;
  final String? message;
  final bool isError;
  final bool needsPurchasePhoto;

  DbtEntryState copyWith({
    List<MpDataItem>? farmers,
    MpDataItem? selectedFarmer,
    String? fromDate,
    String? toDate,
    String? billedQty,
    bool? actionsLocked,
    String? qty,
    String? actualQty,
    String? summaryFarmers,
    String? summaryQty,
    String? summaryAmount,
    bool? isLoading,
    bool? isBusy,
    String? message,
    bool? isError,
    bool? needsPurchasePhoto,
    bool clearFarmer = false,
    bool clearMessage = false,
  }) {
    return DbtEntryState(
      farmers: farmers ?? this.farmers,
      selectedFarmer: clearFarmer
          ? null
          : (selectedFarmer ?? this.selectedFarmer),
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      billedQty: billedQty ?? this.billedQty,
      actionsLocked: actionsLocked ?? this.actionsLocked,
      qty: qty ?? this.qty,
      actualQty: actualQty ?? this.actualQty,
      summaryFarmers: summaryFarmers ?? this.summaryFarmers,
      summaryQty: summaryQty ?? this.summaryQty,
      summaryAmount: summaryAmount ?? this.summaryAmount,
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      needsPurchasePhoto: needsPurchasePhoto ?? this.needsPurchasePhoto,
    );
  }
}

final dbtEntryControllerProvider = StateNotifierProvider.autoDispose
    .family<DbtEntryController, DbtEntryState, DbtEntryArgs>((ref, args) {
      return DbtEntryController(ref, args);
    });

class DbtEntryController extends StateNotifier<DbtEntryState> {
  DbtEntryController(this._ref, this.args) : super(const DbtEntryState()) {
    _loadFarmers();
  }

  final Ref _ref;
  final DbtEntryArgs args;

  DbtEntryRepository get _repo => _ref.read(dbtEntryRepositoryProvider);

  Future<void> _loadFarmers() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final farmers = await _repo.getActiveFarmers(
        mccCode: args.mccCode,
        vlcCode: args.vlcCode,
      );
      state = state.copyWith(isLoading: false, farmers: farmers);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> selectFromDate(DateTime date) async {
    final from = AppDateUtils.toApiDate(date);
    state = state.copyWith(
      fromDate: from,
      toDate: null,
      qty: '',
      clearMessage: true,
      isBusy: true,
    );
    try {
      final toDate = await _repo.getPaymentCycleToDate(
        mccCode: args.mccCode,
        fromDate: from,
      );
      state = state.copyWith(toDate: toDate);

      final billed = await _repo.getBilledQty(
        mccCode: args.mccCode,
        vlcCode: args.vlcCode,
        fromDate: from,
        toDate: toDate,
      );
      state = state.copyWith(
        billedQty: billed.billedQty,
        actionsLocked: billed.locked,
      );

      await _refreshSummary(from, toDate);

      if (state.selectedFarmer?.mpCodeVlcUploader != null) {
        await _loadFarmerQty(state.selectedFarmer!.mpCodeVlcUploader!);
      }
      state = state.copyWith(isBusy: false);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        toDate: null,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> selectFarmer(MpDataItem farmer) async {
    state = state.copyWith(selectedFarmer: farmer, clearMessage: true);
    if (state.fromDate == null || state.fromDate!.isEmpty) return;
    state = state.copyWith(isBusy: true);
    try {
      await _loadFarmerQty(farmer.mpCodeVlcUploader ?? '');
      state = state.copyWith(isBusy: false);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> _loadFarmerQty(String mpCode) async {
    final result = await _repo.getFarmerQty(
      mccCode: args.mccCode,
      vlcCode: args.vlcCode,
      mpUploaderCode: mpCode,
      date: state.fromDate ?? '',
    );
    state = state.copyWith(qty: result.qty, actualQty: result.actualQty);
  }

  Future<void> _refreshSummary(String from, String to) async {
    try {
      final summary = await _repo.getSummary(
        mccCode: args.mccCode,
        vlcCode: args.vlcCode,
        fromDate: from,
        toDate: to,
      );
      state = state.copyWith(
        summaryFarmers: summary.farmers,
        summaryQty: summary.qty,
        summaryAmount: summary.amount,
      );
    } catch (_) {}
  }

  void updateQty(String value) {
    state = state.copyWith(qty: value, clearMessage: true);
  }

  String? _validateQty(String qty) {
    if (state.fromDate == null || state.fromDate!.isEmpty) {
      return 'Please select from date';
    }
    if (state.selectedFarmer == null) {
      return 'Please select farmer';
    }
    if (qty.trim().isEmpty) {
      return 'Please fill quantity';
    }
    if (qty.trim() == '0') {
      return 'You cannot save zero quantity';
    }
    if (qty.startsWith('0') && !qty.startsWith('0.')) {
      return 'Invalid quantity value';
    }
    if (qty.startsWith('.') || qty.endsWith('.')) {
      return 'Invalid quantity format';
    }
    final editQty = double.tryParse(qty) ?? 0;
    final actualQty = double.tryParse(state.actualQty) ?? 0;
    if (actualQty != 0 && editQty > actualQty) {
      return 'Quantity cannot be more than actual qty';
    }
    return null;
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

  Future<void> save() async {
    final error = _validateQty(state.qty);
    if (error != null) {
      state = state.copyWith(message: error, isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final device = await _ref
          .read(deviceIdentityServiceProvider)
          .getIdentity();
      final loc = await _location();
      final saveError = await _repo.saveEntry(
        mccCode: args.mccCode,
        vlcCode: args.vlcCode,
        mpUploaderCode: state.selectedFarmer!.mpCodeVlcUploader ?? '',
        fromDate: state.fromDate!,
        toDate: state.toDate ?? '',
        qty: state.qty.trim(),
        latitude: loc.lat,
        longitude: loc.lng,
        androidSecureId: device.androidSecureId,
        deviceMfg: device.deviceMfg,
        osVersion: device.osVersion,
      );
      if (saveError != null) {
        if (saveError == DbtPhotoMessages.purchaseRegisterRequired) {
          state = state.copyWith(
            isBusy: false,
            needsPurchasePhoto: true,
            clearMessage: true,
            isError: false,
          );
          return;
        }
        state = state.copyWith(
          isBusy: false,
          message: saveError,
          isError: true,
        );
        return;
      }

      await _loadFarmers();
      if (state.fromDate != null && state.toDate != null) {
        await _refreshSummary(state.fromDate!, state.toDate!);
      }
      state = state.copyWith(
        isBusy: false,
        clearFarmer: true,
        qty: '',
        actualQty: '0.0',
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

  void clearPurchasePhotoPrompt() {
    state = state.copyWith(needsPurchasePhoto: false);
  }

  Future<String?> uploadPurchaseRegisterPhoto({
    required File file,
    required String totalFarmers,
  }) async {
    if (state.fromDate == null || state.fromDate!.isEmpty) {
      return 'Please select from date';
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final error = await _ref
          .read(dbtPhotoUploaderProvider)
          .uploadPurchaseRegister(
            file: file,
            mccCode: args.mccCode,
            vlcCode: args.vlcCode,
            fromDate: state.fromDate!,
            totalFarmers: totalFarmers,
          );
      state = state.copyWith(isBusy: false);
      return error;
    } catch (e) {
      state = state.copyWith(isBusy: false);
      return mapPhotoUploadError(e);
    }
  }

  Future<void> delete() async {
    if (state.fromDate == null || state.fromDate!.isEmpty) {
      state = state.copyWith(message: 'Please select from date', isError: true);
      return;
    }
    if (state.selectedFarmer == null) {
      state = state.copyWith(message: 'Please select farmer', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final deleteError = await _repo.deleteEntry(
        mccCode: args.mccCode,
        vlcCode: args.vlcCode,
        mpUploaderCode: state.selectedFarmer!.mpCodeVlcUploader ?? '',
        fromDate: state.fromDate!,
        toDate: state.toDate ?? '',
      );
      if (deleteError != null) {
        state = state.copyWith(
          isBusy: false,
          message: deleteError,
          isError: true,
        );
        return;
      }
      if (state.fromDate != null && state.toDate != null) {
        await _refreshSummary(state.fromDate!, state.toDate!);
      }
      state = state.copyWith(
        isBusy: false,
        qty: '',
        actualQty: '0.0',
        message: 'Data deleted successfully',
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
