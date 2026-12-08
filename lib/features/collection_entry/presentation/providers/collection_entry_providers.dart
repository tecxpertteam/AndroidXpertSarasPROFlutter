import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/collection_entry_remote_datasource.dart';
import '../../data/models/collection_entry_models.dart';
import '../../data/repositories/collection_entry_repository_impl.dart';
import '../../domain/repositories/collection_entry_repository.dart';

final collectionEntryRemoteDataSourceProvider =
    Provider<CollectionEntryRemoteDataSource>((ref) {
      return CollectionEntryRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final collectionEntryRepositoryProvider = Provider<CollectionEntryRepository>((
  ref,
) {
  return CollectionEntryRepositoryImpl(
    ref.watch(collectionEntryRemoteDataSourceProvider),
  );
});

class DcsLimits {
  const DcsLimits({
    this.fatMin = 0,
    this.fatMax = 10,
    this.snfMin = 0,
    this.snfMax = 10,
    this.todayOnly = false,
    this.bmcStartTime = '',
    this.dcsEndHours = 0,
  });

  final double fatMin;
  final double fatMax;
  final double snfMin;
  final double snfMax;
  final bool todayOnly;
  final String bmcStartTime;
  final int dcsEndHours;

  DcsLimits copyWith({
    double? fatMin,
    double? fatMax,
    double? snfMin,
    double? snfMax,
    bool? todayOnly,
    String? bmcStartTime,
    int? dcsEndHours,
  }) {
    return DcsLimits(
      fatMin: fatMin ?? this.fatMin,
      fatMax: fatMax ?? this.fatMax,
      snfMin: snfMin ?? this.snfMin,
      snfMax: snfMax ?? this.snfMax,
      todayOnly: todayOnly ?? this.todayOnly,
      bmcStartTime: bmcStartTime ?? this.bmcStartTime,
      dcsEndHours: dcsEndHours ?? this.dcsEndHours,
    );
  }
}

class DcsCollectionState {
  const DcsCollectionState({
    this.isLoading = true,
    this.isBusy = false,
    this.selectedDate,
    this.rows = const [],
    this.limits = const DcsLimits(),
    this.entryAllowed = true,
    this.message,
    this.isError = false,
    this.saved = false,
  });

  final bool isLoading;
  final bool isBusy;
  final String? selectedDate;
  final List<DcsEntryRow> rows;
  final DcsLimits limits;
  final bool entryAllowed;
  final String? message;
  final bool isError;
  final bool saved;

  double get totalQty => rows.fold(0, (sum, r) {
    return sum + (double.tryParse(r.qty) ?? 0);
  });

  double get totalFatKg => rows.fold(0, (sum, r) {
    final qty = double.tryParse(r.qty) ?? 0;
    final fat = double.tryParse(r.fat) ?? 0;
    return sum + (qty * fat / 100);
  });

  double get totalSnfKg => rows.fold(0, (sum, r) {
    final qty = double.tryParse(r.qty) ?? 0;
    final snf = double.tryParse(r.snf) ?? 0;
    return sum + (qty * snf / 100);
  });

  DcsCollectionState copyWith({
    bool? isLoading,
    bool? isBusy,
    String? selectedDate,
    List<DcsEntryRow>? rows,
    DcsLimits? limits,
    bool? entryAllowed,
    String? message,
    bool? isError,
    bool? saved,
    bool clearMessage = false,
  }) {
    return DcsCollectionState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      selectedDate: selectedDate ?? this.selectedDate,
      rows: rows ?? this.rows,
      limits: limits ?? this.limits,
      entryAllowed: entryAllowed ?? this.entryAllowed,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      saved: saved ?? this.saved,
    );
  }
}

final dcsCollectionControllerProvider =
    StateNotifierProvider.autoDispose<
      DcsCollectionController,
      DcsCollectionState
    >((ref) {
      return DcsCollectionController(ref);
    });

class DcsCollectionController extends StateNotifier<DcsCollectionState> {
  DcsCollectionController(this._ref) : super(const DcsCollectionState()) {
    bootstrap();
  }

  final Ref _ref;

  CollectionEntryRepository get _repo =>
      _ref.read(collectionEntryRepositoryProvider);

  Future<void> bootstrap() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    var limits = const DcsLimits();
    try {
      final params = await _repo.getFixedParameterBmcDcs();
      limits = _parseLimits(params);
    } catch (_) {
      limits = const DcsLimits();
    }

    String date = AppDateUtils.toApiDate(DateTime.now());
    try {
      final server = await _repo.getServerDateTime();
      final parsed = AppDateUtils.tryParseApi(server);
      if (parsed != null) {
        date = AppDateUtils.toApiDate(parsed);
      } else if (server != null && server.length >= 11) {
        // Response_Date may include time; take date portion if parseable.
        final datePart = server.split(' ').first;
        final p = AppDateUtils.tryParseApi(datePart);
        if (p != null) date = AppDateUtils.toApiDate(p);
      }
    } catch (_) {}

    if (limits.todayOnly) {
      date = AppDateUtils.toApiDate(DateTime.now());
    }

    state = state.copyWith(
      selectedDate: date,
      limits: limits,
      entryAllowed: _isEntryWindowOpen(limits),
    );
    await loadForDate(date);
  }

  DcsLimits _parseLimits(List<BmcDcsFixedParamItem> items) {
    var limits = const DcsLimits();
    for (final item in items) {
      final code = item.code ?? '';
      final desc = item.description ?? '';
      final ok = (item.result ?? '').toLowerCase() == 'true';
      switch (code) {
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
        case 'BMC Start Time':
          limits = limits.copyWith(bmcStartTime: desc);
        case 'DCS End hours':
          limits = limits.copyWith(dcsEndHours: int.tryParse(desc) ?? 0);
      }
    }
    return limits;
  }

  bool _isEntryWindowOpen(DcsLimits limits) {
    if (limits.bmcStartTime.isEmpty || limits.dcsEndHours <= 0) return true;
    final start = _parseAmPmTime(limits.bmcStartTime);
    if (start == null) return true;
    final now = DateTime.now();
    final startDt = DateTime(now.year, now.month, now.day, start.$1, start.$2);
    final endDt = startDt.add(Duration(hours: limits.dcsEndHours));
    if (endDt.isBefore(startDt)) {
      // Window crosses midnight.
      return now.isAfter(startDt) || now.isBefore(endDt);
    }
    return !now.isBefore(startDt) && now.isBefore(endDt);
  }

  /// Returns (hour24, minute) from strings like `06:00:00AM`.
  (int, int)? _parseAmPmTime(String raw) {
    final cleaned = raw.replaceAll(' ', '').trim();
    final match = RegExp(
      r'(\d{1,2}):(\d{2})(?::\d{2})?(AM|PM)',
      caseSensitive: false,
    ).firstMatch(cleaned);
    if (match == null) return null;
    var hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    final amPm = match.group(3)!.toUpperCase();
    if (amPm == 'AM') {
      if (hour == 12) hour = 0;
    } else if (hour != 12) {
      hour += 12;
    }
    return (hour, minute);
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
    final api = AppDateUtils.toApiDate(date);
    state = state.copyWith(selectedDate: api, clearMessage: true);
    await loadForDate(api);
  }

  Future<void> loadForDate(String date) async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final mcc = _ref.read(prefsServiceProvider).mccCode;
      final masters = await _repo.getVlcListWithShift(mccCode: mcc);
      List<DcsMobileRow> saved = const [];
      try {
        saved = await _repo.getDcsMobileData(mccCode: mcc, iDate: date);
      } catch (_) {
        saved = const [];
      }

      final rows = masters.map((m) {
        return DcsEntryRow(
          vlcCode: m.vlcCode ?? '',
          vlcCodeUploader: m.vlcCodeUploader ?? '',
          iShift: m.iShift ?? '',
          vlcName: m.vlcName ?? '',
          qty: m.qty ?? '',
          fat: m.fat ?? '',
          snf: m.snf ?? '',
        );
      }).toList();

      for (final s in saved) {
        final idx = rows.indexWhere(
          (r) =>
              (r.vlcCode == (s.vlcCode ?? '') ||
                  r.vlcCodeUploader == (s.vlcCodeUploader ?? '')) &&
              r.iShift == (s.iShift ?? ''),
        );
        if (idx >= 0) {
          rows[idx].qty = '${s.qty ?? ''}'.trim();
          rows[idx].fat = '${s.fat ?? ''}'.trim();
          rows[idx].snf = '${s.snf ?? ''}'.trim();
        } else {
          rows.add(
            DcsEntryRow(
              vlcCode: s.vlcCode ?? '',
              vlcCodeUploader: s.vlcCodeUploader ?? '',
              iShift: s.iShift ?? '',
              vlcName: s.vlcName ?? '',
              qty: '${s.qty ?? ''}'.trim(),
              fat: '${s.fat ?? ''}'.trim(),
              snf: '${s.snf ?? ''}'.trim(),
            ),
          );
        }
      }

      state = state.copyWith(
        isLoading: false,
        rows: rows,
        entryAllowed: _isEntryWindowOpen(state.limits),
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        rows: const [],
        message: failure.message,
        isError: true,
      );
    }
  }

  void updateRow(int index, {String? qty, String? fat, String? snf}) {
    if (index < 0 || index >= state.rows.length) return;
    final rows = List<DcsEntryRow>.from(state.rows);
    final row = rows[index];
    if (qty != null) row.qty = qty;
    if (fat != null) row.fat = fat;
    if (snf != null) row.snf = snf;
    state = state.copyWith(rows: rows, clearMessage: true);
  }

  /// Native `DCSEntryActivity.onActivityResult(92)` — add missing M/E shifts.
  /// Returns `false` when both shifts already exist (caller shows l10n toast).
  bool addOtherDcs(DcsOtherPickResult pick) {
    final code = pick.vlcCode.trim();
    if (code.isEmpty) return true;

    final existsM = state.rows.any(
      (r) => r.vlcCode == code && r.iShift.toUpperCase() == 'M',
    );
    final existsE = state.rows.any(
      (r) => r.vlcCode == code && r.iShift.toUpperCase() == 'E',
    );

    if (existsM && existsE) return false;

    final rows = List<DcsEntryRow>.from(state.rows);
    if (!existsE) {
      rows.add(
        DcsEntryRow(
          vlcCode: code,
          vlcCodeUploader: pick.vlcCodeUploader,
          iShift: 'E',
          vlcName: pick.vlcName,
        ),
      );
    }
    if (!existsM) {
      rows.add(
        DcsEntryRow(
          vlcCode: code,
          vlcCodeUploader: pick.vlcCodeUploader,
          iShift: 'M',
          vlcName: pick.vlcName,
        ),
      );
    }
    state = state.copyWith(rows: rows, clearMessage: true);
    return true;
  }

  String? _validate() {
    if (!state.entryAllowed) {
      return 'DCS entry time window has expired';
    }
    final date = state.selectedDate ?? '';
    if (date.isEmpty) return 'Please select date first';
    if (state.limits.todayOnly) {
      final today = AppDateUtils.toApiDate(DateTime.now());
      if (date != today) return 'Only today\'s date can be saved';
    }
    if (state.rows.isEmpty) return 'No data to save';

    for (final item in state.rows) {
      final fat = double.tryParse(item.fat);
      if (fat != null && fat != 0) {
        if (fat < state.limits.fatMin || fat > state.limits.fatMax) {
          return 'FAT for ${item.vlcCodeUploader} (${item.iShift}) must be '
              'between ${state.limits.fatMin} and ${state.limits.fatMax}';
        }
      }
      final snf = double.tryParse(item.snf);
      if (snf != null && snf != 0) {
        if (snf < state.limits.snfMin || snf > state.limits.snfMax) {
          return 'SNF for ${item.vlcCodeUploader} (${item.iShift}) must be '
              'between ${state.limits.snfMin} and ${state.limits.snfMax}';
        }
      }
      final qty = double.tryParse(item.qty) ?? 0;
      if (qty > 0 && (item.fat.trim().isEmpty || item.snf.trim().isEmpty)) {
        return 'Please enter FAT and SNF for ${item.vlcCodeUploader} '
            '(${item.iShift})';
      }
    }

    final filled = state.rows.where(
      (r) =>
          r.qty.trim().isNotEmpty &&
          r.fat.trim().isNotEmpty &&
          r.snf.trim().isNotEmpty,
    );
    if (filled.isEmpty) {
      return 'Please enter Qty, FAT and SNF for at least one DCS';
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
    final mcc = _ref.read(prefsServiceProvider).mccCode;
    final arr = state.rows
        .where(
          (r) =>
              r.qty.trim().isNotEmpty &&
              r.fat.trim().isNotEmpty &&
              r.snf.trim().isNotEmpty,
        )
        .map(
          (r) => {
            'VLC_Code': r.vlcCode,
            'IShift': r.iShift,
            'Qty': r.qty.trim(),
            'FAT': r.fat.trim(),
            'SNF': r.snf.trim(),
          },
        )
        .toList();

    final saveError = await _repo.saveDcsMobileData(
      mccCode: mcc,
      iDate: state.selectedDate!,
      arrDcs: arr,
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

class BmcCollectionState {
  const BmcCollectionState({
    this.isLoading = true,
    this.isBusy = false,
    this.isLoadingTrip = false,
    this.selectedDate,
    this.routes = const [],
    this.routeCode = '',
    this.tankerNo = '',
    this.tripNo = '',
    this.qty = '',
    this.fat = '',
    this.snf = '',
    this.fatKg = '',
    this.snfKg = '',
    this.temp = '',
    this.message,
    this.isError = false,
    this.saved = false,
  });

  final bool isLoading;
  final bool isBusy;
  final bool isLoadingTrip;
  final String? selectedDate;
  final List<BmcRouteItem> routes;
  final String routeCode;
  final String tankerNo;
  final String tripNo;
  final String qty;
  final String fat;
  final String snf;
  final String fatKg;
  final String snfKg;
  final String temp;
  final String? message;
  final bool isError;
  final bool saved;

  BmcCollectionState copyWith({
    bool? isLoading,
    bool? isBusy,
    bool? isLoadingTrip,
    String? selectedDate,
    List<BmcRouteItem>? routes,
    String? routeCode,
    String? tankerNo,
    String? tripNo,
    String? qty,
    String? fat,
    String? snf,
    String? fatKg,
    String? snfKg,
    String? temp,
    String? message,
    bool? isError,
    bool? saved,
    bool clearMessage = false,
  }) {
    return BmcCollectionState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      isLoadingTrip: isLoadingTrip ?? this.isLoadingTrip,
      selectedDate: selectedDate ?? this.selectedDate,
      routes: routes ?? this.routes,
      routeCode: routeCode ?? this.routeCode,
      tankerNo: tankerNo ?? this.tankerNo,
      tripNo: tripNo ?? this.tripNo,
      qty: qty ?? this.qty,
      fat: fat ?? this.fat,
      snf: snf ?? this.snf,
      fatKg: fatKg ?? this.fatKg,
      snfKg: snfKg ?? this.snfKg,
      temp: temp ?? this.temp,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      saved: saved ?? this.saved,
    );
  }
}

final bmcCollectionControllerProvider =
    StateNotifierProvider.autoDispose<
      BmcCollectionController,
      BmcCollectionState
    >((ref) {
      return BmcCollectionController(ref);
    });

class BmcCollectionController extends StateNotifier<BmcCollectionState> {
  BmcCollectionController(this._ref) : super(const BmcCollectionState()) {
    bootstrap();
  }

  final Ref _ref;

  CollectionEntryRepository get _repo =>
      _ref.read(collectionEntryRepositoryProvider);

  Future<void> bootstrap() async {
    state = state.copyWith(
      isLoading: true,
      selectedDate: AppDateUtils.toApiDate(DateTime.now()),
      clearMessage: true,
    );
    try {
      final mcc = _ref.read(prefsServiceProvider).mccCode;
      final routes = await _repo.getBmcBulkRoutes(mccCode: mcc);
      state = state.copyWith(isLoading: false, routes: routes);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  void setDate(DateTime date) {
    state = state.copyWith(
      selectedDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    _maybeLoadTrip();
  }

  void selectRoute(String? code) {
    if (code == null) return;
    final match = state.routes.where((r) => r.code == code).firstOrNull;
    final tanker = match?.tankerName;
    state = state.copyWith(
      routeCode: code,
      tankerNo: (tanker == null || tanker.isEmpty) ? 'N/A' : tanker,
      clearMessage: true,
    );
    _maybeLoadTrip();
  }

  void updateField({
    String? tankerNo,
    String? tripNo,
    String? qty,
    String? fat,
    String? snf,
    String? temp,
  }) {
    var next = state.copyWith(
      tankerNo: tankerNo,
      tripNo: tripNo,
      qty: qty,
      fat: fat,
      snf: snf,
      temp: temp,
      clearMessage: true,
    );
    final q = double.tryParse(next.qty);
    final f = double.tryParse(next.fat);
    final s = double.tryParse(next.snf);
    if (q != null && f != null) {
      next = next.copyWith(fatKg: (q * f / 100).toString());
    }
    if (q != null && s != null) {
      next = next.copyWith(snfKg: (q * s / 100).toString());
    }
    state = next;
    if (tripNo != null) _maybeLoadTrip();
  }

  Future<void> _maybeLoadTrip() async {
    final date = state.selectedDate ?? '';
    if (state.routeCode.isEmpty ||
        date.isEmpty ||
        state.tripNo.trim().isEmpty) {
      return;
    }
    state = state.copyWith(isLoadingTrip: true, clearMessage: true);
    try {
      final mcc = _ref.read(prefsServiceProvider).mccCode;
      final row = await _repo.getBmcTripData(
        mccCode: mcc,
        routeCode: state.routeCode,
        iDate: date,
        tripNo: state.tripNo.trim(),
      );
      if (row == null) {
        state = state.copyWith(isLoadingTrip: false);
        return;
      }
      state = state.copyWith(
        isLoadingTrip: false,
        qty: row.qty ?? state.qty,
        fat: row.fat ?? state.fat,
        snf: row.snf ?? state.snf,
        fatKg: row.fatKg ?? state.fatKg,
        snfKg: row.snfKg ?? state.snfKg,
        temp: row.temp ?? state.temp,
        tankerNo: row.vehicleNo?.isNotEmpty == true
            ? row.vehicleNo!
            : state.tankerNo,
      );
    } catch (_) {
      state = state.copyWith(isLoadingTrip: false);
    }
  }

  String? _validate() {
    if ((state.selectedDate ?? '').isEmpty) return 'Please select date';
    if (state.routeCode.isEmpty) return 'Please select route';
    if (state.tankerNo.trim().isEmpty) return 'Please enter tanker no.';
    if (state.tripNo.trim().isEmpty) return 'Please enter trip no.';
    if (state.qty.trim().isEmpty) return 'Please enter qty';
    if (state.fat.trim().isEmpty) return 'Please enter FAT%';
    if (state.snf.trim().isEmpty) return 'Please enter SNF%';
    if (state.fatKg.trim().isEmpty) return 'FAT KG cannot be blank';
    if (state.snfKg.trim().isEmpty) return 'SNF KG cannot be blank';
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
    final error = _validate();
    if (error != null) {
      state = state.copyWith(message: error, isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    final mcc = _ref.read(prefsServiceProvider).mccCode;
    final saveError = await _repo.saveBmcTrip(
      mccCode: mcc,
      iDate: state.selectedDate!,
      routeCode: state.routeCode,
      vehicleNo: state.tankerNo.trim(),
      tripNo: state.tripNo.trim(),
      qty: state.qty.trim(),
      fatKg: state.fatKg.trim(),
      snfKg: state.snfKg.trim(),
      fat: state.fat.trim(),
      snf: state.snf.trim(),
      temp: state.temp.trim(),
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
      tripNo: '',
      qty: '',
      fat: '',
      snf: '',
      fatKg: '',
      snfKg: '',
      temp: '',
    );
  }
}
