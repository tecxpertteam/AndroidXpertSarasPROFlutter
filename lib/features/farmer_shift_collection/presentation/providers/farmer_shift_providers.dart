import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../../data/datasources/farmer_shift_remote_datasource.dart';
import '../../data/models/farmer_shift_models.dart';
import '../../data/repositories/farmer_shift_repository_impl.dart';
import '../../domain/repositories/farmer_shift_repository.dart';

final farmerShiftRemoteDataSourceProvider =
    Provider<FarmerShiftRemoteDataSource>((ref) {
      return FarmerShiftRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final farmerShiftRepositoryProvider = Provider<FarmerShiftRepository>((ref) {
  return FarmerShiftRepositoryImpl(
    ref.watch(farmerShiftRemoteDataSourceProvider),
  );
});

class FarmerShiftState {
  const FarmerShiftState({
    this.isLoading = true,
    this.isBusy = false,
    this.farmers = const [],
    this.selectedMpCode = '',
    this.selectedDate,
    this.shift = 'M',
    this.milkType = 'M',
    this.uom = 'LTR',
    this.uomOptions = const ['LTR', 'KG'],
    this.qty = '',
    this.fat = '',
    this.snf = '',
    this.summary = const [],
    this.totals,
    this.showRateAmount = false,
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final bool isBusy;
  final List<MpDataItem> farmers;
  final String selectedMpCode;
  final String? selectedDate;
  final String shift;
  final String milkType;
  final String uom;
  final List<String> uomOptions;
  final String qty;
  final String fat;
  final String snf;
  final List<ShiftSummaryRow> summary;
  final ShiftTotalItem? totals;
  final bool showRateAmount;
  final String? message;
  final bool isError;

  FarmerShiftState copyWith({
    bool? isLoading,
    bool? isBusy,
    List<MpDataItem>? farmers,
    String? selectedMpCode,
    String? selectedDate,
    String? shift,
    String? milkType,
    String? uom,
    List<String>? uomOptions,
    String? qty,
    String? fat,
    String? snf,
    List<ShiftSummaryRow>? summary,
    ShiftTotalItem? totals,
    bool? showRateAmount,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearTotals = false,
    bool clearEntry = false,
  }) {
    return FarmerShiftState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      farmers: farmers ?? this.farmers,
      selectedMpCode: selectedMpCode ?? this.selectedMpCode,
      selectedDate: selectedDate ?? this.selectedDate,
      shift: shift ?? this.shift,
      milkType: milkType ?? this.milkType,
      uom: uom ?? this.uom,
      uomOptions: uomOptions ?? this.uomOptions,
      qty: clearEntry ? '' : (qty ?? this.qty),
      fat: clearEntry ? '' : (fat ?? this.fat),
      snf: clearEntry ? '' : (snf ?? this.snf),
      summary: summary ?? this.summary,
      totals: clearTotals ? null : (totals ?? this.totals),
      showRateAmount: showRateAmount ?? this.showRateAmount,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final farmerShiftControllerProvider =
    StateNotifierProvider.autoDispose<FarmerShiftController, FarmerShiftState>((
      ref,
    ) {
      return FarmerShiftController(ref);
    });

class FarmerShiftController extends StateNotifier<FarmerShiftState> {
  FarmerShiftController(this._ref) : super(const FarmerShiftState()) {
    bootstrap();
  }

  final Ref _ref;

  FarmerShiftRepository get _repo => _ref.read(farmerShiftRepositoryProvider);

  Future<void> bootstrap() async {
    state = state.copyWith(
      isLoading: true,
      selectedDate: AppDateUtils.toApiDate(DateTime.now()),
      clearMessage: true,
    );
    try {
      final prefs = _ref.read(prefsServiceProvider);
      var showRate = false;
      var uoms = const ['LTR', 'KG'];
      try {
        showRate = await _repo.showRateAmount();
      } catch (_) {}
      try {
        uoms = await _repo.getUomOptions();
      } catch (_) {}

      final farmers = await _repo.getActiveFarmers(
        mccCode: prefs.mccCode,
        vlcCode: prefs.vlcCodeUploader,
      );
      final first = farmers.first.mpCode ?? '';
      state = state.copyWith(
        isLoading: false,
        farmers: farmers,
        selectedMpCode: first,
        showRateAmount: showRate,
        uomOptions: uoms,
        uom: uoms.contains('LTR') ? 'LTR' : uoms.first,
      );
      await _refreshFatAndSummary();
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> setDate(DateTime date) async {
    state = state.copyWith(
      selectedDate: AppDateUtils.toApiDate(date),
      clearEntry: true,
      clearMessage: true,
    );
    await _refreshFatAndSummary();
  }

  Future<void> selectFarmer(String? mpCode) async {
    if (mpCode == null || mpCode.isEmpty) return;
    state = state.copyWith(
      selectedMpCode: mpCode,
      clearEntry: true,
      clearMessage: true,
    );
    await _refreshFatAndSummary();
  }

  Future<void> setShift(String shift) async {
    state = state.copyWith(shift: shift, clearEntry: true, clearMessage: true);
    await _refreshFatAndSummary();
  }

  Future<void> setMilkType(String milkType) async {
    state = state.copyWith(
      milkType: milkType,
      clearEntry: true,
      clearMessage: true,
    );
    await _refreshFatAndSummary();
  }

  void setUom(String uom) {
    state = state.copyWith(uom: uom, clearMessage: true);
  }

  void updateEntry({String? qty, String? fat, String? snf}) {
    state = state.copyWith(qty: qty, fat: fat, snf: snf, clearMessage: true);
  }

  Future<void> _refreshFatAndSummary() async {
    final date = state.selectedDate ?? '';
    final mp = state.selectedMpCode;
    if (date.isEmpty || mp.isEmpty) return;

    final prefs = _ref.read(prefsServiceProvider);
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final fat = await _repo.getQtyFatSnf(
        mccCode: prefs.mccCode,
        vlcCode: prefs.vlcCodeUploader,
        mpUploaderCode: mp,
        date: date,
        shift: state.shift,
        milkType: state.milkType,
      );
      if (fat != null &&
          (fat.qty?.isNotEmpty == true ||
              fat.fat?.isNotEmpty == true ||
              fat.snf?.isNotEmpty == true)) {
        final apiUom = (fat.uom ?? '').toUpperCase();
        state = state.copyWith(
          qty: fat.qty ?? '',
          fat: fat.fat ?? '',
          snf: fat.snf ?? '',
          uom: state.uomOptions.contains(apiUom) ? apiUom : state.uom,
        );
      }

      final summary = await _repo.getShiftSummary(
        mccCode: prefs.mccCode,
        vlcCode: prefs.vlcCodeUploader,
        date: date,
        shift: state.shift,
      );
      ShiftTotalItem? totals;
      try {
        totals = await _repo.getShiftSummaryTotal(
          mccCode: prefs.mccCode,
          vlcCode: prefs.vlcCodeUploader,
          date: date,
          shift: state.shift,
        );
      } catch (_) {}

      state = state.copyWith(
        isBusy: false,
        summary: summary,
        totals: totals,
        clearTotals: totals == null,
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

  String? _validateSave() {
    if (state.selectedMpCode.isEmpty) return 'Please select farmer';
    if ((state.selectedDate ?? '').isEmpty) return 'Please select date';
    if (state.qty.trim().isEmpty) return 'Please enter qty';
    if (state.fat.trim().isEmpty) return 'Please enter FAT';
    if (state.snf.trim().isEmpty) return 'Please enter SNF';
    final fat = double.tryParse(state.fat);
    final snf = double.tryParse(state.snf);
    if (fat != null && fat > 15) {
      return 'FAT value should be less than or equal to 15';
    }
    if (snf != null && snf > 15) {
      return 'SNF value should be less than or equal to 15';
    }
    return null;
  }

  Future<void> save() async {
    final error = _validateSave();
    if (error != null) {
      state = state.copyWith(message: error, isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    final prefs = _ref.read(prefsServiceProvider);
    final device = await _ref.read(deviceIdentityServiceProvider).getIdentity();
    final loc = await _location();
    final qty = double.tryParse(state.qty.trim()) ?? 0;
    final fat = double.tryParse(state.fat.trim()) ?? 0;
    final snf = double.tryParse(state.snf.trim()) ?? 0;

    final saveError = await _repo.saveEntry(
      mccCode: prefs.mccCode,
      vlcCode: prefs.vlcCodeUploader,
      currentUserCode: prefs.currentUserCode,
      record: {
        'Document_Date': state.selectedDate,
        'Shift': state.shift,
        'Farmer_Code': '',
        'UOM': state.uom,
        'Milk_Type': state.milkType,
        'Milk_Qty': qty,
        'Fat_Per': fat,
        'SNF_Per': snf,
        'Latitude': loc.lat,
        'Longitude': loc.lng,
        'MP_Code': state.selectedMpCode,
        'ANDROID_SECURE_ID': device.androidSecureId,
        'ANDROID_DEVICE_MODEL_MANUFACTURER': device.deviceMfg,
        'ANDROID_DEVICE_OS_VERSION': device.osVersion,
        'RowNumber': 0,
        'IsValid': true,
        'ErrorMessage': '',
      },
    );
    if (saveError != null) {
      state = state.copyWith(isBusy: false, message: saveError, isError: true);
      return;
    }
    state = state.copyWith(
      isBusy: false,
      message: 'Data added successfully',
      isError: false,
      clearEntry: true,
    );
    await _refreshFatAndSummary();
  }

  Future<void> delete() async {
    if (state.selectedMpCode.isEmpty) {
      state = state.copyWith(message: 'Please select farmer', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    final prefs = _ref.read(prefsServiceProvider);
    final deleteError = await _repo.deleteData(
      mccCode: prefs.mccCode,
      vlcCode: prefs.vlcCodeUploader,
      mpUploaderCode: state.selectedMpCode,
      date: state.selectedDate ?? '',
      shift: state.shift,
      milkType: state.milkType,
    );
    if (deleteError != null) {
      state = state.copyWith(
        isBusy: false,
        message: deleteError,
        isError: true,
      );
      return;
    }
    state = state.copyWith(
      isBusy: false,
      message: 'Data deleted successfully',
      isError: false,
      clearEntry: true,
    );
    await _refreshFatAndSummary();
  }
}
