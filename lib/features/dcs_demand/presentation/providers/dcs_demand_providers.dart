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

class ProductDemandItem {
  ProductDemandItem({
    required this.itemData,
    this.qty = '',
    this.amount = 0.0,
  });

  final DcsAddDemandDataItem itemData;
  String qty;
  double amount;
}

class DcsDemandFormState {
  const DcsDemandFormState({
    this.isLoading = true,
    this.isBusy = false,
    this.date = '',
    this.searchQuery = '',
    this.fullList = const [],
    this.displayList = const [],
    this.totalItems = 0,
    this.totalAmount = 0.0,
    this.isReadOnly = false,
    this.message,
    this.isError = false,
    this.saved = false,
  });

  final bool isLoading;
  final bool isBusy;
  final String date;
  final String searchQuery;
  final List<ProductDemandItem> fullList;
  final List<ProductDemandItem> displayList;
  final int totalItems;
  final double totalAmount;
  final bool isReadOnly;
  final String? message;
  final bool isError;
  final bool saved;

  DcsDemandFormState copyWith({
    bool? isLoading,
    bool? isBusy,
    String? date,
    String? searchQuery,
    List<ProductDemandItem>? fullList,
    List<ProductDemandItem>? displayList,
    int? totalItems,
    double? totalAmount,
    bool? isReadOnly,
    String? message,
    bool? isError,
    bool? saved,
    bool clearMessage = false,
  }) {
    return DcsDemandFormState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      date: date ?? this.date,
      searchQuery: searchQuery ?? this.searchQuery,
      fullList: fullList ?? this.fullList,
      displayList: displayList ?? this.displayList,
      totalItems: totalItems ?? this.totalItems,
      totalAmount: totalAmount ?? this.totalAmount,
      isReadOnly: isReadOnly ?? this.isReadOnly,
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
    bootstrap();
  }

  final Ref _ref;
  final DcsDemandFormArgs args;

  DcsDemandRepository get _repo => _ref.read(dcsDemandRepositoryProvider);

  Future<void> bootstrap() async {
    final now = DateTime.now();
    final formattedDate = DateFormat('dd-MMM-yyyy', 'en').format(now);
    final readOnly = args.status == '1';
    state = state.copyWith(
      isLoading: true,
      date: formattedDate,
      isReadOnly: readOnly,
      clearMessage: true,
    );
    await loadAddDemandData(formattedDate);
  }

  Future<void> loadAddDemandData(String dateStr) async {
    state = state.copyWith(isLoading: true, date: dateStr, clearMessage: true);
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final rawItems = await _repo.getDcsAddDemandData(
        vendorCode: prefs.vendorCode,
        date: dateStr,
      );

      final fullList = <ProductDemandItem>[];
      for (final item in rawItems) {
        final initialQty = double.tryParse('${item.qty}');
        String qtyStr = '';
        if (initialQty != null && initialQty > 0.0) {
          if (initialQty % 1.0 == 0.0) {
            qtyStr = initialQty.toInt().toString();
          } else {
            qtyStr = initialQty.toString();
          }
        }

        final r = double.tryParse('${item.rate}') ?? 0.0;
        final q = double.tryParse(qtyStr) ?? 0.0;
        final calcAmount = (q > 0.0 && r > 0.0)
            ? q * r
            : (double.tryParse('${item.amount}') ?? 0.0);

        fullList.add(
          ProductDemandItem(
            itemData: item,
            qty: qtyStr,
            amount: calcAmount,
          ),
        );
      }

      final filtered = _filterItems(fullList, state.searchQuery);
      final totals = _calculateSummary(fullList);

      state = state.copyWith(
        isLoading: false,
        fullList: fullList,
        displayList: filtered,
        totalItems: totals.count,
        totalAmount: totals.amount,
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        fullList: const [],
        displayList: const [],
        totalItems: 0,
        totalAmount: 0.0,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> setDate(DateTime selectedDate) async {
    final formattedDate = DateFormat('dd-MMM-yyyy', 'en').format(selectedDate);
    await loadAddDemandData(formattedDate);
  }

  void updateSearchQuery(String query) {
    final filtered = _filterItems(state.fullList, query);
    state = state.copyWith(
      searchQuery: query,
      displayList: filtered,
      clearMessage: true,
    );
  }

  void updateQuantity(String itemCode, String newQty) {
    final inputStr = newQty.trim();
    final updatedFullList = state.fullList.map((item) {
      if (item.itemData.itemCode == itemCode) {
        final q = double.tryParse(inputStr) ?? 0.0;
        final r = double.tryParse('${item.itemData.rate}') ?? 0.0;
        final amt = (q > 0.0 && r > 0.0) ? q * r : 0.0;
        return ProductDemandItem(
          itemData: item.itemData,
          qty: inputStr,
          amount: amt,
        );
      }
      return item;
    }).toList();

    final filtered = _filterItems(updatedFullList, state.searchQuery);
    final totals = _calculateSummary(updatedFullList);

    state = state.copyWith(
      fullList: updatedFullList,
      displayList: filtered,
      totalItems: totals.count,
      totalAmount: totals.amount,
      clearMessage: true,
    );
  }

  List<ProductDemandItem> _filterItems(
    List<ProductDemandItem> items,
    String query,
  ) {
    if (query.trim().isEmpty) return items;
    final q = query.toLowerCase().trim();
    return items.where((item) {
      final name = (item.itemData.itemDesc ?? '').toLowerCase();
      final code = (item.itemData.itemCode ?? '').toLowerCase();
      return name.contains(q) || code.contains(q);
    }).toList();
  }

  ({int count, double amount}) _calculateSummary(
    List<ProductDemandItem> items,
  ) {
    var count = 0;
    var totalAmount = 0.0;
    for (final item in items) {
      final q = double.tryParse(item.qty.trim()) ?? 0.0;
      if (q > 0.0) {
        count++;
        totalAmount += item.amount;
      }
    }
    return (count: count, amount: totalAmount);
  }

  Future<void> save() async {
    if (state.isReadOnly) return;

    final selectedDemands = state.fullList.where((item) {
      final q = double.tryParse(item.qty.trim()) ?? 0.0;
      final r = double.tryParse('${item.itemData.rate}') ?? 0.0;
      final status = int.tryParse('${item.itemData.status}') ?? 0;
      final amt = item.amount;
      return q > 0.0 && r > 0.0 && amt > 0.0 && status == 0;
    }).toList();

    if (selectedDemands.isEmpty) {
      state = state.copyWith(
        message:
            'Please enter quantity for at least one item with valid rate and amount',
        isError: true,
      );
      return;
    }

    final invalidItem = selectedDemands.where((item) {
      final r = double.tryParse('${item.itemData.rate}') ?? 0.0;
      final q = double.tryParse(item.qty.trim()) ?? 0.0;
      final amt = item.amount;
      return r <= 0.0 || q <= 0.0 || amt <= 0.0;
    }).firstOrNull;

    if (invalidItem != null) {
      final name =
          invalidItem.itemData.itemDesc ??
          invalidItem.itemData.itemCode ??
          'selected item';
      state = state.copyWith(
        message: 'Rate and amount for $name must be greater than zero',
        isError: true,
      );
      return;
    }

    state = state.copyWith(isBusy: true, clearMessage: true);

    final jsonArray = <Map<String, dynamic>>[];
    for (final item in selectedDemands) {
      final itemCode = item.itemData.itemCode ?? '';
      final uomCode = item.itemData.uom ?? '';
      final q = double.tryParse(item.qty.trim()) ?? 0.0;
      final r = double.tryParse('${item.itemData.rate}') ?? 0.0;
      final priceCodeVal = int.tryParse('${item.itemData.priceCode}') ?? 0;
      final demandPkIdVal = int.tryParse('${item.itemData.demandPKId}') ?? 0;

      jsonArray.add({
        'DemandPK_Id': demandPkIdVal > 0 ? demandPkIdVal : null,
        'ItemCode': itemCode,
        'Qty': q,
        'UOM': uomCode,
        'Rate': r,
        'PriceCode': priceCodeVal,
        'Amount': item.amount,
      });
    }

    final prefs = _ref.read(prefsServiceProvider);
    final errorMsg = await _repo.saveDcsAddDemandData(
      vendorCode: prefs.vendorCode,
      date: state.date,
      jsonData: jsonArray,
    );

    if (errorMsg != null) {
      state = state.copyWith(isBusy: false, message: errorMsg, isError: true);
      return;
    }

    state = state.copyWith(
      isBusy: false,
      message: 'Demand Saved Successfully',
      isError: false,
    );

    // Refresh GET API to update saved demand status and PK_Ids
    await loadAddDemandData(state.date);
  }
}
