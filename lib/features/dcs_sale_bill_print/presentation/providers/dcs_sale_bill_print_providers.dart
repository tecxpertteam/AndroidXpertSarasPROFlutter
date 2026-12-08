import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/dcs_sale_bill_print_remote_datasource.dart';
import '../../data/models/dcs_sale_bill_print_models.dart';
import '../../data/repositories/dcs_sale_bill_print_repository_impl.dart';
import '../../domain/repositories/dcs_sale_bill_print_repository.dart';
import '../utils/dcs_sale_bill_pdf_sharer.dart';

final dcsSaleBillPrintRemoteDataSourceProvider =
    Provider<DcsSaleBillPrintRemoteDataSource>((ref) {
      return DcsSaleBillPrintRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final dcsSaleBillPrintRepositoryProvider = Provider<DcsSaleBillPrintRepository>(
  (ref) {
    return DcsSaleBillPrintRepositoryImpl(
      ref.watch(dcsSaleBillPrintRemoteDataSourceProvider),
    );
  },
);

class DcsSaleBillPrintState {
  const DcsSaleBillPrintState({
    this.isLoading = true,
    this.isDownloading = false,
    this.fromDate,
    this.toDate,
    this.bills = const [],
    this.hasLoaded = false,
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final bool isDownloading;
  final String? fromDate;
  final String? toDate;
  final List<DcsSaleBillItem> bills;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  DcsSaleBillPrintState copyWith({
    bool? isLoading,
    bool? isDownloading,
    String? fromDate,
    String? toDate,
    List<DcsSaleBillItem>? bills,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearBills = false,
  }) {
    return DcsSaleBillPrintState(
      isLoading: isLoading ?? this.isLoading,
      isDownloading: isDownloading ?? this.isDownloading,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      bills: clearBills ? const [] : (bills ?? this.bills),
      hasLoaded: hasLoaded ?? this.hasLoaded,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final dcsSaleBillPrintControllerProvider =
    StateNotifierProvider.autoDispose<
      DcsSaleBillPrintController,
      DcsSaleBillPrintState
    >((ref) {
      return DcsSaleBillPrintController(ref);
    });

class DcsSaleBillPrintController extends StateNotifier<DcsSaleBillPrintState> {
  DcsSaleBillPrintController(this._ref)
    : super(
        DcsSaleBillPrintState(
          fromDate: AppDateUtils.toApiDate(DateTime.now()),
          toDate: AppDateUtils.toApiDate(DateTime.now()),
        ),
      ) {
    loadBills();
  }

  final Ref _ref;

  DcsSaleBillPrintRepository get _repo =>
      _ref.read(dcsSaleBillPrintRepositoryProvider);

  /// Native: From is pickable; To stays at the value set on open (today).
  Future<void> setFromDate(DateTime date) async {
    state = state.copyWith(
      fromDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await loadBills();
  }

  Future<void> loadBills() async {
    final from = state.fromDate ?? '';
    final to = state.toDate ?? '';
    if (from.isEmpty || to.isEmpty) {
      state = state.copyWith(message: 'Please select date', isError: true);
      return;
    }
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final bills = await _repo.getBills(fromDate: from, toDate: to);
      state = state.copyWith(isLoading: false, hasLoaded: true, bills: bills);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        hasLoaded: true,
        clearBills: true,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> downloadAndShare(DcsSaleBillItem bill) async {
    final fileInfo = bill.fileInfo?.trim() ?? '';
    if (fileInfo.isEmpty) {
      state = state.copyWith(message: 'Bill file not available', isError: true);
      return;
    }
    state = state.copyWith(isDownloading: true, clearMessage: true);
    try {
      final bytes = await _repo.downloadBillPdf(fileInfo);
      await DcsSaleBillPdfSharer.sharePdf(
        bytes: bytes,
        documentCode: bill.documentCode,
      );
      state = state.copyWith(isDownloading: false);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isDownloading: false,
        message: failure.message,
        isError: true,
      );
    }
  }
}
