import 'dart:convert';

import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../models/jan_aadhaar_models.dart';

abstract class JanAadhaarRemoteDataSource {
  Future<MpActiveListResponse> getActiveFarmers();

  Future<JanMemberListResponse> getMemberList({
    required String janAadharId,
    required String portNo,
  });

  Future<JanOtpResponse> generateOtp({
    required String janAadharId,
    required String portNo,
    required String memberId,
  });

  Future<JanValidateOtpResponse> validateOtp({
    required String transactionId,
    required String memberId,
    required String tid,
    required String otp,
  });

  Future<JanSaveResponse> saveVerify({
    required String mpCode,
    required Map<String, dynamic> jsonData,
  });

  Future<JanSaveResponse> unVerify({required String mpCode});
}

class JanAadhaarRemoteDataSourceImpl implements JanAadhaarRemoteDataSource {
  JanAadhaarRemoteDataSourceImpl({
    required DioClient client,
    required PrefsService prefs,
  }) : _client = client,
       _prefs = prefs;

  final DioClient _client;
  final PrefsService _prefs;

  Future<Map<String, dynamic>> _authFields() async {
    final info = await PackageInfo.fromPlatform();
    return {
      'Key': EnvConfig.appKey,
      'APPName': EnvConfig.appPackage,
      'APPVersion': info.buildNumber,
      'APPUserCode': _prefs.getString(StorageKeys.prefAppUserCode),
      'APPUserPwd': _prefs.getString(StorageKeys.prefAppUserPassword),
    };
  }

  @override
  Future<MpActiveListResponse> getActiveFarmers() async {
    final fields = await _authFields();
    fields.addAll({
      'MCCCode': _prefs.mccCode,
      'VLCUploaderCode': _prefs.vlcCodeUploader,
    });
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mpGetActiveList,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty MPGetActiveList response');
    return MpActiveListResponse.fromJson(data);
  }

  @override
  Future<JanMemberListResponse> getMemberList({
    required String janAadharId,
    required String portNo,
  }) async {
    final response = await _client.postFormJanV2<Map<String, dynamic>>(
      ApiEndpoints.janAadharGetMemberList,
      fields: {'JanAadharID': janAadharId, 'PortNo': portNo},
    );
    final data = response.data;
    if (data == null) throw Exception('Empty JanAadharGetMemberList response');
    return JanMemberListResponse.fromJson(data);
  }

  @override
  Future<JanOtpResponse> generateOtp({
    required String janAadharId,
    required String portNo,
    required String memberId,
  }) async {
    final response = await _client.postFormJanV2<Map<String, dynamic>>(
      ApiEndpoints.janAadharGenerateOtp,
      fields: {
        'JanAadharID': janAadharId,
        'PortNo': portNo,
        'MemberID': memberId,
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty JanAadharGenerateOTP response');
    return JanOtpResponse.fromJson(data);
  }

  @override
  Future<JanValidateOtpResponse> validateOtp({
    required String transactionId,
    required String memberId,
    required String tid,
    required String otp,
  }) async {
    final response = await _client.postFormJanV2<Map<String, dynamic>>(
      ApiEndpoints.janAadharValidateOtp,
      fields: {
        'TransID': transactionId,
        'MemberID': memberId,
        'TID': tid,
        'OTP': otp,
      },
    );
    final data = response.data;
    if (data == null) throw Exception('Empty JanAadharValidateOTP response');
    return JanValidateOtpResponse.fromJson(data);
  }

  @override
  Future<JanSaveResponse> saveVerify({
    required String mpCode,
    required Map<String, dynamic> jsonData,
  }) async {
    final fields = await _authFields();
    fields.addAll({'MPCode': mpCode, 'JSONData': jsonEncode(jsonData)});
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mpMasterSaveVerifyJan,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty verify Jan save response');
    return JanSaveResponse.fromJson(data);
  }

  @override
  Future<JanSaveResponse> unVerify({required String mpCode}) async {
    final fields = await _authFields();
    fields['MPCode'] = mpCode;
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.mpMasterUnVerifyJan,
      fields: fields,
    );
    final data = response.data;
    if (data == null) throw Exception('Empty unverify Jan response');
    return JanSaveResponse.fromJson(data);
  }
}
