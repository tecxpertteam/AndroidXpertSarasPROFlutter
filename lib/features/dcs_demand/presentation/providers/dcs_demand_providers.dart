import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/dcs_demand_remote_datasource.dart';
import '../../data/models/dcs_demand_models.dart';
import '../../data/repositories/dcs_demand_repository_impl.dart';
import '../../domain/repositories/dcs_demand_repository.dart';

final dcsDemandRemoteDataSourceProvider = Provider<DcsDemandRemoteDataSource>((
  ref,
) {
  return DcsDemandRemoteDataSourceImpl(
    client: ref.watch(dioClientProvider),
    prefs: ref.watch(prefsServiceProvider),
  );
});

final dcsDemandRepositoryProvider = Provider<DcsDemandRepository>((ref) {
  return DcsDemandRepositoryImpl(
    remote: ref.watch(dcsDemandRemoteDataSourceProvider),
    cache: ref.watch(jsonCacheStoreProvider),
  );
});

String _priceApiDate(String apiDate) {
  final parsed = AppDateUtils.tryParseApi(apiDate);
  if (parsed == null) return apiDate.replaceAll('-', '/');
  return DateFormat('dd/MMM/yyyy', 'en').format(parsed);
}

class DcsDemandListState {
  const DcsDemandListState({
    this.isLoading = true,
    this.isBusy = false,
    this.fromDate,
    this.toDate,
    this.rows = const [],
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final bool isBusy;
  final String? fromDate;
  final String? toDate;
  final List<DcsDemandRow> rows;
  final String? message;
  final bool isError;

  DcsDemandListState copyWith({
    bool? isLoading,
    bool? isBusy,
    String? fromDate,
    String? toDate,
    List<DcsDemandRow>? rows,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return DcsDemandListState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      rows: rows ?? this.rows,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final dcsDemandListControllerProvider =
    StateNotifierProvider.autoDispose<
      DcsDemandListController,
      DcsDemandListState
    >((ref) {
      return DcsDemandListController(ref);
    });

class DcsDemandListController extends StateNotifier<DcsDemandListState> {
  DcsDemandListController(this._ref) : super(const DcsDemandListState()) {
    bootstrap();
  }

  final Ref _ref;

  DcsDemandRepository get _repo => _ref.read(dcsDemandRepositoryProvider);

  Future<void> bootstrap() async {
    final today = AppDateUtils.toApiDate(DateTime.now());
    final yesterday = AppDateUtils.toApiDate(
      DateTime.now().subtract(const Duration(days: 1)),
    );
    state = state.copyWith(
      isLoading: true,
      fromDate: yesterday,
      toDate: today,
      clearMessage: true,
    );
    await loadReport();
  }

  Future<void> setFromDate(DateTime date) async {
    state = state.copyWith(
      fromDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await loadReport();
  }

  Future<void> setToDate(DateTime date) async {
    state = state.copyWith(
      toDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await loadReport();
  }

  Future<void> loadReport() async {
    final from = state.fromDate ?? '';
    final to = state.toDate ?? '';
    if (from.isEmpty || to.isEmpty) {
      state = state.copyWith(
        message: 'Please select from and to date',
        isError: true,
      );
      return;
    }
    state = state.copyWith(isBusy: true, isLoading: false, clearMessage: true);
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final rows = await _repo.getDemandReport(
        vendorCode: prefs.vendorCode,
        fromDate: from,
        toDate: to,
      );
      state = state.copyWith(isBusy: false, isLoading: false, rows: rows);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        isLoading: false,
        rows: const [],
        message: failure.message,
        isError: true,
      );
    }
  }
}

class DcsApprovedDemandState {
  const DcsApprovedDemandState({
    this.isLoading = true,
    this.isBusy = false,
    this.fromDate,
    this.toDate,
    this.rows = const [],
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final bool isBusy;
  final String? fromDate;
  final String? toDate;
  final List<DcsApprovedDemandRow> rows;
  final String? message;
  final bool isError;

  DcsApprovedDemandState copyWith({
    bool? isLoading,
    bool? isBusy,
    String? fromDate,
    String? toDate,
    List<DcsApprovedDemandRow>? rows,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return DcsApprovedDemandState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      rows: rows ?? this.rows,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final dcsApprovedDemandControllerProvider =
    StateNotifierProvider.autoDispose<
      DcsApprovedDemandController,
      DcsApprovedDemandState
    >((ref) {
      return DcsApprovedDemandController(ref);
    });

class DcsApprovedDemandController
    extends StateNotifier<DcsApprovedDemandState> {
  DcsApprovedDemandController(this._ref)
    : super(const DcsApprovedDemandState()) {
    bootstrap();
  }

  final Ref _ref;

  DcsDemandRepository get _repo => _ref.read(dcsDemandRepositoryProvider);

  Future<void> bootstrap() async {
    final today = AppDateUtils.toApiDate(DateTime.now());
    final yesterday = AppDateUtils.toApiDate(
      DateTime.now().subtract(const Duration(days: 1)),
    );
    state = state.copyWith(
      isLoading: true,
      fromDate: yesterday,
      toDate: today,
      clearMessage: true,
    );
    await loadReport();
  }

  Future<void> setFromDate(DateTime date) async {
    state = state.copyWith(
      fromDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await loadReport();
  }

  Future<void> setToDate(DateTime date) async {
    state = state.copyWith(
      toDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await loadReport();
  }

  Future<void> loadReport() async {
    final from = state.fromDate ?? '';
    final to = state.toDate ?? '';
    if (from.isEmpty || to.isEmpty) {
      state = state.copyWith(
        message: 'Please select from and to date',
        isError: true,
      );
      return;
    }
    state = state.copyWith(isBusy: true, isLoading: false, clearMessage: true);
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final rows = await _repo.getApprovedReport(
        vendorCode: prefs.vendorCode,
        fromDate: from,
        toDate: to,
      );
      state = state.copyWith(isBusy: false, isLoading: false, rows: rows);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        isLoading: false,
        rows: const [],
        message: failure.message,
        isError: true,
      );
    }
  }
}

class DcsDemandFormArgs {
  const DcsDemandFormArgs({
    this.status = '',
    this.itemCode = '',
    this.rate = '',
    this.qty = '',
    this.amt = '',
    this.uom = '',
    this.priceCode = '',
    this.pkId = '',
  });

  final String status;
  final String itemCode;
  final String rate;
  final String qty;
  final String amt;
  final String uom;
  final String priceCode;
  final String pkId;

  bool get isEdit => status.isNotEmpty;

  bool get isLocked => status == '1';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DcsDemandFormArgs &&
          status == other.status &&
          itemCode == other.itemCode &&
          rate == other.rate &&
          qty == other.qty &&
          amt == other.amt &&
          uom == other.uom &&
          priceCode == other.priceCode &&
          pkId == other.pkId;

  @override
  int get hashCode =>
      Object.hash(status, itemCode, rate, qty, amt, uom, priceCode, pkId);
}

class DcsDemandFormState {
  const DcsDemandFormState({
    this.isLoading = true,
    this.isBusy = false,
    this.items = const [],
    this.selectedItemCode = '',
    this.uom = '',
    this.priceCode = '',
    this.date,
    this.rate = '',
    this.qty = '',
    this.amount = '',
    this.fieldsLocked = false,
    this.message,
    this.isError = false,
    this.saved = false,
  });

  final bool isLoading;
  final bool isBusy;
  final List<DemandItemCode> items;
  final String selectedItemCode;
  final String uom;
  final String priceCode;
  final String? date;
  final String rate;
  final String qty;
  final String amount;
  final bool fieldsLocked;
  final String? message;
  final bool isError;
  final bool saved;

  DcsDemandFormState copyWith({
    bool? isLoading,
    bool? isBusy,
    List<DemandItemCode>? items,
    String? selectedItemCode,
    String? uom,
    String? priceCode,
    String? date,
    String? rate,
    String? qty,
    String? amount,
    bool? fieldsLocked,
    String? message,
    bool? isError,
    bool? saved,
    bool clearMessage = false,
  }) {
    return DcsDemandFormState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      items: items ?? this.items,
      selectedItemCode: selectedItemCode ?? this.selectedItemCode,
      uom: uom ?? this.uom,
      priceCode: priceCode ?? this.priceCode,
      date: date ?? this.date,
      rate: rate ?? this.rate,
      qty: qty ?? this.qty,
      amount: amount ?? this.amount,
      fieldsLocked: fieldsLocked ?? this.fieldsLocked,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      saved: saved ?? this.saved,
    );
  }
}

final dcsDemandFormControllerProvider = StateNotifierProvider.autoDispose
    .family<DcsDemandFormController, DcsDemandFormState, DcsDemandFormArgs>((
      ref,
      args,
    ) {
      return DcsDemandFormController(ref, args);
    });

class DcsDemandFormController extends StateNotifier<DcsDemandFormState> {
  DcsDemandFormController(this._ref, this.args)
    : super(const DcsDemandFormState()) {
    load();
  }

  final Ref _ref;
  final DcsDemandFormArgs args;

  DcsDemandRepository get _repo => _ref.read(dcsDemandRepositoryProvider);

  Future<void> load() async {
    final today = AppDateUtils.toApiDate(DateTime.now());
    state = state.copyWith(isLoading: true, date: today, clearMessage: true);
    try {
      final items = await _repo.getItemCodes();
      if (args.isEdit) {
        state = state.copyWith(
          isLoading: false,
          items: items,
          selectedItemCode: args.itemCode,
          uom: args.uom,
          priceCode: args.priceCode,
          rate: args.rate,
          qty: args.qty,
          amount: args.amt,
          fieldsLocked: args.isLocked,
        );
      } else {
        state = state.copyWith(isLoading: false, items: items);
      }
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
    if (state.fieldsLocked) return;
    state = state.copyWith(
      date: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    if (state.selectedItemCode.isNotEmpty) {
      await fetchPrice();
    }
  }

  Future<void> selectItem(String? code) async {
    if (code == null || state.fieldsLocked) return;
    final match = state.items.where((i) => i.item == code).firstOrNull;
    state = state.copyWith(
      selectedItemCode: code,
      uom: match?.uomCode ?? '',
      rate: '',
      amount: '',
      qty: '',
      priceCode: '',
      clearMessage: true,
    );
    await fetchPrice();
  }

  void setQty(String qty) {
    if (state.fieldsLocked) return;
    final rate = double.tryParse(state.rate);
    final q = double.tryParse(qty);
    final amount = (rate != null && q != null)
        ? (q * rate).toStringAsFixed(2)
        : state.amount;
    state = state.copyWith(qty: qty, amount: amount, clearMessage: true);
  }

  Future<void> fetchPrice() async {
    final date = state.date ?? '';
    final item = state.selectedItemCode;
    final uom = state.uom;
    if (date.isEmpty || item.isEmpty || uom.isEmpty) return;

    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final price = await _repo.getItemPrice(
        date: _priceApiDate(date),
        itemCode: item,
        itemUom: uom,
      );
      if (price == null) {
        state = state.copyWith(
          isBusy: false,
          rate: '',
          priceCode: '',
          message: 'Price not found',
          isError: true,
        );
        return;
      }
      final rateVal = double.tryParse('${price.rate}') ?? 0;
      final rate = rateVal.toStringAsFixed(2);
      final q = double.tryParse(state.qty);
      final amount = q != null
          ? (q * rateVal).toStringAsFixed(2)
          : state.amount;
      state = state.copyWith(
        isBusy: false,
        rate: rate,
        priceCode: '${price.pkId ?? ''}',
        amount: amount,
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

  String? _validate() {
    if (state.selectedItemCode.isEmpty) return 'Please select Item Code';
    if (state.qty.trim().isEmpty) return 'Please enter quantity';
    if (state.priceCode.isEmpty) return 'Price not loaded yet';
    return null;
  }

  Future<void> save() async {
    if (state.fieldsLocked) return;
    final error = _validate();
    if (error != null) {
      state = state.copyWith(message: error, isError: true);
      return;
    }
    final qty = double.tryParse(state.qty);
    final rate = double.tryParse(state.rate);
    final amount = double.tryParse(state.amount);
    final priceCode = int.tryParse(state.priceCode);
    if (qty == null || rate == null || amount == null || priceCode == null) {
      state = state.copyWith(
        message: 'Invalid quantity, rate or price',
        isError: true,
      );
      return;
    }

    state = state.copyWith(isBusy: true, clearMessage: true);
    final prefs = _ref.read(prefsServiceProvider);
    final saveError = await _repo.saveDemand(
      vendorCode: prefs.vendorCode,
      pkId: args.isEdit ? args.pkId : '',
      row: {
        'ItemCode': state.selectedItemCode,
        'UOM': state.uom,
        'Qty': qty,
        'Rate': rate,
        'Amount': amount,
        'PriceCode': priceCode,
      },
    );
    if (saveError != null) {
      state = state.copyWith(isBusy: false, message: saveError, isError: true);
      return;
    }
    state = state.copyWith(
      isBusy: false,
      saved: true,
      message: 'Demand Saved Successfully',
      isError: false,
      selectedItemCode: '',
      uom: '',
      priceCode: '',
      rate: '',
      qty: '',
      amount: '',
    );
  }
}
