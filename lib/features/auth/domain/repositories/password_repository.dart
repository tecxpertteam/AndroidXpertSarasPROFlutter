abstract class PasswordRepository {
  /// Returns server message. [otpStepUnlocked] true when OTP UI should show.
  Future<({bool success, String message, bool otpStepUnlocked})> generateOtp(
    String userId,
  );

  Future<({bool success, String message})> forgotPasswordReset({
    required String userId,
    required String otp,
    required String password,
  });

  Future<({bool success, String message})> resetPassword({
    required String userId,
    required String oldPassword,
    required String newPassword,
  });
}
