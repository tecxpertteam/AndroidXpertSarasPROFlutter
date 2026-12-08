import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/datasources/password_remote_datasource.dart';
import '../../data/repositories/password_repository_impl.dart';
import '../../domain/repositories/password_repository.dart';

final passwordRemoteDataSourceProvider = Provider<PasswordRemoteDataSource>((
  ref,
) {
  return PasswordRemoteDataSourceImpl(ref.watch(dioClientProvider));
});

final passwordRepositoryProvider = Provider<PasswordRepository>((ref) {
  return PasswordRepositoryImpl(ref.watch(passwordRemoteDataSourceProvider));
});

class ForgotPasswordState {
  const ForgotPasswordState({
    this.showOtpStep = false,
    this.isBusy = false,
    this.message,
    this.isError = false,
    this.completed = false,
  });

  final bool showOtpStep;
  final bool isBusy;
  final String? message;
  final bool isError;
  final bool completed;

  ForgotPasswordState copyWith({
    bool? showOtpStep,
    bool? isBusy,
    String? message,
    bool? isError,
    bool? completed,
    bool clearMessage = false,
  }) {
    return ForgotPasswordState(
      showOtpStep: showOtpStep ?? this.showOtpStep,
      isBusy: isBusy ?? this.isBusy,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      completed: completed ?? this.completed,
    );
  }
}

final forgotPasswordControllerProvider =
    StateNotifierProvider.autoDispose<
      ForgotPasswordController,
      ForgotPasswordState
    >((ref) => ForgotPasswordController(ref));

class ForgotPasswordController extends StateNotifier<ForgotPasswordState> {
  ForgotPasswordController(this._ref) : super(const ForgotPasswordState());

  final Ref _ref;

  Future<void> requestOtp(String userId) async {
    if (userId.trim().isEmpty) {
      state = state.copyWith(message: 'Please enter user ID', isError: true);
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final result = await _ref
          .read(passwordRepositoryProvider)
          .generateOtp(userId.trim());
      state = state.copyWith(
        isBusy: false,
        showOtpStep: result.otpStepUnlocked,
        message: result.message,
        isError: !result.success,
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

  Future<void> submit({
    required String userId,
    required String otp,
    required String pin,
    required String confirmPin,
  }) async {
    if (userId.trim().isEmpty) {
      state = state.copyWith(message: 'Please enter user ID', isError: true);
      return;
    }
    if (otp.trim().isEmpty) {
      state = state.copyWith(message: 'Please enter OTP', isError: true);
      return;
    }
    if (pin.isEmpty) {
      state = state.copyWith(message: 'Please enter PIN', isError: true);
      return;
    }
    if (confirmPin.isEmpty) {
      state = state.copyWith(message: 'Please confirm PIN', isError: true);
      return;
    }
    if (pin != confirmPin) {
      state = state.copyWith(message: 'PIN mismatch', isError: true);
      return;
    }

    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final result = await _ref
          .read(passwordRepositoryProvider)
          .forgotPasswordReset(
            userId: userId.trim(),
            otp: otp.trim(),
            password: confirmPin,
          );
      state = state.copyWith(
        isBusy: false,
        message: result.message,
        isError: !result.success,
        completed: result.success,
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

class ResetPasswordState {
  const ResetPasswordState({
    this.isBusy = false,
    this.message,
    this.isError = false,
    this.completed = false,
  });

  final bool isBusy;
  final String? message;
  final bool isError;
  final bool completed;

  ResetPasswordState copyWith({
    bool? isBusy,
    String? message,
    bool? isError,
    bool? completed,
    bool clearMessage = false,
  }) {
    return ResetPasswordState(
      isBusy: isBusy ?? this.isBusy,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
      completed: completed ?? this.completed,
    );
  }
}

final resetPasswordControllerProvider =
    StateNotifierProvider.autoDispose<
      ResetPasswordController,
      ResetPasswordState
    >((ref) => ResetPasswordController(ref));

class ResetPasswordController extends StateNotifier<ResetPasswordState> {
  ResetPasswordController(this._ref) : super(const ResetPasswordState());

  final Ref _ref;

  Future<void> submit({
    required String userId,
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    if (userId.trim().isEmpty) {
      state = state.copyWith(message: 'Please enter user ID', isError: true);
      return;
    }
    if (oldPassword.isEmpty) {
      state = state.copyWith(
        message: 'Please enter old password',
        isError: true,
      );
      return;
    }
    if (newPassword.isEmpty) {
      state = state.copyWith(
        message: 'Please enter new password',
        isError: true,
      );
      return;
    }
    if (confirmPassword.isEmpty) {
      state = state.copyWith(
        message: 'Please confirm new password',
        isError: true,
      );
      return;
    }
    if (newPassword != confirmPassword) {
      state = state.copyWith(message: 'Password mismatch', isError: true);
      return;
    }

    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final result = await _ref
          .read(passwordRepositoryProvider)
          .resetPassword(
            userId: userId.trim(),
            oldPassword: oldPassword,
            newPassword: confirmPassword,
          );
      state = state.copyWith(
        isBusy: false,
        message: result.success
            ? 'Password reset successfully'
            : (result.message),
        isError: !result.success,
        completed: result.success,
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
