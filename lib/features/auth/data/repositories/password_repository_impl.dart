import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../domain/repositories/password_repository.dart';
import '../datasources/password_remote_datasource.dart';

class PasswordRepositoryImpl with BaseRepository implements PasswordRepository {
  PasswordRepositoryImpl(this._remote);

  final PasswordRemoteDataSource _remote;

  @override
  Future<({bool success, String message, bool otpStepUnlocked})> generateOtp(
    String userId,
  ) {
    return safeApiCall(() async {
      final response = await _remote.generateOtp(userId: userId);
      final item = response.items?.firstOrNull;
      if (item == null) {
        throw const ServerException(message: 'Unable to generate OTP');
      }
      return (
        success: item.isSuccess,
        message: item.responseReset ?? (item.isSuccess ? 'OTP sent' : 'Failed'),
        otpStepUnlocked: item.isSuccess,
      );
    });
  }

  @override
  Future<({bool success, String message})> forgotPasswordReset({
    required String userId,
    required String otp,
    required String password,
  }) {
    return safeApiCall(() async {
      final response = await _remote.forgotPasswordReset(
        userId: userId,
        otp: otp,
        password: password,
      );
      final item = response.items?.firstOrNull;
      if (item == null) {
        throw const ServerException(message: 'Unable to reset password');
      }
      return (
        success: item.isSuccess,
        message:
            item.responseReset ??
            (item.isSuccess ? 'Password updated' : 'Failed'),
      );
    });
  }

  @override
  Future<({bool success, String message})> resetPassword({
    required String userId,
    required String oldPassword,
    required String newPassword,
  }) {
    return safeApiCall(() async {
      final response = await _remote.resetPassword(
        userId: userId,
        oldPassword: oldPassword,
        newPassword: newPassword,
      );
      final item = response.items?.firstOrNull;
      if (item == null) {
        throw const ServerException(message: 'Unable to reset password');
      }
      return (
        success: item.isSuccess,
        message:
            item.responseReset ??
            (item.isSuccess ? 'Password reset successfully' : 'Failed'),
      );
    });
  }
}
