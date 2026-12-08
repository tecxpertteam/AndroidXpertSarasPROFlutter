import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/approved_dbt_remote_datasource.dart';
import '../../data/models/approved_dbt_models.dart';
import '../../data/repositories/approved_dbt_repository_impl.dart';
import '../../domain/repositories/approved_dbt_repository.dart';
import 'dbt_photo_providers.dart';

final approvedDbtRemoteDataSourceProvider =
    Provider<ApprovedDbtRemoteDataSource>((ref) {
      return ApprovedDbtRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final approvedDbtRepositoryProvider = Provider<ApprovedDbtRepository>((ref) {
  return ApprovedDbtRepositoryImpl(
    ref.watch(approvedDbtRemoteDataSourceProvider),
  );
});

class ApprovedDbtArgs {
  const ApprovedDbtArgs({
    required this.isFrom,
    required this.vlcCode,
    required this.vlcName,
    required this.mccCode,
  });

  /// "1" = submit/edit bulk; "0" = approve (read-only qty).
  final String isFrom;
  final String vlcCode;
  final String vlcName;
  final String mccCode;

  bool get isSubmitMode => isFrom == '1';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApprovedDbtArgs &&
          isFrom == other.isFrom &&
          vlcCode == other.vlcCode &&
          vlcName == other.vlcName &&
          mccCode == other.mccCode;

  @override
  int get hashCode => Object.hash(isFrom, vlcCode, vlcName, mccCode);
}

class ApprovedDbtState {
  const ApprovedDbtState({
    this.farmers = const [],
    this.filtered = const [],
    this.query = '',
    this.fromDate,
    this.toDate,
    this.billedQty = '0',
    this.pkId = '',
    this.actionsLocked = false,
    this.summaryFarmers = '0',
    this.summaryQty = '0',
    this.summaryAmount = '0',
    this.isBusy = false,
    this.message,
    this.isError = false,
    this.needsPurchasePhoto = false,
  });

  final List<BulkFarmerItem> farmers;
  final List<BulkFarmerItem> filtered;
  final String query;
  final String? fromDate;
  final String? toDate;
  final String billedQty;
  final String pkId;
  final bool actionsLocked;
  final String summaryFarmers;
  final String summaryQty;
  final String summaryAmount;
  final bool isBusy;
  final String? message;
  final bool isError;
  final bool needsPurchasePhoto;

  ApprovedDbtState copyWith({
    List<BulkFarmerItem>? farmers,
    List<BulkFarmerItem>? filtered,
    String? query,
    String? fromDate,
    String? toDate,
    String? billedQty,
    String? pkId,
    bool? actionsLocked,
    String? summaryFarmers,
    String? summaryQty,
    String? summaryAmount,
    bool? isBusy,
    String? message,
    bool? isError,
    bool? needsPurchasePhoto,
    bool clearMessage = false,
    bool clearToDate = false,
  }) {
    return ApprovedDbtState(
      farmers: farmers ?? this.farmers,
      filtered: filtered ?? this.filtered,
      query: query ?? this.query,
      fromDate: fromDate ?? this.fromDate,
      toDate: clearToDate ? null : (toDate ?? this.toDate),
      billedQty: billedQty ?? this.billedQty,
      pkId: pkId ?? this.pkId,
      actionsLocked: actionsLocked ?? this.actionsLocked,
      summaryFarmers: summaryFarmers ?? this.summaryFarmers,
      summaryQty: summaryQty ?? this.summaryQty,
      summaryAmount: summaryAmount ?? this.summaryAmount,
      isBusy: isBusy ?? this.isBusy,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      needsPurchasePhoto: needsPurchasePhoto ?? this.needsPurchasePhoto,
    );
  }
}

final approvedDbtControllerProvider = StateNotifierProvider.autoDispose
    .family<ApprovedDbtController, ApprovedDbtState, ApprovedDbtArgs>((
      ref,
      args,
    ) {
      return ApprovedDbtController(ref, args);
    });

class ApprovedDbtController extends StateNotifier<ApprovedDbtState> {
  ApprovedDbtController(this._ref, this.args) : super(const ApprovedDbtState());

  final Ref _ref;
  final ApprovedDbtArgs args;

  ApprovedDbtRepository get _repo => _ref.read(approvedDbtRepositoryProvider);

  Future<void> selectFromDate(DateTime date) async {
    final from = AppDateUtils.toApiDate(date);
    state = state.copyWith(
      fromDate: from,
      clearToDate: true,
      farmers: const [],
      filtered: const [],
      billedQty: '0',
      pkId: '',
      actionsLocked: false,
      summaryFarmers: '0',
      summaryQty: '0',
      summaryAmount: '0',
      clearMessage: true,
      isBusy: true,
    );

    // Native ApprovedDbtEntry: To Date comes from payment cycle and stays set
    // unless that call itself has no cycle. Later billed/bulk errors must not
    // wipe it back to "select date".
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
      final billed = await _repo.getBilledQty(
        mccCode: args.mccCode,
        vlcCode: args.vlcCode,
        fromDate: from,
        toDate: toDate,
      );
      state = state.copyWith(
        billedQty: billed.billedQty,
        actionsLocked: billed.locked,
        pkId: billed.pkId,
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        billedQty: '0',
        pkId: '',
        actionsLocked: false,
        message: failure.message,
        isError: true,
      );
    }

    try {
      final farmers = await _repo.getBulkFarmers(
        mccCode: args.mccCode,
        vlcCode: args.vlcCode,
        fromDate: from,
      );
      state = state.copyWith(farmers: farmers, filtered: farmers);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        farmers: const [],
        filtered: const [],
        message: failure.message,
        isError: true,
      );
    }

    await _refreshSummary(from, toDate);
    state = state.copyWith(isBusy: false);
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

  void search(String query) {
    final q = query.trim();
    if (q.isEmpty) {
      state = state.copyWith(query: '', filtered: state.farmers);
      return;
    }
    final lower = q.toLowerCase();
    final filtered = state.farmers.where((f) {
      final name = f.mpName ?? '';
      final code = f.mpCodeVlcUploader ?? '';
      final father = f.fatherName ?? '';
      return name.toLowerCase().contains(lower) ||
          code.toLowerCase().contains(lower) ||
          father.toLowerCase().contains(lower);
    }).toList();
    state = state.copyWith(query: q, filtered: filtered);
  }

  void updateQty(BulkFarmerItem item, String qty) {
    final updated = state.farmers.map((f) {
      if (f.mpCodeVlcUploader == item.mpCodeVlcUploader) {
        return f.copyWith(qty: qty);
      }
      return f;
    }).toList();
    final filtered = state.query.isEmpty
        ? updated
        : updated.where((f) {
            final lower = state.query.toLowerCase();
            return (f.mpName ?? '').toLowerCase().contains(lower) ||
                (f.mpCodeVlcUploader ?? '').toLowerCase().contains(lower) ||
                (f.fatherName ?? '').toLowerCase().contains(lower);
          }).toList();
    state = state.copyWith(farmers: updated, filtered: filtered);
  }

  String? _validateQtys() {
    for (final item in state.farmers) {
      final editQty = double.tryParse(item.qty ?? '') ?? 0;
      final actualQty = double.tryParse(item.actualQty ?? '') ?? 0;
      if (actualQty > 0 && editQty > actualQty) {
        return 'You cannot save value more than actual qty';
      }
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

  Future<void> submit() async {
    if (state.fromDate == null || state.toDate == null) {
      state = state.copyWith(message: 'Please select from date', isError: true);
      return;
    }
    final qtyError = _validateQtys();
    if (qtyError != null) {
      state = state.copyWith(message: qtyError, isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final error = await _repo.saveBulk(
        vlcCode: args.vlcCode,
        mccCode: args.mccCode,
        fromDate: state.fromDate!,
        toDate: state.toDate!,
        farmers: state.farmers,
      );
      if (error != null) {
        if (error == DbtPhotoMessages.purchaseRegisterRequired) {
          state = state.copyWith(
            isBusy: false,
            needsPurchasePhoto: true,
            clearMessage: true,
            isError: false,
          );
          return;
        }
        state = state.copyWith(isBusy: false, message: error, isError: true);
        return;
      }
      state = state.copyWith(isBusy: false, message: 'Success', isError: false);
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

  Future<void> approve() async {
    if (state.fromDate == null || state.toDate == null) {
      state = state.copyWith(message: 'Please select from date', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final loc = await _location();
      final error = await _repo.dayWiseApprove(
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
        message: 'Approved successfully',
        isError: false,
        actionsLocked: true,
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
