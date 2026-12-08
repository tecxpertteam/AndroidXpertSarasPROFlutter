import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../../data/datasources/jan_aadhaar_remote_datasource.dart';
import '../../data/models/jan_aadhaar_models.dart';
import '../../data/repositories/jan_aadhaar_repository_impl.dart';
import '../../domain/repositories/jan_aadhaar_repository.dart';

final janAadhaarRemoteDataSourceProvider = Provider<JanAadhaarRemoteDataSource>(
  (ref) {
    return JanAadhaarRemoteDataSourceImpl(
      client: ref.watch(dioClientProvider),
      prefs: ref.watch(prefsServiceProvider),
    );
  },
);

final janAadhaarRepositoryProvider = Provider<JanAadhaarRepository>((ref) {
  return JanAadhaarRepositoryImpl(
    ref.watch(janAadhaarRemoteDataSourceProvider),
    ref.watch(prefsServiceProvider),
  );
});

class VerifyJanState {
  const VerifyJanState({
    this.farmers = const [],
    this.selectedMpCode,
    this.fatherName = '',
    this.janAadhar = '',
    this.mobile = '',
    this.members = const [],
    this.memberTransactionId,
    this.memberTid,
    this.otpTransactionId,
    this.otpTid,
    this.selectedMemberId,
    this.showMemberSheet = false,
    this.showOtpSheet = false,
    this.isBusy = false,
    this.verified = false,
    this.message,
    this.isError = false,
  });

  final List<MpDataItem> farmers;
  final String? selectedMpCode;
  final String fatherName;
  final String janAadhar;
  final String mobile;
  final List<JanMemberItem> members;
  final String? memberTransactionId;
  final String? memberTid;
  final String? otpTransactionId;
  final String? otpTid;
  final String? selectedMemberId;
  final bool showMemberSheet;
  final bool showOtpSheet;
  final bool isBusy;
  final bool verified;
  final String? message;
  final bool isError;

  VerifyJanState copyWith({
    List<MpDataItem>? farmers,
    String? selectedMpCode,
    String? fatherName,
    String? janAadhar,
    String? mobile,
    List<JanMemberItem>? members,
    String? memberTransactionId,
    String? memberTid,
    String? otpTransactionId,
    String? otpTid,
    String? selectedMemberId,
    bool? showMemberSheet,
    bool? showOtpSheet,
    bool? isBusy,
    bool? verified,
    String? message,
    bool? isError,
    bool clearMessage = false,
    bool clearSelection = false,
  }) {
    return VerifyJanState(
      farmers: farmers ?? this.farmers,
      selectedMpCode: clearSelection
          ? null
          : (selectedMpCode ?? this.selectedMpCode),
      fatherName: fatherName ?? this.fatherName,
      janAadhar: janAadhar ?? this.janAadhar,
      mobile: mobile ?? this.mobile,
      members: members ?? this.members,
      memberTransactionId: memberTransactionId ?? this.memberTransactionId,
      memberTid: memberTid ?? this.memberTid,
      otpTransactionId: otpTransactionId ?? this.otpTransactionId,
      otpTid: otpTid ?? this.otpTid,
      selectedMemberId: selectedMemberId ?? this.selectedMemberId,
      showMemberSheet: showMemberSheet ?? this.showMemberSheet,
      showOtpSheet: showOtpSheet ?? this.showOtpSheet,
      isBusy: isBusy ?? this.isBusy,
      verified: verified ?? this.verified,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final verifyJanControllerProvider =
    StateNotifierProvider.autoDispose<VerifyJanController, VerifyJanState>((
      ref,
    ) {
      return VerifyJanController(ref);
    });

class VerifyJanController extends StateNotifier<VerifyJanState> {
  VerifyJanController(this._ref) : super(const VerifyJanState()) {
    loadFarmers();
  }

  final Ref _ref;

  JanAadhaarRepository get _repo => _ref.read(janAadhaarRepositoryProvider);

  Future<void> loadFarmers() async {
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final farmers = await _repo.getUnverifiedFarmers();
      state = state.copyWith(farmers: farmers, isBusy: false);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  void selectFarmer(String? mpCode) {
    if (mpCode == null) return;
    final farmer = state.farmers.where((e) => e.mpCode == mpCode).firstOrNull;
    state = state.copyWith(
      selectedMpCode: mpCode,
      fatherName: farmer?.fatherName ?? '',
      janAadhar: farmer?.janAadharNo ?? '',
      mobile: farmer?.telephone ?? '',
      clearMessage: true,
    );
  }

  Future<void> submitForMembers() async {
    if (state.selectedMpCode == null || state.selectedMpCode!.isEmpty) {
      state = state.copyWith(message: 'Please select MP code', isError: true);
      return;
    }
    if (state.janAadhar.trim().isEmpty) {
      state = state.copyWith(
        message: 'Please enter Jan Aadhaar',
        isError: true,
      );
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final result = await _repo.getMembers(
        janAadharId: state.janAadhar.trim(),
      );
      state = state.copyWith(
        isBusy: false,
        members: result.members,
        memberTransactionId: result.transactionId,
        memberTid: result.tid,
        showMemberSheet: true,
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

  void dismissMemberSheet() {
    state = state.copyWith(showMemberSheet: false);
  }

  Future<void> selectMember(JanMemberItem member) async {
    final memberId = member.memberId ?? '';
    if (memberId.isEmpty) return;
    state = state.copyWith(
      isBusy: true,
      clearMessage: true,
      selectedMemberId: memberId,
      showMemberSheet: false,
    );
    try {
      final otp = await _repo.generateOtp(
        janAadharId: state.janAadhar.trim(),
        memberId: memberId,
      );
      state = state.copyWith(
        isBusy: false,
        otpTransactionId: otp.transactionId,
        otpTid: otp.tid,
        showOtpSheet: true,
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

  void dismissOtpSheet() {
    state = state.copyWith(showOtpSheet: false);
  }

  Future<void> submitOtp(String otp) async {
    if (otp.trim().isEmpty) {
      state = state.copyWith(message: 'Please enter OTP', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    final error = await _repo.validateOtpAndSave(
      mpCode: state.selectedMpCode ?? '',
      transactionId: state.otpTransactionId ?? '',
      memberId: state.selectedMemberId ?? '',
      tid: state.otpTid ?? '',
      otp: otp.trim(),
    );
    if (error != null) {
      state = state.copyWith(isBusy: false, message: error, isError: true);
      return;
    }
    state = state.copyWith(
      isBusy: false,
      showOtpSheet: false,
      verified: true,
      message: 'Verified successfully',
      isError: false,
    );
  }
}

class InvalidateJanState {
  const InvalidateJanState({
    this.farmers = const [],
    this.selectedMpCode,
    this.isBusy = false,
    this.done = false,
    this.message,
    this.isError = false,
  });

  final List<MpDataItem> farmers;
  final String? selectedMpCode;
  final bool isBusy;
  final bool done;
  final String? message;
  final bool isError;

  InvalidateJanState copyWith({
    List<MpDataItem>? farmers,
    String? selectedMpCode,
    bool? isBusy,
    bool? done,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return InvalidateJanState(
      farmers: farmers ?? this.farmers,
      selectedMpCode: selectedMpCode ?? this.selectedMpCode,
      isBusy: isBusy ?? this.isBusy,
      done: done ?? this.done,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final invalidateJanControllerProvider =
    StateNotifierProvider.autoDispose<
      InvalidateJanController,
      InvalidateJanState
    >((ref) {
      return InvalidateJanController(ref);
    });

class InvalidateJanController extends StateNotifier<InvalidateJanState> {
  InvalidateJanController(this._ref) : super(const InvalidateJanState()) {
    loadFarmers();
  }

  final Ref _ref;

  JanAadhaarRepository get _repo => _ref.read(janAadhaarRepositoryProvider);

  Future<void> loadFarmers() async {
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final farmers = await _repo.getVerifiedFarmers();
      state = state.copyWith(farmers: farmers, isBusy: false);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  void selectFarmer(String? mpCode) {
    state = state.copyWith(selectedMpCode: mpCode, clearMessage: true);
  }

  Future<void> submit() async {
    final mpCode = state.selectedMpCode ?? '';
    if (mpCode.isEmpty) {
      state = state.copyWith(message: 'Please select MP code', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    final error = await _repo.unVerify(mpCode: mpCode);
    if (error != null) {
      state = state.copyWith(isBusy: false, message: error, isError: true);
      return;
    }
    state = state.copyWith(
      isBusy: false,
      done: true,
      message: 'Success',
      isError: false,
    );
    await loadFarmers();
  }
}
