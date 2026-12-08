import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../../data/models/jan_aadhaar_models.dart';

abstract class JanAadhaarRepository {
  /// Farmers with `Jan_Aadhar_No_Verified == "0"`.
  Future<List<MpDataItem>> getUnverifiedFarmers();

  /// Farmers with `Jan_Aadhar_No_Verified1 == "Y"`.
  Future<List<MpDataItem>> getVerifiedFarmers();

  Future<({List<JanMemberItem> members, String? transactionId, String? tid})>
  getMembers({required String janAadharId});

  Future<({String transactionId, String tid})> generateOtp({
    required String janAadharId,
    required String memberId,
  });

  /// Validates OTP, saves verify JSON, returns null on success.
  Future<String?> validateOtpAndSave({
    required String mpCode,
    required String transactionId,
    required String memberId,
    required String tid,
    required String otp,
  });

  /// Returns null on success.
  Future<String?> unVerify({required String mpCode});
}
