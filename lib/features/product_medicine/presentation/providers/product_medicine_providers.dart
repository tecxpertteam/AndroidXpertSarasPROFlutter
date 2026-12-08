import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../farmer_collection_report/data/models/farmer_collection_models.dart';
import '../../data/datasources/product_medicine_remote_datasource.dart';
import '../../data/models/product_medicine_models.dart';
import '../../data/repositories/product_medicine_repository_impl.dart';
import '../../domain/repositories/product_medicine_repository.dart';
import '../../domain/sale_request_kind.dart';

final productMedicineRemoteDataSourceProvider =
    Provider.family<ProductMedicineRemoteDataSource, SaleRequestKind>((
      ref,
      kind,
    ) {
      return ProductMedicineRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
        kind: kind,
      );
    });

final productMedicineRepositoryProvider =
    Provider.family<ProductMedicineRepository, SaleRequestKind>((ref, kind) {
      return ProductMedicineRepositoryImpl(
        ref.watch(productMedicineRemoteDataSourceProvider(kind)),
      );
    });

class ProductMedicineListState {
  const ProductMedicineListState({
    this.isLoading = true,
    this.isBusy = false,
    this.farmers = const [],
    this.selectedMpCode = 'ALL',
    this.fromDate,
    this.toDate,
    this.rows = const [],
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final bool isBusy;
  final List<FarmerCollMpItem> farmers;
  final String selectedMpCode;
  final String? fromDate;
  final String? toDate;
  final List<ProductMedicineRow> rows;
  final String? message;
  final bool isError;

  ProductMedicineListState copyWith({
    bool? isLoading,
    bool? isBusy,
    List<FarmerCollMpItem>? farmers,
    String? selectedMpCode,
    String? fromDate,
    String? toDate,
    List<ProductMedicineRow>? rows,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return ProductMedicineListState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      farmers: farmers ?? this.farmers,
      selectedMpCode: selectedMpCode ?? this.selectedMpCode,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      rows: rows ?? this.rows,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final productMedicineListControllerProvider = StateNotifierProvider.autoDispose
    .family<
      ProductMedicineListController,
      ProductMedicineListState,
      SaleRequestKind
    >((ref, kind) {
      return ProductMedicineListController(ref, kind);
    });

class ProductMedicineListController
    extends StateNotifier<ProductMedicineListState> {
  ProductMedicineListController(this._ref, this.kind)
    : super(const ProductMedicineListState()) {
    bootstrap();
  }

  final Ref _ref;
  final SaleRequestKind kind;

  ProductMedicineRepository get _repo =>
      _ref.read(productMedicineRepositoryProvider(kind));

  Future<void> bootstrap() async {
    final today = AppDateUtils.toApiDate(DateTime.now());
    state = state.copyWith(
      isLoading: true,
      fromDate: today,
      toDate: today,
      clearMessage: true,
    );
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final farmers = await _repo.getFarmersWithAll(
        mccCode: prefs.mccCode,
        vlcCode: prefs.vlcCodeUploader,
      );
      state = state.copyWith(
        isLoading: false,
        farmers: farmers,
        selectedMpCode: 'ALL',
      );
      await loadRegister();
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  void setFromDate(DateTime date) {
    state = state.copyWith(
      fromDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
  }

  void setToDate(DateTime date) {
    state = state.copyWith(
      toDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
  }

  Future<void> selectFarmer(String? code) async {
    if (code == null) return;
    state = state.copyWith(selectedMpCode: code, clearMessage: true);
    await loadRegister();
  }

  Future<void> loadRegister() async {
    final from = state.fromDate ?? '';
    final to = state.toDate ?? '';
    if (from.isEmpty || to.isEmpty) {
      state = state.copyWith(
        message: 'Please select from and to date',
        isError: true,
      );
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final mp = state.selectedMpCode == 'ALL' ? '' : state.selectedMpCode;
      final rows = await _repo.getRegister(
        appUserType: prefs.userAppType,
        fromDate: from,
        toDate: to,
        mccCode: prefs.mccCode,
        vlcCode: prefs.vlcCodeUploader,
        mpUploaderCode: mp,
      );
      state = state.copyWith(isBusy: false, rows: rows);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        rows: const [],
        message: failure.message,
        isError: true,
      );
    }
  }
}

class ProductMedicineFormArgs {
  const ProductMedicineFormArgs({
    required this.isFrom,
    this.docCode = '',
    this.kind = SaleRequestKind.productMedicine,
  });

  final String isFrom;
  final String docCode;
  final SaleRequestKind kind;

  bool get isEdit => isFrom == 'click' && docCode.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductMedicineFormArgs &&
          isFrom == other.isFrom &&
          docCode == other.docCode &&
          kind == other.kind;

  @override
  int get hashCode => Object.hash(isFrom, docCode, kind);
}

class ProductMedicineFormState {
  const ProductMedicineFormState({
    this.isLoading = true,
    this.isBusy = false,
    this.farmers = const [],
    this.items = const [],
    this.mpUploaderCode = '',
    this.mpName = '',
    this.itemCode = '',
    this.itemDesc = '',
    this.uom = '',
    this.qty = '',
    this.qtyLocked = false,
    this.message,
    this.isError = false,
    this.saved = false,
    this.deleted = false,
  });

  final bool isLoading;
  final bool isBusy;
  final List<ProductMedicineMp> farmers;
  final List<ProductMedicineItem> items;
  final String mpUploaderCode;
  final String mpName;
  final String itemCode;
  final String itemDesc;
  final String uom;
  final String qty;
  final bool qtyLocked;
  final String? message;
  final bool isError;
  final bool saved;
  final bool deleted;

  ProductMedicineFormState copyWith({
    bool? isLoading,
    bool? isBusy,
    List<ProductMedicineMp>? farmers,
    List<ProductMedicineItem>? items,
    String? mpUploaderCode,
    String? mpName,
    String? itemCode,
    String? itemDesc,
    String? uom,
    String? qty,
    bool? qtyLocked,
    String? message,
    bool? isError,
    bool? saved,
    bool? deleted,
    bool clearMessage = false,
  }) {
    return ProductMedicineFormState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      farmers: farmers ?? this.farmers,
      items: items ?? this.items,
      mpUploaderCode: mpUploaderCode ?? this.mpUploaderCode,
      mpName: mpName ?? this.mpName,
      itemCode: itemCode ?? this.itemCode,
      itemDesc: itemDesc ?? this.itemDesc,
      uom: uom ?? this.uom,
      qty: qty ?? this.qty,
      qtyLocked: qtyLocked ?? this.qtyLocked,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      saved: saved ?? this.saved,
      deleted: deleted ?? this.deleted,
    );
  }
}

final productMedicineFormControllerProvider = StateNotifierProvider.autoDispose
    .family<
      ProductMedicineFormController,
      ProductMedicineFormState,
      ProductMedicineFormArgs
    >((ref, args) {
      return ProductMedicineFormController(ref, args);
    });

class ProductMedicineFormController
    extends StateNotifier<ProductMedicineFormState> {
  ProductMedicineFormController(this._ref, this.args)
    : super(const ProductMedicineFormState()) {
    load();
  }

  final Ref _ref;
  final ProductMedicineFormArgs args;

  ProductMedicineRepository get _repo =>
      _ref.read(productMedicineRepositoryProvider(args.kind));

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final catalog = await _repo.getCatalog(
        mccCode: prefs.mccCode,
        vlcCode: prefs.vlcCodeUploader,
      );
      if (args.isEdit) {
        final detail = await _repo.getData(docNo: args.docCode);
        state = state.copyWith(
          isLoading: false,
          farmers: catalog.farmers,
          items: catalog.items,
          mpUploaderCode: detail.mpCodeVlcUploader ?? '',
          mpName: detail.mpName ?? '',
          itemCode: detail.itemCode ?? '',
          itemDesc: detail.itemDesc ?? '',
          uom: detail.uom ?? '',
          qty: detail.qty ?? '',
          qtyLocked: true,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          farmers: catalog.farmers,
          items: catalog.items,
        );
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

  void selectFarmer(String? code) {
    if (code == null) return;
    final match = state.farmers
        .where((f) => f.mpCodeVlcUploader == code)
        .firstOrNull;
    state = state.copyWith(
      mpUploaderCode: code,
      mpName: match?.mpName ?? '',
      clearMessage: true,
    );
  }

  void selectItem(String? code) {
    if (code == null) return;
    final match = state.items.where((i) => i.itemCode == code).firstOrNull;
    state = state.copyWith(
      itemCode: code,
      itemDesc: match?.itemDesc ?? '',
      uom: match?.uomCode ?? '',
      clearMessage: true,
    );
  }

  void setQty(String qty) {
    state = state.copyWith(qty: qty, clearMessage: true);
  }

  String? _validate() {
    if (state.mpUploaderCode.isEmpty) return 'Please select farmer';
    if (state.itemCode.isEmpty) return 'Please select product';
    if (state.qty.trim().isEmpty) return 'Please enter qty';
    final q = double.tryParse(state.qty.trim());
    if (q == null || q <= 0) return 'Please enter a valid qty';
    return null;
  }

  Future<void> save() async {
    final error = _validate();
    if (error != null) {
      state = state.copyWith(message: error, isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    final prefs = _ref.read(prefsServiceProvider);
    final saveError = await _repo.saveData(
      appUserType: prefs.userAppType,
      currentUserCode: prefs.currentUserCode,
      mccCode: prefs.mccCode,
      docNo: args.isEdit ? args.docCode : '',
      vlcCode: prefs.vlcCodeUploader,
      mpUploaderCode: state.mpUploaderCode,
      itemCode: state.itemCode,
      qty: state.qty.trim(),
      uom: state.uom,
    );
    if (saveError != null) {
      state = state.copyWith(isBusy: false, message: saveError, isError: true);
      return;
    }
    state = state.copyWith(
      isBusy: false,
      saved: true,
      message: 'Data saved successfully',
      isError: false,
    );
  }

  Future<void> delete() async {
    if (!args.isEdit) return;
    state = state.copyWith(isBusy: true, clearMessage: true);
    final deleteError = await _repo.deleteData(docNo: args.docCode);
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
      deleted: true,
      message: 'Data deleted successfully',
      isError: false,
    );
  }
}
