import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/transporter_bill_print_remote_datasource.dart';
import '../../data/models/transporter_bill_print_models.dart';
import '../../data/repositories/transporter_bill_print_repository_impl.dart';
import '../../domain/repositories/transporter_bill_print_repository.dart';
import '../utils/transporter_bill_pdf_sharer.dart';

final transporterBillPrintRemoteDataSourceProvider =
    Provider<TransporterBillPrintRemoteDataSource>((ref) {
      return TransporterBillPrintRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final transporterBillPrintRepositoryProvider =
    Provider<TransporterBillPrintRepository>((ref) {
      return TransporterBillPrintRepositoryImpl(
        ref.watch(transporterBillPrintRemoteDataSourceProvider),
      );
    });

class TransporterBillPrintState {
  const TransporterBillPrintState({
    this.isLoading = true,
    this.isDownloading = false,
    this.fromDate,
    this.toDate,
    this.dateFilterType = 'DocumentDate',
    this.bills = const [],
    this.hasLoaded = false,
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final bool isDownloading;
  final String? fromDate;
  final String? toDate;
  final String dateFilterType;
  final List<TransporterBillItem> bills;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  TransporterBillPrintState copyWith({
    bool? isLoading,
    bool? isDownloading,
    String? fromDate,
    String? toDate,
    String? dateFilterType,
    List<TransporterBillItem>? bills,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearBills = false,
  }) {
    return TransporterBillPrintState(
      isLoading: isLoading ?? this.isLoading,
      isDownloading: isDownloading ?? this.isDownloading,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      dateFilterType: dateFilterType ?? this.dateFilterType,
      bills: clearBills ? const [] : (bills ?? this.bills),
      hasLoaded: hasLoaded ?? this.hasLoaded,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final transporterBillPrintControllerProvider =
    StateNotifierProvider.autoDispose<
      TransporterBillPrintController,
      TransporterBillPrintState
    >((ref) {
      return TransporterBillPrintController(ref);
    });

class TransporterBillPrintController
    extends StateNotifier<TransporterBillPrintState> {
  TransporterBillPrintController(this._ref)
    : super(
        TransporterBillPrintState(
          fromDate: AppDateUtils.toApiDate(DateTime.now()),
          toDate: AppDateUtils.toApiDate(DateTime.now()),
        ),
      ) {
    loadBills();
  }

  final Ref _ref;

  TransporterBillPrintRepository get _repo =>
      _ref.read(transporterBillPrintRepositoryProvider);

  Future<void> setFromDate(DateTime date) async {
    state = state.copyWith(
      fromDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await loadBills();
  }

  Future<void> setToDate(DateTime date) async {
    state = state.copyWith(
      toDate: AppDateUtils.toApiDate(date),
      clearMessage: true,
    );
    await loadBills();
  }

  Future<void> setDateFilterType(String filterType) async {
    if (state.dateFilterType == filterType) return;
    state = state.copyWith(dateFilterType: filterType, clearMessage: true);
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
      final bills = await _repo.getBills(
        fromDate: from,
        toDate: to,
        dateFilterType: state.dateFilterType,
      );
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

  Future<void> downloadAndShare(TransporterBillItem bill) async {
    final fileInfo = bill.fileInfo?.trim() ?? '';
    if (fileInfo.isEmpty) {
      state = state.copyWith(message: 'Bill file not available', isError: true);
      return;
    }
    state = state.copyWith(isDownloading: true, clearMessage: true);
    try {
      final bytes = await _repo.downloadBillPdf(fileInfo);
      await TransporterBillPdfSharer.sharePdf(
        bytes: bytes,
        docCode: bill.docCode,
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
