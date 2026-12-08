import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../farmer_collection_report/data/models/farmer_collection_models.dart';
import '../../../product_medicine/data/models/product_medicine_models.dart';
import '../../data/datasources/service_request_remote_datasource.dart';
import '../../data/models/service_request_models.dart';
import '../../data/repositories/service_request_repository_impl.dart';
import '../../domain/repositories/service_request_repository.dart';

final serviceRequestRemoteDataSourceProvider =
    Provider<ServiceRequestRemoteDataSource>((ref) {
      return ServiceRequestRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final serviceRequestRepositoryProvider = Provider<ServiceRequestRepository>((
  ref,
) {
  return ServiceRequestRepositoryImpl(
    ref.watch(serviceRequestRemoteDataSourceProvider),
  );
});

class ServiceRequestListState {
  const ServiceRequestListState({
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
  final List<ServiceRequestRow> rows;
  final String? message;
  final bool isError;

  ServiceRequestListState copyWith({
    bool? isLoading,
    bool? isBusy,
    List<FarmerCollMpItem>? farmers,
    String? selectedMpCode,
    String? fromDate,
    String? toDate,
    List<ServiceRequestRow>? rows,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return ServiceRequestListState(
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

final serviceRequestListControllerProvider =
    StateNotifierProvider.autoDispose<
      ServiceRequestListController,
      ServiceRequestListState
    >((ref) {
      return ServiceRequestListController(ref);
    });

class ServiceRequestListController
    extends StateNotifier<ServiceRequestListState> {
  ServiceRequestListController(this._ref)
    : super(const ServiceRequestListState()) {
    bootstrap();
  }

  final Ref _ref;

  ServiceRequestRepository get _repo =>
      _ref.read(serviceRequestRepositoryProvider);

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

class ServiceRequestFormArgs {
  const ServiceRequestFormArgs({required this.isFrom, this.docCode = ''});

  final String isFrom;
  final String docCode;

  bool get isEdit => isFrom == 'click' && docCode.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ServiceRequestFormArgs &&
          isFrom == other.isFrom &&
          docCode == other.docCode;

  @override
  int get hashCode => Object.hash(isFrom, docCode);
}

class ServiceRequestFormState {
  const ServiceRequestFormState({
    this.isLoading = true,
    this.isBusy = false,
    this.farmers = const [],
    this.mpUploaderCode = '',
    this.mpName = '',
    this.type = '',
    this.remarks = '',
    this.fieldsLocked = false,
    this.message,
    this.isError = false,
    this.saved = false,
    this.deleted = false,
  });

  final bool isLoading;
  final bool isBusy;
  final List<ProductMedicineMp> farmers;
  final String mpUploaderCode;
  final String mpName;
  final String type;
  final String remarks;
  final bool fieldsLocked;
  final String? message;
  final bool isError;
  final bool saved;
  final bool deleted;

  ServiceRequestFormState copyWith({
    bool? isLoading,
    bool? isBusy,
    List<ProductMedicineMp>? farmers,
    String? mpUploaderCode,
    String? mpName,
    String? type,
    String? remarks,
    bool? fieldsLocked,
    String? message,
    bool? isError,
    bool? saved,
    bool? deleted,
    bool clearMessage = false,
  }) {
    return ServiceRequestFormState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      farmers: farmers ?? this.farmers,
      mpUploaderCode: mpUploaderCode ?? this.mpUploaderCode,
      mpName: mpName ?? this.mpName,
      type: type ?? this.type,
      remarks: remarks ?? this.remarks,
      fieldsLocked: fieldsLocked ?? this.fieldsLocked,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      saved: saved ?? this.saved,
      deleted: deleted ?? this.deleted,
    );
  }
}

final serviceRequestFormControllerProvider = StateNotifierProvider.autoDispose
    .family<
      ServiceRequestFormController,
      ServiceRequestFormState,
      ServiceRequestFormArgs
    >((ref, args) {
      return ServiceRequestFormController(ref, args);
    });

class ServiceRequestFormController
    extends StateNotifier<ServiceRequestFormState> {
  ServiceRequestFormController(this._ref, this.args)
    : super(const ServiceRequestFormState()) {
    load();
  }

  final Ref _ref;
  final ServiceRequestFormArgs args;

  ServiceRequestRepository get _repo =>
      _ref.read(serviceRequestRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final prefs = _ref.read(prefsServiceProvider);
      final farmers = await _repo.getCatalogFarmers(
        mccCode: prefs.mccCode,
        vlcCode: prefs.vlcCodeUploader,
      );
      if (args.isEdit) {
        final detail = await _repo.getData(docNo: args.docCode);
        state = state.copyWith(
          isLoading: false,
          farmers: farmers,
          mpUploaderCode: detail.mpCodeVlcUploader ?? '',
          mpName: detail.mpName ?? '',
          type: detail.type ?? '',
          remarks: detail.remarks ?? '',
          fieldsLocked: true,
        );
      } else {
        state = state.copyWith(isLoading: false, farmers: farmers);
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

  void setType(String type) {
    state = state.copyWith(type: type, clearMessage: true);
  }

  void setRemarks(String remarks) {
    state = state.copyWith(remarks: remarks, clearMessage: true);
  }

  String? _validate() {
    if (state.mpUploaderCode.isEmpty) return 'Please select farmer';
    if (state.type.trim().isEmpty) return 'Please enter service type';
    if (state.remarks.trim().isEmpty) return 'Please enter remarks';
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
      type: state.type.trim(),
      remarks: state.remarks.trim(),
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
