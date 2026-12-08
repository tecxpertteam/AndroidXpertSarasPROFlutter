import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/network/base_repository.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../../domain/repositories/jan_aadhaar_repository.dart';
import '../datasources/jan_aadhaar_remote_datasource.dart';
import '../models/jan_aadhaar_models.dart';

class JanAadhaarRepositoryImpl
    with BaseRepository
    implements JanAadhaarRepository {
  JanAadhaarRepositoryImpl(this._remote, this._prefs);

  final JanAadhaarRemoteDataSource _remote;
  final PrefsService _prefs;

  String get _portNo => _prefs.selectedLocationCode;

  @override
  Future<List<MpDataItem>> getUnverifiedFarmers() {
    return safeApiCall(() async {
      final response = await _remote.getActiveFarmers();
      final list = response.mpData;
      if (list == null) {
        throw ServerException(
          message: response.errorMsg?.isNotEmpty == true
              ? response.errorMsg!
              : 'No farmers found',
        );
      }
      return list.where((e) => (e.janAadharNoVerified ?? '') == '0').toList();
    });
  }

  @override
  Future<List<MpDataItem>> getVerifiedFarmers() {
    return safeApiCall(() async {
      final response = await _remote.getActiveFarmers();
      final list = response.mpData;
      if (list == null) {
        throw ServerException(
          message: response.errorMsg?.isNotEmpty == true
              ? response.errorMsg!
              : 'No farmers found',
        );
      }
      return list
          .where((e) => (e.janAadharNoVerified1 ?? '').toUpperCase() == 'Y')
          .toList();
    });
  }

  @override
  Future<({List<JanMemberItem> members, String? transactionId, String? tid})>
  getMembers({required String janAadharId}) {
    return safeApiCall(() async {
      final response = await _remote.getMemberList(
        janAadharId: janAadharId,
        portNo: _portNo,
      );
      final body = response.response;
      final members = body?.data ?? const <JanMemberItem>[];
      if (members.isEmpty) {
        throw ServerException(
          message: body?.message?.isNotEmpty == true
              ? body!.message!
              : 'No record found for this Jan Aadhaar Number',
        );
      }
      return (
        members: members,
        transactionId: body?.transactionId,
        tid: body?.tid,
      );
    });
  }

  @override
  Future<({String transactionId, String tid})> generateOtp({
    required String janAadharId,
    required String memberId,
  }) {
    return safeApiCall(() async {
      final response = await _remote.generateOtp(
        janAadharId: janAadharId,
        portNo: _portNo,
        memberId: memberId,
      );
      final body = response.response;
      if (body?.status != true) {
        throw ServerException(
          message: body?.message?.isNotEmpty == true
              ? body!.message!
              : 'Unable to generate OTP',
        );
      }
      return (transactionId: body?.transactionId ?? '', tid: body?.tid ?? '');
    });
  }

  @override
  Future<String?> validateOtpAndSave({
    required String mpCode,
    required String transactionId,
    required String memberId,
    required String tid,
    required String otp,
  }) async {
    try {
      final otpResponse = await safeApiCall(
        () => _remote.validateOtp(
          transactionId: transactionId,
          memberId: memberId,
          tid: tid,
          otp: otp,
        ),
      );
      final body = otpResponse.response;
      if (body?.status != true) {
        return body?.message ?? 'OTP validation failed';
      }
      final member = body?.data?.firstOrNull;
      if (member == null) {
        return 'OTP validation failed';
      }
      final save = await safeApiCall(
        () => _remote.saveVerify(
          mpCode: mpCode,
          jsonData: janVerifyJsonData(member),
        ),
      );
      if ((save.response ?? '').toLowerCase() == 'success') {
        return null;
      }
      return save.error ?? save.response ?? 'Unable to save verification';
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }

  @override
  Future<String?> unVerify({required String mpCode}) async {
    try {
      final response = await safeApiCall(
        () => _remote.unVerify(mpCode: mpCode),
      );
      if ((response.response ?? '').toLowerCase() == 'success') {
        return null;
      }
      return response.error ??
          response.response ??
          'Unable to invalidate Jan Aadhaar';
    } catch (e) {
      return ErrorHandler.mapExceptionToFailure(e).message;
    }
  }
}
