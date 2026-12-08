import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_utils.dart';
import '../../data/datasources/milk_bill_print_remote_datasource.dart';
import '../../data/models/milk_bill_print_models.dart';
import '../../data/repositories/milk_bill_print_repository_impl.dart';
import '../../domain/repositories/milk_bill_print_repository.dart';
import '../utils/milk_bill_pdf_sharer.dart';

final milkBillPrintRemoteDataSourceProvider =
    Provider<MilkBillPrintRemoteDataSource>((ref) {
      return MilkBillPrintRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final milkBillPrintRepositoryProvider = Provider<MilkBillPrintRepository>((
  ref,
) {
  return MilkBillPrintRepositoryImpl(
    ref.watch(milkBillPrintRemoteDataSourceProvider),
  );
});

class MilkBillPrintState {
  const MilkBillPrintState({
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
  final List<MilkPurchaseBillItem> bills;
  final bool hasLoaded;
  final String? message;
  final bool isError;

  MilkBillPrintState copyWith({
    bool? isLoading,
    bool? isDownloading,
    String? fromDate,
    String? toDate,
    List<MilkPurchaseBillItem>? bills,
    bool? hasLoaded,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearBills = false,
  }) {
    return MilkBillPrintState(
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

final milkBillPrintControllerProvider =
    StateNotifierProvider.autoDispose<
      MilkBillPrintController,
      MilkBillPrintState
    >((ref) {
      return MilkBillPrintController(ref);
    });

class MilkBillPrintController extends StateNotifier<MilkBillPrintState> {
  MilkBillPrintController(this._ref)
    : super(
        MilkBillPrintState(
          fromDate: AppDateUtils.toApiDate(DateTime.now()),
          toDate: AppDateUtils.toApiDate(DateTime.now()),
        ),
      ) {
    loadBills();
  }

  final Ref _ref;

  MilkBillPrintRepository get _repo =>
      _ref.read(milkBillPrintRepositoryProvider);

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

  Future<void> downloadAndShare(MilkPurchaseBillItem bill) async {
    final fileInfo = bill.fileInfo?.trim() ?? '';
    if (fileInfo.isEmpty) {
      state = state.copyWith(message: 'Bill file not available', isError: true);
      return;
    }
    state = state.copyWith(isDownloading: true, clearMessage: true);
    try {
      final bytes = await _repo.downloadBillPdf(fileInfo);
      await MilkBillPdfSharer.sharePdf(bytes: bytes, docCode: bill.docCode);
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
