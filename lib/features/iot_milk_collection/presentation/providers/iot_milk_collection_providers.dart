import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../../../farmer_shift_collection/data/models/farmer_shift_models.dart';
import '../../../farmer_shift_collection/presentation/providers/farmer_shift_providers.dart';
import '../../domain/iot_shift_windows.dart';
import '../../services/ble_mux_service.dart';
import '../../services/bluetooth_slip_printer_service.dart';
import '../../services/classic_mux_service.dart';
import '../../services/mux_line_parser.dart';

class IotMilkCollectionState {
  const IotMilkCollectionState({
    this.isLoading = true,
    this.isBusy = false,
    this.farmers = const [],
    this.selectedMpCode = '',
    this.selectedDate,
    this.shift = 'M',
    this.uom = 'LTR',
    this.uomOptions = const ['LTR', 'KG'],
    this.qty = '',
    this.fat = '',
    this.snf = '',
    this.weightNegative = false,
    this.summary = const [],
    this.totals,
    this.showRateAmount = false,
    this.muxStatus = '',
    this.muxConnected = false,
    this.message,
    this.isError = false,
    this.lastSaveRate,
    this.lastSaveAmount,
    this.printQty = '',
    this.printFat = '',
    this.printSnf = '',
    this.printMpCode = '',
    this.printMpName = '',
    this.useClassicMux = false,
  });

  final bool isLoading;
  final bool isBusy;
  final List<MpDataItem> farmers;
  final String selectedMpCode;
  final String? selectedDate;
  final String shift;
  final String uom;
  final List<String> uomOptions;
  final String qty;
  final String fat;
  final String snf;
  final bool weightNegative;
  final List<ShiftSummaryRow> summary;
  final ShiftTotalItem? totals;
  final bool showRateAmount;
  final String muxStatus;
  final bool muxConnected;
  final String? message;
  final bool isError;
  final String? lastSaveRate;
  final String? lastSaveAmount;
  final String printQty;
  final String printFat;
  final String printSnf;
  final String printMpCode;
  final String printMpName;
  final bool useClassicMux;

  String get selectedFarmerName {
    for (final f in farmers) {
      if ((f.mpCode ?? '') == selectedMpCode) {
        return f.mpName ?? selectedMpCode;
      }
    }
    return selectedMpCode;
  }

  IotMilkCollectionState copyWith({
    bool? isLoading,
    bool? isBusy,
    List<MpDataItem>? farmers,
    String? selectedMpCode,
    String? selectedDate,
    String? shift,
    String? uom,
    List<String>? uomOptions,
    String? qty,
    String? fat,
    String? snf,
    bool? weightNegative,
    List<ShiftSummaryRow>? summary,
    ShiftTotalItem? totals,
    bool? showRateAmount,
    String? muxStatus,
    bool? muxConnected,
    String? message,
    bool? isError,
    String? lastSaveRate,
    String? lastSaveAmount,
    String? printQty,
    String? printFat,
    String? printSnf,
    String? printMpCode,
    String? printMpName,
    bool? useClassicMux,
    bool clearMessage = false,
    bool clearTotals = false,
    bool clearEntry = false,
    bool clearSaveResult = false,
  }) {
    return IotMilkCollectionState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      farmers: farmers ?? this.farmers,
      selectedMpCode: selectedMpCode ?? this.selectedMpCode,
      selectedDate: selectedDate ?? this.selectedDate,
      shift: shift ?? this.shift,
      uom: uom ?? this.uom,
      uomOptions: uomOptions ?? this.uomOptions,
      qty: clearEntry ? '' : (qty ?? this.qty),
      fat: clearEntry ? '' : (fat ?? this.fat),
      snf: clearEntry ? '' : (snf ?? this.snf),
      weightNegative: clearEntry
          ? false
          : (weightNegative ?? this.weightNegative),
      summary: summary ?? this.summary,
      totals: clearTotals ? null : (totals ?? this.totals),
      showRateAmount: showRateAmount ?? this.showRateAmount,
      muxStatus: muxStatus ?? this.muxStatus,
      muxConnected: muxConnected ?? this.muxConnected,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      lastSaveRate: clearSaveResult
          ? null
          : (lastSaveRate ?? this.lastSaveRate),
      lastSaveAmount: clearSaveResult
          ? null
          : (lastSaveAmount ?? this.lastSaveAmount),
      printQty: clearSaveResult ? '' : (printQty ?? this.printQty),
      printFat: clearSaveResult ? '' : (printFat ?? this.printFat),
      printSnf: clearSaveResult ? '' : (printSnf ?? this.printSnf),
      printMpCode: clearSaveResult ? '' : (printMpCode ?? this.printMpCode),
      printMpName: clearSaveResult ? '' : (printMpName ?? this.printMpName),
      useClassicMux: useClassicMux ?? this.useClassicMux,
    );
  }
}

final iotMilkCollectionControllerProvider =
    StateNotifierProvider.autoDispose<
      IotMilkCollectionController,
      IotMilkCollectionState
    >((ref) {
      final controller = IotMilkCollectionController(ref);
      ref.onDispose(controller.cleanup);
      return controller;
    });

class IotMilkCollectionController
    extends StateNotifier<IotMilkCollectionState> {
  IotMilkCollectionController(this._ref)
    : super(const IotMilkCollectionState()) {
    bootstrap();
  }

  final Ref _ref;
  final BleMuxService _bleMux = BleMuxService();
  final ClassicMuxService _classicMux = ClassicMuxService();
  final BluetoothSlipPrinterService _printer = BluetoothSlipPrinterService();
  StreamSubscription<MuxReadings>? _readingsSub;
  StreamSubscription<String>? _statusSub;
  bool _classicMode = false;
  IotShiftWindows _shiftWindows = const IotShiftWindows();

  Future<void> bootstrap() async {
    state = state.copyWith(
      isLoading: true,
      selectedDate: AppDateUtils.toApiDate(DateTime.now()),
      clearMessage: true,
    );
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final repo = _ref.read(farmerShiftRepositoryProvider);
      var showRate = false;
      var uoms = const ['LTR', 'KG'];
      try {
        showRate = await repo.showRateAmount();
      } catch (_) {}
      try {
        uoms = await repo.getUomOptions();
      } catch (_) {}

      final farmers = await repo.getActiveFarmers(
        mccCode: prefs.mccCode,
        vlcCode: prefs.vlcCodeUploader,
      );

      var shift = 'M';
      try {
        final raw = await _ref
            .read(farmerShiftRemoteDataSourceProvider)
            .getFixedParameterDcsMilkCollection();
        final list = raw['GetFixedParameterDCSMilkCollection'];
        if (list is List) {
          _shiftWindows = IotShiftWindows.fromParameterList(
            list
                .whereType<Map>()
                .map((e) => Map<String, dynamic>.from(e))
                .toList(),
          );
          final current = _shiftWindows.determineCurrentShift();
          if (current.isNotEmpty) shift = current;
        }
      } catch (_) {}

      state = state.copyWith(
        isLoading: false,
        farmers: farmers,
        selectedMpCode: farmers.isEmpty ? '' : (farmers.first.mpCode ?? ''),
        showRateAmount: showRate,
        uomOptions: uoms,
        uom: uoms.contains('LTR') ? 'LTR' : uoms.first,
        shift: shift,
      );
      await _refreshSummary();
      await connectMux();
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> connectMux() async {
    final prefs = _ref.read(prefsServiceProvider);
    final mac = prefs.getString(StorageKeys.prefWeightDevice);
    if (mac.isEmpty) {
      state = state.copyWith(
        muxConnected: false,
        muxStatus: 'No weight device paired',
        message: 'Please pair IOT Mux first',
        isError: true,
      );
      return;
    }

    await _readingsSub?.cancel();
    await _statusSub?.cancel();
    await _bleMux.disconnect();
    await _classicMux.disconnect();

    _classicMode =
        prefs.getString(StorageKeys.prefBluetoothDeviceType) == 'classic';
    final weightBrand = prefs.getString(StorageKeys.prefWeightBrand).isEmpty
        ? 'EVEREST DIGI SCALE'
        : prefs.getString(StorageKeys.prefWeightBrand);
    final analyzerBrand =
        prefs.getString(StorageKeys.prefMilkAnalyzerBrand).isEmpty
        ? 'LACTOSCAN'
        : prefs.getString(StorageKeys.prefMilkAnalyzerBrand);

    void onReading(MuxReadings r) {
      state = state.copyWith(
        qty: r.weight,
        fat: r.fat.isEmpty ? state.fat : r.fat,
        snf: r.snf.isEmpty ? state.snf : r.snf,
        weightNegative: r.weightNegative,
      );
    }

    state = state.copyWith(
      isBusy: true,
      clearMessage: true,
      useClassicMux: _classicMode,
    );
    try {
      if (_classicMode) {
        _statusSub = _classicMux.status.listen((s) {
          state = state.copyWith(
            muxStatus: s,
            muxConnected: _classicMux.isConnected,
          );
        });
        _readingsSub = _classicMux.readings.listen(onReading);
        final applyConfig = prefs.getBool(StorageKeys.prefTerminalSettingsNew);
        await _classicMux.connect(
          mac: mac,
          applyTerminalConfig: applyConfig,
          terminalConfig: {
            'weightBaud': prefs.getString(StorageKeys.prefWeightBaud),
            'weightParity': prefs.getString(StorageKeys.prefWeightParity),
            'weightStopBit': prefs.getString(StorageKeys.prefWeightStopBit),
            'weightDataBit': prefs.getString(StorageKeys.prefWeightDataBit),
            'analyzerBaud': prefs.getString(StorageKeys.prefMilkAnalyzerBaud),
            'analyzerParity': prefs.getString(
              StorageKeys.prefMilkAnalyzerParity,
            ),
            'analyzerStopBit': prefs.getString(
              StorageKeys.prefMilkAnalyzerStopBit,
            ),
            'analyzerDataBit': prefs.getString(
              StorageKeys.prefMilkAnalyzerDataBit,
            ),
          },
          weightBrand: weightBrand,
          analyzerBrand: analyzerBrand,
        );
        if (applyConfig) {
          await prefs.saveBool(StorageKeys.prefTerminalSettingsNew, false);
        }
        state = state.copyWith(isBusy: false, muxConnected: true);
      } else {
        _statusSub = _bleMux.status.listen((s) {
          state = state.copyWith(
            muxStatus: s,
            muxConnected: _bleMux.isConnected,
          );
        });
        _readingsSub = _bleMux.readings.listen(onReading);
        await _bleMux.connect(
          mac: mac,
          weightBrand: weightBrand,
          analyzerBrand: analyzerBrand,
        );
        state = state.copyWith(isBusy: false, muxConnected: true);
      }
    } catch (e) {
      state = state.copyWith(
        isBusy: false,
        muxConnected: false,
        muxStatus: 'Connect failed',
        message: e.toString(),
        isError: true,
      );
    }
  }

  Future<void> tare() async {
    try {
      if (_classicMode) {
        await _classicMux.sendTare();
      } else {
        await _bleMux.sendTare();
      }
      state = state.copyWith(message: 'Tare sent', isError: false);
    } catch (e) {
      state = state.copyWith(message: 'Tare weight failed', isError: true);
    }
  }

  Future<void> setDate(DateTime date) async {
    state = state.copyWith(
      selectedDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await _refreshSummary();
  }

  Future<void> selectFarmer(String? mpCode) async {
    if (mpCode == null || mpCode.isEmpty) return;
    state = state.copyWith(selectedMpCode: mpCode, clearMessage: true);
    await _refreshSummary();
  }

  Future<void> setShift(String shift) async {
    state = state.copyWith(shift: shift, clearMessage: true);
    await _refreshSummary();
  }

  void setUom(String uom) {
    state = state.copyWith(uom: uom, clearMessage: true);
  }

  Future<void> _refreshSummary() async {
    final date = state.selectedDate ?? '';
    if (date.isEmpty) return;
    final prefs = _ref.read(prefsServiceProvider);
    final repo = _ref.read(farmerShiftRepositoryProvider);
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final summary = await repo.getShiftSummary(
        mccCode: prefs.mccCode,
        vlcCode: prefs.vlcCodeUploader,
        date: date,
        shift: state.shift,
      );
      ShiftTotalItem? totals;
      try {
        totals = await repo.getShiftSummaryTotal(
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
    if (!_shiftWindows.isShiftStillValid(state.shift)) {
      return 'Shift time is over. Please restart collection.';
    }
    if (state.qty.trim().isEmpty || state.qty == '0.00') {
      return 'Please wait for weight reading';
    }
    if (state.fat.trim().isEmpty) return 'Please wait for FAT reading';
    if (state.snf.trim().isEmpty) return 'Please wait for SNF reading';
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
    state = state.copyWith(
      isBusy: true,
      clearMessage: true,
      clearSaveResult: true,
    );
    final prefs = _ref.read(prefsServiceProvider);
    final repo = _ref.read(farmerShiftRepositoryProvider);
    final loc = await _location();
    final result = await repo.saveIotEntry(
      mccCode: prefs.mccCode,
      vlcCode: prefs.vlcCodeUploader,
      currentUserCode: prefs.currentUserCode,
      mpUploaderCode: state.selectedMpCode,
      date: state.selectedDate ?? '',
      shift: state.shift,
      milkType: 'M',
      qty: state.qty.trim(),
      fat: state.fat.trim(),
      snf: state.snf.trim(),
      currentLat: loc.lat,
      currentLong: loc.lng,
      uom: state.uom,
    );
    if (result.error != null) {
      state = state.copyWith(
        isBusy: false,
        message: result.error,
        isError: true,
      );
      return;
    }
    state = state.copyWith(
      isBusy: false,
      message: 'Data added successfully',
      isError: false,
      lastSaveRate: result.rate,
      lastSaveAmount: result.amount,
      printQty: state.qty.trim(),
      printFat: state.fat.trim(),
      printSnf: state.snf.trim(),
      printMpCode: state.selectedMpCode,
      printMpName: state.selectedFarmerName,
    );
  }

  /// Native post-save OK: optional slip print, tare, clear, refresh.
  Future<String?> afterSaveAcknowledged({bool printSlip = true}) async {
    String? printError;
    if (printSlip) {
      final prefs = _ref.read(prefsServiceProvider);
      final printerMac = prefs.getString(StorageKeys.prefPrinterDevice);
      if (printerMac.isNotEmpty) {
        try {
          await _printer.printCollectionSlip(
            printerMac: printerMac,
            mpName: state.printMpName,
            mpCode: state.printMpCode,
            weight: state.printQty,
            fat: state.printFat,
            snf: state.printSnf,
            rate: state.lastSaveRate ?? '',
            amount: state.lastSaveAmount ?? '',
          );
        } catch (e) {
          printError = e.toString();
        }
      }
    }

    try {
      if (_classicMode) {
        await _classicMux.sendTare();
      } else {
        await _bleMux.sendTare();
      }
    } catch (_) {}
    if (_classicMode) {
      _classicMux.clearReadings();
    } else {
      _bleMux.clearReadings();
    }
    state = state.copyWith(
      clearEntry: true,
      clearSaveResult: true,
      clearMessage: true,
      selectedMpCode: state.farmers.isNotEmpty
          ? (state.farmers.first.mpCode ?? '')
          : '',
    );
    await _refreshSummary();
    return printError;
  }

  Future<void> delete() async {
    if (state.selectedMpCode.isEmpty) {
      state = state.copyWith(message: 'Please select farmer', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    final prefs = _ref.read(prefsServiceProvider);
    final repo = _ref.read(farmerShiftRepositoryProvider);
    final deleteError = await repo.deleteData(
      mccCode: prefs.mccCode,
      vlcCode: prefs.vlcCodeUploader,
      mpUploaderCode: state.selectedMpCode,
      date: state.selectedDate ?? '',
      shift: state.shift,
      milkType: 'M',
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
    await _refreshSummary();
  }

  Future<void> cleanup() async {
    await _readingsSub?.cancel();
    await _statusSub?.cancel();
    await _bleMux.dispose();
    await _classicMux.dispose();
    try {
      await _printer.disconnect();
    } catch (_) {}
  }
}
