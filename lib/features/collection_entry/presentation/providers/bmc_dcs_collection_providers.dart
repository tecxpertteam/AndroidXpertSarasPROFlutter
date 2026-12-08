import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../bmc_truck_sheet/data/models/bmc_truck_sheet_models.dart';
import '../../data/models/collection_entry_models.dart';
import '../../domain/repositories/collection_entry_repository.dart';
import '../utils/bmc_dcs_summary.dart';
import 'collection_entry_providers.dart';

export '../utils/bmc_dcs_summary.dart'
    show BmcDcsSummaryTotals, kBmcMilkDensity;

class BmcDcsLimits {
  const BmcDcsLimits({
    this.fatMin = 0,
    this.fatMax = 10,
    this.snfMin = 0,
    this.snfMax = 10,
    this.todayOnly = false,
    this.bmcStartTime = '',
    this.bmcEndHours = 0,

    /// Native `Tollerance Qty` — % of dispatch qty allowed as negative balance.
    this.tolerancePct = 1,
  });

  final double fatMin;
  final double fatMax;
  final double snfMin;
  final double snfMax;
  final bool todayOnly;
  final String bmcStartTime;
  final int bmcEndHours;
  final double tolerancePct;

  BmcDcsLimits copyWith({
    double? fatMin,
    double? fatMax,
    double? snfMin,
    double? snfMax,
    bool? todayOnly,
    String? bmcStartTime,
    int? bmcEndHours,
    double? tolerancePct,
  }) {
    return BmcDcsLimits(
      fatMin: fatMin ?? this.fatMin,
      fatMax: fatMax ?? this.fatMax,
      snfMin: snfMin ?? this.snfMin,
      snfMax: snfMax ?? this.snfMax,
      todayOnly: todayOnly ?? this.todayOnly,
      bmcStartTime: bmcStartTime ?? this.bmcStartTime,
      bmcEndHours: bmcEndHours ?? this.bmcEndHours,
      tolerancePct: tolerancePct ?? this.tolerancePct,
    );
  }
}

class EditableTrip {
  EditableTrip({
    this.vehicleNo = '',
    this.routeCode = '',
    this.tripNo = '',
    this.sampleNo = '',
    this.qty = '',
    this.fat = '',
    this.snf = '',
    this.temp = '',
    this.sampleReceiveNo = '',
    this.siloCapacity = '',
    this.gazeReading = '',
    this.gazeReadingCode = '',
  });

  factory EditableTrip.fromApi(BmcTruckTrip t) => EditableTrip(
    vehicleNo: t.vehicleNo ?? '',
    routeCode: t.routeCode ?? '',
    tripNo: t.tripNo ?? '',
    sampleNo: t.sampleNo ?? '',
    qty: t.qty ?? '',
    fat: t.fat ?? '',
    snf: t.snf ?? '',
    temp: t.temp ?? '',
    sampleReceiveNo: t.sampleReceiveNo ?? '',
    siloCapacity: t.siloCapacity ?? '',
    gazeReading: t.gazeReading ?? '',
    gazeReadingCode: t.gazeReadingCode ?? '',
  );

  String vehicleNo;
  String routeCode;
  String tripNo;
  String sampleNo;
  String qty;
  String fat;
  String snf;
  String temp;
  String sampleReceiveNo;
  String siloCapacity;
  String gazeReading;
  String gazeReadingCode;

  bool get isLocked => sampleReceiveNo.trim().isNotEmpty;

  /// Native `Tempfat` / `Tempsnf` — qty × % / 100.
  double get fatKg => BmcDcsSummaryTotals.fatKgOf(qty: qty, fatPct: fat);

  double get snfKg => BmcDcsSummaryTotals.snfKgOf(qty: qty, snfPct: snf);

  EditableTrip copyWith({
    String? vehicleNo,
    String? routeCode,
    String? tripNo,
    String? sampleNo,
    String? qty,
    String? fat,
    String? snf,
    String? temp,
    String? sampleReceiveNo,
    String? siloCapacity,
    String? gazeReading,
    String? gazeReadingCode,
  }) {
    return EditableTrip(
      vehicleNo: vehicleNo ?? this.vehicleNo,
      routeCode: routeCode ?? this.routeCode,
      tripNo: tripNo ?? this.tripNo,
      sampleNo: sampleNo ?? this.sampleNo,
      qty: qty ?? this.qty,
      fat: fat ?? this.fat,
      snf: snf ?? this.snf,
      temp: temp ?? this.temp,
      sampleReceiveNo: sampleReceiveNo ?? this.sampleReceiveNo,
      siloCapacity: siloCapacity ?? this.siloCapacity,
      gazeReading: gazeReading ?? this.gazeReading,
      gazeReadingCode: gazeReadingCode ?? this.gazeReadingCode,
    );
  }

  bool isComplete({required bool gaugeMode}) {
    final base =
        vehicleNo.trim().isNotEmpty &&
        tripNo.trim().isNotEmpty &&
        qty.trim().isNotEmpty &&
        fat.trim().isNotEmpty &&
        snf.trim().isNotEmpty &&
        temp.trim().isNotEmpty;
    if (!gaugeMode) return base;
    return base &&
        siloCapacity.trim().isNotEmpty &&
        gazeReading.trim().isNotEmpty &&
        gazeReadingCode.trim().isNotEmpty;
  }
}

class BmcDcsCollectionState {
  const BmcDcsCollectionState({
    this.isLoading = true,
    this.isBusy = false,
    this.selectedDate,
    this.routes = const [],
    this.silos = const [],
    this.tankers = const [],
    this.gaugeMode = false,
    this.showSubmit = true,
    this.entryAllowed = true,
    this.limits = const BmcDcsLimits(),
    this.pkId = '',
    this.status = '0',
    this.arriveTime = '',
    this.dispatchTime = '',
    this.truckSheetSNo = '',
    this.lastBmcSealNo = '',
    this.lastBmc = '0',
    this.partialDispatch = '0',
    this.milkNotPicked = '0',
    this.noClusterDcs = '1',
    this.remarks = '',
    this.ownBmcQty = '',
    this.ownBmcFat = '',
    this.ownBmcSnf = '',
    this.ownBmcQtyE = '',
    this.ownBmcFatE = '',
    this.ownBmcSnfE = '',
    this.looseQty = '',
    this.looseFat = '',
    this.looseSnf = '',
    this.looseQtyE = '',
    this.looseFatE = '',
    this.looseSnfE = '',
    this.trips = const [],
    this.clusterDcs = const [],
    this.dayDcs = const [],
    this.driverName = '',
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final bool isBusy;
  final String? selectedDate;
  final List<BmcRouteItem> routes;
  final List<BmcSiloOption> silos;

  /// Native `tanker_list` from `GetAllTankerList` when gauge is off.
  final List<String> tankers;
  final bool gaugeMode;

  /// Native `is_both_button_showing` — Submit when GetFixedParameter desc == "1".
  final bool showSubmit;

  /// Native `isBmcEntryAllowed` — BMC Start Time + BMC End hours vs server time.
  final bool entryAllowed;
  final BmcDcsLimits limits;
  final String pkId;
  final String status;
  final String arriveTime;
  final String dispatchTime;
  final String truckSheetSNo;
  final String lastBmcSealNo;
  final String driverName;
  final String lastBmc;
  final String partialDispatch;
  final String milkNotPicked;
  final String noClusterDcs;
  final String remarks;
  final String ownBmcQty;
  final String ownBmcFat;
  final String ownBmcSnf;
  final String ownBmcQtyE;
  final String ownBmcFatE;
  final String ownBmcSnfE;
  final String looseQty;
  final String looseFat;
  final String looseSnf;
  final String looseQtyE;
  final String looseFatE;
  final String looseSnfE;
  final List<EditableTrip> trips;
  final List<DcsMobileRow> clusterDcs;
  final List<BmcTruckDcs> dayDcs;
  final String? message;
  final bool isError;

  bool get isPosted => status.trim().isNotEmpty && status.trim() != '0';

  /// Live summary table (native `setTripSummaryData` / `setDcsSummaryData`).
  BmcDcsSummaryTotals get summary => BmcDcsSummaryTotals.compute(
    trips: trips.map((t) => (qty: t.qty, fatKg: t.fatKg, snfKg: t.snfKg)),
    gaugeMode: gaugeMode,
    includeClusterDcs: noClusterDcs == '0',
    clusterDcs: clusterDcs,
    ownBmcQty: ownBmcQty,
    ownBmcQtyE: ownBmcQtyE,
    looseQty: looseQty,
    looseQtyE: looseQtyE,
  );

  bool get canAddTrips =>
      !isPosted && entryAllowed && milkNotPicked.trim() != '1';

  int get routeCount => usableBmcRoutes(routes).length;

  int get maxTripNumber {
    var max = 0;
    for (final t in trips) {
      final n = int.tryParse(t.tripNo.trim()) ?? 0;
      if (n > max) max = n;
    }
    return max;
  }

  List<int> get distinctTripNumbers {
    final set = <int>{};
    for (final t in trips) {
      final n = int.tryParse(t.tripNo.trim());
      if (n != null && n > 0) set.add(n);
    }
    final list = set.toList()..sort();
    return list;
  }

  BmcDcsCollectionState copyWith({
    bool? isLoading,
    bool? isBusy,
    String? selectedDate,
    List<BmcRouteItem>? routes,
    List<BmcSiloOption>? silos,
    List<String>? tankers,
    bool? gaugeMode,
    bool? showSubmit,
    bool? entryAllowed,
    BmcDcsLimits? limits,
    String? pkId,
    String? status,
    String? arriveTime,
    String? dispatchTime,
    String? truckSheetSNo,
    String? lastBmcSealNo,
    String? driverName,
    String? lastBmc,
    String? partialDispatch,
    String? milkNotPicked,
    String? noClusterDcs,
    String? remarks,
    String? ownBmcQty,
    String? ownBmcFat,
    String? ownBmcSnf,
    String? ownBmcQtyE,
    String? ownBmcFatE,
    String? ownBmcSnfE,
    String? looseQty,
    String? looseFat,
    String? looseSnf,
    String? looseQtyE,
    String? looseFatE,
    String? looseSnfE,
    List<EditableTrip>? trips,
    List<DcsMobileRow>? clusterDcs,
    List<BmcTruckDcs>? dayDcs,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return BmcDcsCollectionState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      selectedDate: selectedDate ?? this.selectedDate,
      routes: routes ?? this.routes,
      silos: silos ?? this.silos,
      tankers: tankers ?? this.tankers,
      gaugeMode: gaugeMode ?? this.gaugeMode,
      showSubmit: showSubmit ?? this.showSubmit,
      entryAllowed: entryAllowed ?? this.entryAllowed,
      limits: limits ?? this.limits,
      pkId: pkId ?? this.pkId,
      status: status ?? this.status,
      arriveTime: arriveTime ?? this.arriveTime,
      dispatchTime: dispatchTime ?? this.dispatchTime,
      truckSheetSNo: truckSheetSNo ?? this.truckSheetSNo,
      lastBmcSealNo: lastBmcSealNo ?? this.lastBmcSealNo,
      driverName: driverName ?? this.driverName,
      lastBmc: lastBmc ?? this.lastBmc,
      partialDispatch: partialDispatch ?? this.partialDispatch,
      milkNotPicked: milkNotPicked ?? this.milkNotPicked,
      noClusterDcs: noClusterDcs ?? this.noClusterDcs,
      remarks: remarks ?? this.remarks,
      ownBmcQty: ownBmcQty ?? this.ownBmcQty,
      ownBmcFat: ownBmcFat ?? this.ownBmcFat,
      ownBmcSnf: ownBmcSnf ?? this.ownBmcSnf,
      ownBmcQtyE: ownBmcQtyE ?? this.ownBmcQtyE,
      ownBmcFatE: ownBmcFatE ?? this.ownBmcFatE,
      ownBmcSnfE: ownBmcSnfE ?? this.ownBmcSnfE,
      looseQty: looseQty ?? this.looseQty,
      looseFat: looseFat ?? this.looseFat,
      looseSnf: looseSnf ?? this.looseSnf,
      looseQtyE: looseQtyE ?? this.looseQtyE,
      looseFatE: looseFatE ?? this.looseFatE,
      looseSnfE: looseSnfE ?? this.looseSnfE,
      trips: trips ?? this.trips,
      clusterDcs: clusterDcs ?? this.clusterDcs,
      dayDcs: dayDcs ?? this.dayDcs,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final bmcDcsCollectionControllerProvider =
    StateNotifierProvider.autoDispose<
      BmcDcsCollectionController,
      BmcDcsCollectionState
    >((ref) {
      return BmcDcsCollectionController(ref);
    });

class BmcDcsCollectionController extends StateNotifier<BmcDcsCollectionState> {
  BmcDcsCollectionController(this._ref) : super(const BmcDcsCollectionState()) {
    bootstrap();
  }

  final Ref _ref;

  CollectionEntryRepository get _repo =>
      _ref.read(collectionEntryRepositoryProvider);

  String get _mcc => _ref.read(prefsServiceProvider).mccCode;

  Future<void> bootstrap() async {
    state = state.copyWith(
      isLoading: true,
      selectedDate: AppDateUtils.toApiDate(DateTime.now()),
      clearMessage: true,
    );
    try {
      await _loadFixedParams();
      await _loadAddPostFlag();
      await _applyTimeRestrictions();
      final routes = await _repo.getBmcBulkRoutes(mccCode: _mcc);
      state = state.copyWith(routes: routes);
      if (state.gaugeMode) {
        await _loadSilos();
      } else {
        await _loadTankers();
      }
      state = state.copyWith(isLoading: false);
      await loadDay();
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> _loadFixedParams() async {
    final prefs = _ref.read(prefsServiceProvider);
    try {
      final params = await _repo.getFixedParameterBmcDcs();
      var limits = const BmcDcsLimits();
      var gaugeOn = false;
      for (final item in params) {
        final code = item.code ?? '';
        final desc = item.description ?? '';
        final ok = (item.result ?? '').toLowerCase() == 'true';
        switch (code) {
          case 'Apply Gaze':
            gaugeOn = desc.trim() == '1';
          case 'Max FAT Per Limit':
            if (ok) {
              limits = limits.copyWith(fatMax: double.tryParse(desc) ?? 10);
            }
          case 'Max SNF Per Limit':
            if (ok) {
              limits = limits.copyWith(snfMax: double.tryParse(desc) ?? 10);
            }
          case 'Min FAT Per Limit':
            if (ok) {
              limits = limits.copyWith(fatMin: double.tryParse(desc) ?? 0);
            }
          case 'Min SNF Per Limit':
            if (ok) {
              limits = limits.copyWith(snfMin: double.tryParse(desc) ?? 0);
            }
          case 'Transaction For Current Date Only':
            limits = limits.copyWith(todayOnly: desc == '1');
          case 'Tollerance Qty':
            // Native: description "1" keeps default 1; else use description %.
            if (desc == '1') {
              limits = limits.copyWith(tolerancePct: 1);
            } else {
              limits = limits.copyWith(
                tolerancePct: double.tryParse(desc) ?? 1,
              );
            }
          case 'BMC Start Time':
            limits = limits.copyWith(bmcStartTime: desc);
          case 'BMC End hours':
            limits = limits.copyWith(bmcEndHours: int.tryParse(desc) ?? 0);
        }
      }
      await prefs.save(StorageKeys.prefGauge, gaugeOn ? '1' : '0');
      state = state.copyWith(gaugeMode: gaugeOn, limits: limits);
    } catch (_) {
      final cached = prefs.getString(StorageKeys.prefGauge) == '1';
      state = state.copyWith(
        gaugeMode: cached,
        limits: const BmcDcsLimits(),
        entryAllowed: false,
      );
    }
  }

  Future<void> _applyTimeRestrictions() async {
    final limits = state.limits;
    if (limits.bmcStartTime.isEmpty || limits.bmcEndHours <= 0) {
      // Native keeps BMC entry disabled until start + end hours are known.
      state = state.copyWith(entryAllowed: false);
      return;
    }
    String? serverRaw;
    try {
      serverRaw = await _repo.getServerDateTime();
    } catch (_) {
      state = state.copyWith(entryAllowed: false);
      return;
    }
    final server = _parseServerDateTime(serverRaw);
    if (server == null) {
      state = state.copyWith(entryAllowed: false);
      return;
    }
    final startHm = _parseAmPmTime(limits.bmcStartTime);
    if (startHm == null) {
      state = state.copyWith(entryAllowed: false);
      return;
    }
    var start = DateTime(
      server.year,
      server.month,
      server.day,
      startHm.$1,
      startHm.$2,
      startHm.$3,
    );
    if (start.isAfter(server)) {
      start = start.subtract(const Duration(days: 1));
    }
    final end = start.add(Duration(hours: limits.bmcEndHours));
    state = state.copyWith(entryAllowed: server.isBefore(end));
  }

  /// Native `dd-MMM-yyyy hh:mm:ss a`.
  DateTime? _parseServerDateTime(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final cleaned = raw.trim();
    try {
      return DateFormat('dd-MMM-yyyy hh:mm:ss a', 'en').parse(cleaned);
    } catch (_) {}
    final dateOnly = AppDateUtils.tryParseApi(cleaned.split(' ').first);
    return dateOnly;
  }

  /// Returns (hour24, minute, second) from strings like `05:00:00AM`.
  (int, int, int)? _parseAmPmTime(String raw) {
    final cleaned = raw.replaceAll(' ', '').trim();
    final match = RegExp(
      r'(\d{1,2}):(\d{2})(?::(\d{2}))?(AM|PM)',
      caseSensitive: false,
    ).firstMatch(cleaned);
    if (match == null) return null;
    var hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    final second = int.tryParse(match.group(3) ?? '0') ?? 0;
    final amPm = match.group(4)!.toUpperCase();
    if (amPm == 'AM') {
      if (hour == 12) hour = 0;
    } else if (hour != 12) {
      hour += 12;
    }
    return (hour, minute, second);
  }

  Future<void> _loadAddPostFlag() async {
    final enabled = await _repo.isAddPostEnabled();
    state = state.copyWith(showSubmit: enabled);
  }

  Future<void> _loadSilos() async {
    try {
      final silos = await _repo.getBmcSiloOptions(mccCode: _mcc);
      state = state.copyWith(silos: silos);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        silos: const [],
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> _loadTankers() async {
    try {
      final tankers = await _repo.getAllTankerNos(mccCode: _mcc);
      state = state.copyWith(tankers: tankers);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        tankers: const [],
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> setDate(DateTime date) async {
    if (state.limits.todayOnly) {
      final today = AppDateUtils.toApiDate(DateTime.now());
      final picked = AppDateUtils.toApiDate(date);
      if (picked != today) {
        state = state.copyWith(
          message: 'Only today\'s date is allowed',
          isError: true,
        );
        return;
      }
    }
    state = state.copyWith(
      selectedDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await loadDay();
  }

  Future<void> loadDay() async {
    final date = state.selectedDate ?? '';
    if (date.isEmpty) return;
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final data = await _repo.getBmcDcsDayData(mccCode: _mcc, iDate: date);
      final h = data.header;
      final next = state.copyWith(
        isLoading: false,
        pkId: h?.pkId ?? '',
        status: h?.status ?? '0',
        arriveTime: h?.arriveTime ?? '',
        dispatchTime: h?.dispatchTime ?? '',
        truckSheetSNo: h?.truckSheetSNo ?? '',
        lastBmcSealNo: h?.lastBmcSealNo ?? '',
        driverName: h?.driverName ?? '',
        lastBmc: _flag(h?.lastBmc),
        partialDispatch: _flag(h?.partialDispatch),
        milkNotPicked: _flag(h?.milkNotPicked),
        noClusterDcs: _flag(h?.noClusterDcs, defaultValue: '1'),
        remarks: h?.remarks ?? '',
        ownBmcQty: h?.ownBmcQty ?? '',
        ownBmcFat: h?.ownBmcFat ?? '',
        ownBmcSnf: h?.ownBmcSnf ?? '',
        ownBmcQtyE: h?.ownBmcQtyE ?? '',
        ownBmcFatE: h?.ownBmcFatE ?? '',
        ownBmcSnfE: h?.ownBmcSnfE ?? '',
        looseQty: h?.ownBmcLooseSaleQty ?? '',
        looseFat: h?.ownBmcLooseSaleFat ?? '',
        looseSnf: h?.ownBmcLooseSaleSnf ?? '',
        looseQtyE: h?.ownBmcLooseSaleQtyE ?? '',
        looseFatE: h?.ownBmcLooseSaleFatE ?? '',
        looseSnfE: h?.ownBmcLooseSaleSnfE ?? '',
        trips: data.trips.map(EditableTrip.fromApi).toList(),
        dayDcs: data.dcsRows,
        clusterDcs: const [],
      );
      state = next;
      if (next.noClusterDcs == '0') {
        await loadClusterDcs();
      }
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
        trips: const [],
        pkId: '',
        status: '0',
      );
    }
  }

  String _flag(String? value, {String defaultValue = '0'}) {
    final v = (value ?? '').trim();
    if (v == '1' || v.toLowerCase() == 'true' || v.toLowerCase() == 'y') {
      return '1';
    }
    if (v == '0' || v.toLowerCase() == 'false' || v.toLowerCase() == 'n') {
      return '0';
    }
    return defaultValue;
  }

  void updateHeader({
    String? arriveTime,
    String? dispatchTime,
    String? truckSheetSNo,
    String? lastBmcSealNo,
    String? driverName,
    String? remarks,
    String? lastBmc,
    String? partialDispatch,
    String? milkNotPicked,
    String? noClusterDcs,
    String? ownBmcQty,
    String? ownBmcFat,
    String? ownBmcSnf,
    String? ownBmcQtyE,
    String? ownBmcFatE,
    String? ownBmcSnfE,
    String? looseQty,
    String? looseFat,
    String? looseSnf,
    String? looseQtyE,
    String? looseFatE,
    String? looseSnfE,
  }) {
    // Native Milk Not Picked clears all trip rows.
    final clearTrips = milkNotPicked == '1';
    state = state.copyWith(
      arriveTime: arriveTime,
      dispatchTime: dispatchTime,
      truckSheetSNo: truckSheetSNo,
      lastBmcSealNo: lastBmcSealNo,
      driverName: driverName,
      remarks: remarks,
      lastBmc: lastBmc,
      partialDispatch: partialDispatch,
      milkNotPicked: milkNotPicked,
      trips: clearTrips ? const <EditableTrip>[] : null,
      noClusterDcs: noClusterDcs,
      ownBmcQty: ownBmcQty,
      ownBmcFat: ownBmcFat,
      ownBmcSnf: ownBmcSnf,
      ownBmcQtyE: ownBmcQtyE,
      ownBmcFatE: ownBmcFatE,
      ownBmcSnfE: ownBmcSnfE,
      looseQty: looseQty,
      looseFat: looseFat,
      looseSnf: looseSnf,
      looseQtyE: looseQtyE,
      looseFatE: looseFatE,
      looseSnfE: looseSnfE,
      clearMessage: true,
    );
  }

  Future<void> setNoClusterDcs(bool noCluster) async {
    state = state.copyWith(
      noClusterDcs: noCluster ? '1' : '0',
      clusterDcs: noCluster ? const [] : state.clusterDcs,
      clearMessage: true,
    );
    if (!noCluster) await loadClusterDcs();
  }

  Future<void> loadClusterDcs() async {
    final date = state.selectedDate ?? '';
    if (date.isEmpty) return;
    try {
      final rows = await _repo.getDcsMobileData(mccCode: _mcc, iDate: date);
      state = state.copyWith(clusterDcs: rows);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        message: failure.message,
        isError: true,
        clusterDcs: const [],
      );
    }
  }

  /// Native `enterSampleValue` — assign trip + contiguous sample numbers.
  void addSamples({required int tripNo, required int sampleCount}) {
    if (!state.canAddTrips || tripNo <= 0 || sampleCount <= 0) return;

    final usedSamples = state.trips
        .map((t) => int.tryParse(t.sampleNo.trim()))
        .whereType<int>()
        .toSet();
    final defaultRoute = usableBmcRoutes(state.routes).firstOrNull;
    final tripKey = '$tripNo';
    final added = <EditableTrip>[];

    for (var i = 0; i < sampleCount; i++) {
      final sample = nextAvailableSampleNo(usedSamples);
      usedSamples.add(sample);
      final sampleKey = '$sample';
      final alreadyExists = state.trips.any(
        (t) => t.tripNo.trim() == tripKey && t.sampleNo.trim() == sampleKey,
      );
      if (alreadyExists) continue;
      added.add(
        EditableTrip(
          tripNo: tripKey,
          sampleNo: sampleKey,
          routeCode: defaultRoute?.code ?? '',
          vehicleNo: (defaultRoute?.tankerName ?? '').trim(),
        ),
      );
    }
    if (added.isEmpty) return;
    state = state.copyWith(
      trips: [...state.trips, ...added],
      clearMessage: true,
    );
  }

  void removeTrip(int index) {
    if (state.isPosted || !state.entryAllowed) return;
    final trip = state.trips[index];
    if (trip.isLocked) return;
    final next = [...state.trips]..removeAt(index);
    state = state.copyWith(trips: next, clearMessage: true);
  }

  void updateTrip(int index, EditableTrip trip) {
    if (state.isPosted || !state.entryAllowed) return;
    final next = [...state.trips];
    next[index] = trip;
    state = state.copyWith(trips: next, clearMessage: true);
  }

  void applyRouteToTrip(int index, String? routeCode) {
    if (routeCode == null || state.isPosted) return;
    final trip = state.trips[index];
    if (trip.isLocked) return;
    final match = findBmcRoute(state.routes, routeCode);
    final tanker = (match?.tankerName ?? '').trim();
    updateTrip(
      index,
      trip.copyWith(
        routeCode: routeCode,
        vehicleNo: tanker.isEmpty ? trip.vehicleNo : tanker,
      ),
    );
  }

  void applyTankerToTrip(int index, String tankerNo) {
    if (state.isPosted || !state.entryAllowed) return;
    final trip = state.trips[index];
    if (trip.isLocked) return;
    updateTrip(index, trip.copyWith(vehicleNo: tankerNo));
  }

  void applySiloToTrip(int index, BmcSiloOption? silo) {
    if (silo == null || state.isPosted) return;
    final trip = state.trips[index];
    if (trip.isLocked) return;
    updateTrip(
      index,
      trip.copyWith(
        siloCapacity: silo.siloCapacity,
        gazeReadingCode: silo.gazeReadingCode,
        gazeReading: '',
        qty: '',
      ),
    );
  }

  Future<void> applyGazeReading(int index, String reading) async {
    if (state.isPosted || !state.gaugeMode) return;
    final trip = state.trips[index];
    if (trip.isLocked) return;
    updateTrip(index, trip.copyWith(gazeReading: reading));
    final code = trip.gazeReadingCode.trim();
    final value = reading.trim();
    if (code.isEmpty || value.isEmpty) {
      updateTrip(index, trip.copyWith(gazeReading: reading, qty: ''));
      return;
    }
    try {
      final qty = await _repo.getBmcSiloQtyFromGaze(
        gazeReadingCode: code,
        reading: value,
      );
      final resolved = (qty ?? '').trim();
      updateTrip(index, trip.copyWith(gazeReading: reading, qty: resolved));
      if (resolved.isEmpty) {
        state = state.copyWith(message: 'Invalid Gaze Reading', isError: true);
      }
    } catch (e) {
      updateTrip(index, trip.copyWith(gazeReading: reading, qty: ''));
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(message: failure.message, isError: true);
    }
  }

  Map<String, dynamic> _payload() {
    final arrTrip = <Map<String, dynamic>>[];
    for (final t in state.trips) {
      if (!t.isComplete(gaugeMode: state.gaugeMode)) continue;
      final row = <String, dynamic>{
        'Vehicle_No': t.vehicleNo.trim(),
        'Trip_No': t.tripNo.trim(),
        'Qty': t.qty.trim(),
        'FAT': t.fat.trim(),
        'SNF': t.snf.trim(),
        'Temp': t.temp.trim(),
        'Sample_No': t.sampleNo.trim(),
        'Route_Code': t.routeCode.trim(),
      };
      if (state.gaugeMode) {
        row['Silo_Capacity'] = t.siloCapacity.trim();
        row['Gaze_Reading'] = t.gazeReading.trim();
        row['Gaze_Reading_Code'] = t.gazeReadingCode.trim();
      }
      arrTrip.add(row);
    }

    final arrDcs = <Map<String, dynamic>>[];
    if (state.noClusterDcs == '0') {
      for (final d in state.clusterDcs) {
        final qty = '${d.qty ?? ''}'.trim();
        final fat = '${d.fat ?? ''}'.trim();
        final snf = '${d.snf ?? ''}'.trim();
        if (qty.isEmpty || fat.isEmpty || snf.isEmpty) continue;
        arrDcs.add({
          'VLC_Code': d.vlcCode ?? d.vlcCodeUploader ?? '',
          'IShift': d.iShift ?? '',
          'Qty': qty,
          'FAT': fat,
          'SNF': snf,
          'Against_DCS_Mobile_PK_ID': '',
        });
      }
    }

    return {
      'PK_ID': state.pkId,
      'MCC_Code': _mcc,
      'IDate': state.selectedDate ?? '',
      'Arrive_Time': state.arriveTime,
      'Dispatch_Time': state.dispatchTime,
      'Truck_Sheet_SNo': state.truckSheetSNo,
      'Last_BMC': state.lastBmc,
      'No_Cluster_DCS': state.noClusterDcs,
      'Last_BMC_Seal_No': state.lastBmcSealNo,
      'Partial_Dispatch': state.partialDispatch,
      'Milk_Not_Picked': state.milkNotPicked,
      'Own_BMC_Qty': state.ownBmcQty,
      'Own_BMC_FAT': state.ownBmcFat,
      'Own_BMC_SNF': state.ownBmcSnf,
      'Own_BMC_Qty_E': state.ownBmcQtyE,
      'Own_BMC_FAT_E': state.ownBmcFatE,
      'Own_BMC_SNF_E': state.ownBmcSnfE,
      'Own_BMC_Loose_Sale_Qty': state.looseQty,
      'Own_BMC_Loose_Sale_FAT': state.looseFat,
      'Own_BMC_Loose_Sale_SNF': state.looseSnf,
      'Own_BMC_Loose_Sale_Qty_E': state.looseQtyE,
      'Own_BMC_Loose_Sale_FAT_E': state.looseFatE,
      'Own_BMC_Loose_Sale_SNF_E': state.looseSnfE,
      'Remarks': state.remarks,
      'Is_DCS_Time_Expired': false,
      'ArrTrip': arrTrip,
      'ArrDCS': arrDcs,
    };
  }

  String? _fatSnfError(String label, String fatRaw, String snfRaw) {
    final fat = double.tryParse(fatRaw.trim());
    if (fat != null && fat != 0) {
      if (fat < state.limits.fatMin || fat > state.limits.fatMax) {
        return 'Please enter a FAT value between ${state.limits.fatMin} '
            'to ${state.limits.fatMax} ($label)';
      }
    }
    final snf = double.tryParse(snfRaw.trim());
    if (snf != null && snf != 0) {
      if (snf < state.limits.snfMin || snf > state.limits.snfMax) {
        return 'Please enter a SNF value between ${state.limits.snfMin} '
            'to ${state.limits.snfMax} ($label)';
      }
    }
    return null;
  }

  double _num(String raw) => double.tryParse(raw.trim()) ?? 0;

  /// Native `checkValueGreater` — local sale kg must be ≤ own BMC kg (× density).
  String? _checkOwnVsLoose() {
    final ownKg =
        (_num(state.ownBmcQty) + _num(state.ownBmcQtyE)) * kBmcMilkDensity;
    final looseKg =
        (_num(state.looseQty) + _num(state.looseQtyE)) * kBmcMilkDensity;
    if (ownKg < looseKg) {
      return 'Local sale qty must be less than own bmc collection qty.';
    }
    return null;
  }

  /// Native `checkcalculation` — balance vs `Tollerance Qty` % of dispatch.
  String? _checkToleranceBalance() {
    final pct = state.limits.tolerancePct;
    if (pct <= 0) return null;

    final dcsSum = state.noClusterDcs == '0'
        ? state.clusterDcs.fold<double>(0, (s, d) => s + _num('${d.qty ?? ''}'))
        : 0.0;
    final ownKg =
        (_num(state.ownBmcQty) + _num(state.ownBmcQtyE)) * kBmcMilkDensity;
    final looseKg =
        (_num(state.looseQty) + _num(state.looseQtyE)) * kBmcMilkDensity;
    final ownBalance = (ownKg - looseKg).round();
    final dispatchSum = state.trips.fold<double>(0, (s, t) => s + _num(t.qty));
    final dispatchRounded = dispatchSum.round();
    final balance = (dcsSum + ownBalance - dispatchSum).round();
    final minAllowed = -((dispatchRounded * pct) / 100.0);
    if (balance < minAllowed) {
      final diff = (minAllowed - balance).round();
      return 'Balance value must be equal or greater than '
          '${minAllowed.round()}. Current value is $balance, '
          'which is $diff less than allowed.';
    }
    return null;
  }

  /// Native `isSampleSequenceValid` — non-empty sample nos must be 1..n contiguous.
  bool _isSampleSequenceValid() {
    final nums =
        state.trips
            .map((t) => int.tryParse(t.sampleNo.trim()))
            .whereType<int>()
            .toList()
          ..sort();
    if (nums.isEmpty) return true;
    if (nums.first != 1) return false;
    for (var i = 0; i < nums.length - 1; i++) {
      if (nums[i] + 1 != nums[i + 1]) return false;
    }
    return true;
  }

  /// Native `isPhoneTimeWithinOneMinuteOfServer` — server wall clock as Asia/Kolkata.
  String? _phoneServerTimeError(String? serverRaw) {
    if (serverRaw == null || serverRaw.trim().isEmpty) return null;
    final serverUtc = _parseServerAsIstUtc(serverRaw.trim());
    if (serverUtc == null) return null; // parse fail → allow (native)
    final phoneUtc = DateTime.now().toUtc();
    final diff = phoneUtc.difference(serverUtc).abs();
    if (diff <= const Duration(minutes: 1)) return null;
    final fmt = DateFormat('dd-MMM-yyyy hh:mm:ss a', 'en');
    final phoneLocal = fmt.format(DateTime.now());
    return 'Your phone\'s date and time do not match the actual time.\n\n'
        'Phone time: $phoneLocal\n'
        'Actual time: ${serverRaw.trim()}\n\n'
        'Please update your device time and try again.';
  }

  /// Interpret `dd-MMM-yyyy hh:mm:ss a` as Asia/Kolkata (UTC+5:30).
  DateTime? _parseServerAsIstUtc(String raw) {
    try {
      final wall = DateFormat('dd-MMM-yyyy hh:mm:ss a', 'en').parse(raw);
      return DateTime.utc(
        wall.year,
        wall.month,
        wall.day,
        wall.hour,
        wall.minute,
        wall.second,
      ).subtract(const Duration(hours: 5, minutes: 30));
    } catch (_) {
      return null;
    }
  }

  String? _validate() {
    if (!state.entryAllowed) {
      return 'BMC entry time window has expired';
    }
    if ((state.selectedDate ?? '').isEmpty) return 'Please select date';
    if (state.limits.todayOnly) {
      final today = AppDateUtils.toApiDate(DateTime.now());
      if (state.selectedDate != today) {
        return 'Only today\'s date can be saved';
      }
    }
    if (state.lastBmc.trim() == '1' && state.lastBmcSealNo.trim().isEmpty) {
      return 'Please Enter Seal No.';
    }
    if (state.arriveTime.trim().isEmpty) {
      return 'Please Select Arrival Time';
    }
    if (state.dispatchTime.trim().isEmpty) {
      return 'Please Select Dispatch Time';
    }
    final milkNotPicked = state.milkNotPicked.trim() == '1';
    final complete = state.trips.where(
      (t) => t.isComplete(gaugeMode: state.gaugeMode),
    );
    if (!milkNotPicked && complete.isEmpty) {
      return 'Please add at least one complete trip';
    }
    if (!_isSampleSequenceValid()) {
      return 'Missing sample numbers in the sequence';
    }
    if (state.gaugeMode) {
      for (final t in complete) {
        if (t.gazeReading.trim().isEmpty) {
          return 'Please enter Gaze Reading';
        }
      }
    }
    for (final t in complete) {
      final err = _fatSnfError('Trip ${t.tripNo}', t.fat, t.snf);
      if (err != null) return err;
    }
    for (final pair in [
      ('Own BMC M', state.ownBmcFat, state.ownBmcSnf),
      ('Own BMC E', state.ownBmcFatE, state.ownBmcSnfE),
      ('Loose M', state.looseFat, state.looseSnf),
      ('Loose E', state.looseFatE, state.looseSnfE),
    ]) {
      final err = _fatSnfError(pair.$1, pair.$2, pair.$3);
      if (err != null) return err;
    }
    final toleranceErr = _checkToleranceBalance();
    if (toleranceErr != null) return toleranceErr;
    final ownLooseErr = _checkOwnVsLoose();
    if (ownLooseErr != null) return ownLooseErr;
    return null;
  }

  /// Refresh server time then validate (native Save → `callServerDateTimeNew`).
  Future<String?> _validateForSave() async {
    String? serverRaw;
    try {
      serverRaw = await _repo.getServerDateTime();
    } catch (_) {}
    final phoneErr = _phoneServerTimeError(serverRaw);
    if (phoneErr != null) return phoneErr;
    // Re-check BMC window with fresh server clock when available.
    if (serverRaw != null && serverRaw.trim().isNotEmpty) {
      final limits = state.limits;
      if (limits.bmcStartTime.isNotEmpty && limits.bmcEndHours > 0) {
        final server = _parseServerDateTime(serverRaw);
        final startHm = _parseAmPmTime(limits.bmcStartTime);
        if (server != null && startHm != null) {
          var start = DateTime(
            server.year,
            server.month,
            server.day,
            startHm.$1,
            startHm.$2,
            startHm.$3,
          );
          if (start.isAfter(server)) {
            start = start.subtract(const Duration(days: 1));
          }
          final end = start.add(Duration(hours: limits.bmcEndHours));
          final allowed = server.isBefore(end);
          state = state.copyWith(entryAllowed: allowed);
          if (!allowed) return 'BMC entry time window has expired';
        }
      }
    }
    return _validate();
  }

  Future<void> save() async {
    if (state.isPosted) {
      state = state.copyWith(
        message: 'Collection already posted',
        isError: true,
      );
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    final error = await _validateForSave();
    if (error != null) {
      state = state.copyWith(isBusy: false, message: error, isError: true);
      return;
    }
    try {
      final pkId = await _repo.saveBmcDcsDay(jsonData: _payload());
      state = state.copyWith(
        isBusy: false,
        pkId: (pkId ?? '').isNotEmpty ? pkId! : state.pkId,
        message: 'BMC collection saved',
        isError: false,
      );
      await loadDay();
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> post() async {
    if (state.isPosted) {
      state = state.copyWith(
        message: 'Collection already posted',
        isError: true,
      );
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    final error = await _validateForSave();
    if (error != null) {
      state = state.copyWith(isBusy: false, message: error, isError: true);
      return;
    }
    try {
      final pkId = await _repo.saveBmcDcsDay(jsonData: _payload());
      final id = (pkId ?? '').isNotEmpty ? pkId! : state.pkId;
      if (id.isEmpty) {
        state = state.copyWith(
          isBusy: false,
          message: 'Unable to post — missing PK ID',
          isError: true,
        );
        return;
      }
      final postError = await _repo.postBmcDcsDay(pkId: id);
      if (postError != null) {
        state = state.copyWith(
          isBusy: false,
          pkId: id,
          message: postError,
          isError: true,
        );
        return;
      }
      state = state.copyWith(
        isBusy: false,
        pkId: id,
        status: '1',
        message: 'BMC collection posted',
        isError: false,
      );
      await loadDay();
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
