import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/password_models.dart';

abstract class PasswordRemoteDataSource {
  Future<OtpGenerateResponse> generateOtp({required String userId});

  Future<OtpResetResponse> forgotPasswordReset({
    required String userId,
    required String otp,
    required String password,
  });

  Future<ResetPasswordResponse> resetPassword({
    required String userId,
    required String oldPassword,
    required String newPassword,
  });
}

class PasswordRemoteDataSourceImpl implements PasswordRemoteDataSource {
  PasswordRemoteDataSourceImpl(this._client);

  final DioClient _client;

  Future<Map<String, dynamic>> _appFields() async {
    final info = await PackageInfo.fromPlatform();
    return {
      'Key': EnvConfig.appKey,
      'APPName': EnvConfig.appPackage,
      'APPVersion': info.buildNumber,
    };
  }

  @override
  Future<OtpGenerateResponse> generateOtp({required String userId}) async {
    final fields = await _appFields();
    fields['APPUserCode'] = userId;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.otpGenerate,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty OTP response');
    return OtpGenerateResponse.fromJson(data);
  }

  @override
  Future<OtpResetResponse> forgotPasswordReset({
    required String userId,
    required String otp,
    required String password,
  }) async {
    final fields = await _appFields();
    fields.addAll({'UserID': userId, 'OTP': otp, 'Pwd': password});
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.forgotPassword,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty forgot-password response');
    return OtpResetResponse.fromJson(data);
  }

  @override
  Future<ResetPasswordResponse> resetPassword({
    required String userId,
    required String oldPassword,
    required String newPassword,
  }) async {
    final fields = await _appFields();
    fields.addAll({
      'APPUserCode': userId,
      'APPUserPwd': oldPassword,
      'UserID': userId,
      'OldPwd': oldPassword,
      'Pwd': newPassword,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.resetPassword,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty reset-password response');
    return ResetPasswordResponse.fromJson(data);
  }
}
