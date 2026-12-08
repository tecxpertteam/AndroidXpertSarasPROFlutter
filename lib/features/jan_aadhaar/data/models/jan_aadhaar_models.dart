import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'jan_aadhaar_models.freezed.dart';
part 'jan_aadhaar_models.g.dart';

@freezed
abstract class JanMemberListResponse with _$JanMemberListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory JanMemberListResponse({
    @JsonKey(name: 'response') JanMemberListBody? response,
  }) = _JanMemberListResponse;

  factory JanMemberListResponse.fromJson(Map<String, dynamic> json) =>
      _$JanMemberListResponseFromJson(json);
}

@freezed
abstract class JanMemberListBody with _$JanMemberListBody {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory JanMemberListBody({
    @JsonKey(name: 'data') List<JanMemberItem>? data,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'transactionId') String? transactionId,
    @JsonKey(name: 'tid') String? tid,
    @JsonKey(name: 'status') String? status,
  }) = _JanMemberListBody;

  factory JanMemberListBody.fromJson(Map<String, dynamic> json) =>
      _$JanMemberListBodyFromJson(json);
}

@freezed
abstract class JanMemberItem with _$JanMemberItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory JanMemberItem({
    @JsonKey(name: 'NAME_EN') String? nameEn,
    @JsonKey(name: 'MEMBER_ID') String? memberId,
    @JsonKey(name: 'MEMBER_TYPE') String? memberType,
  }) = _JanMemberItem;

  factory JanMemberItem.fromJson(Map<String, dynamic> json) =>
      _$JanMemberItemFromJson(json);
}

@freezed
abstract class JanOtpResponse with _$JanOtpResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory JanOtpResponse({
    @JsonKey(name: 'response') JanOtpBody? response,
  }) = _JanOtpResponse;

  factory JanOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$JanOtpResponseFromJson(json);
}

@freezed
abstract class JanOtpBody with _$JanOtpBody {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory JanOtpBody({
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'transactionId') String? transactionId,
    @JsonKey(name: 'tid') String? tid,
    @JsonKey(name: 'status') bool? status,
  }) = _JanOtpBody;

  factory JanOtpBody.fromJson(Map<String, dynamic> json) =>
      _$JanOtpBodyFromJson(json);
}

@freezed
abstract class JanValidateOtpResponse with _$JanValidateOtpResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory JanValidateOtpResponse({
    @JsonKey(name: 'response') JanValidateOtpBody? response,
  }) = _JanValidateOtpResponse;

  factory JanValidateOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$JanValidateOtpResponseFromJson(json);
}

@freezed
abstract class JanValidateOtpBody with _$JanValidateOtpBody {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory JanValidateOtpBody({
    @JsonKey(name: 'data') List<JanVerifiedMember>? data,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'status') bool? status,
  }) = _JanValidateOtpBody;

  factory JanValidateOtpBody.fromJson(Map<String, dynamic> json) =>
      _$JanValidateOtpBodyFromJson(json);
}

@freezed
abstract class JanVerifiedMember with _$JanVerifiedMember {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory JanVerifiedMember({
    @JsonKey(name: 'NAME_EN') String? nameEn,
    @JsonKey(name: 'NAME_LL') String? nameLl,
    @JsonKey(name: 'SRDR_MID') String? srdrMid,
    @JsonKey(name: 'FATHER_NAME_EN') String? fatherNameEn,
    @JsonKey(name: 'FATHER_NAME_LL') String? fatherNameLl,
    @JsonKey(name: 'DOB') String? dob,
    @JsonKey(name: 'MOTHER_NAME_EN') String? motherNameEn,
    @JsonKey(name: 'MOTHER_NAME_LL') String? motherNameLl,
    @JsonKey(name: 'CAST') String? caste,
    @JsonKey(name: 'GENDER') String? gender,
    @JsonKey(name: 'MARITAL_STATUS') String? maritalStatus,
    @JsonKey(name: 'SPOUCE_NAME_EN') String? spouseNameEn,
    @JsonKey(name: 'SPOUCE_NAME_LL') String? spouseNameLl,
    @JsonKey(name: 'MOBILE_NO') String? mobileNo,
    @JsonKey(name: 'EMAIL') String? email,
    @JsonKey(name: 'IS_ORPHAN') String? isOrphan,
    @JsonKey(name: 'BANK') String? bank,
    @JsonKey(name: 'ACCOUNT_NO') String? accountNo,
    @JsonKey(name: 'IFSC_CODE') String? ifscCode,
    @JsonKey(name: 'REL_WITH_HOF') String? relWithHof,
    @JsonKey(name: 'PAN_NO') String? panNo,
    @JsonKey(name: 'OCCUPATION') String? occupation,
    @JsonKey(name: 'EDUCATION') String? education,
    @JsonKey(name: 'RGHS_NO') String? rghsNo,
    @JsonKey(name: 'BANK_BRANCH') String? bankBranch,
    @JsonKey(name: 'AADHAR_REF_ID') String? aadharRefId,
    @JsonKey(name: 'CATEGORY_DESC_ENG') String? categoryDescEng,
    @JsonKey(name: 'ENR_ID') String? enrId,
    @JsonKey(name: 'MICR') String? micr,
    @JsonKey(name: 'DISABILITY_TYPE') String? disabilityType,
    @JsonKey(name: 'DISABILITY_PERCENTAGE') String? disabilityPercentage,
    @JsonKey(name: 'AGE') String? age,
    @JsonKey(name: 'IS_DISABILITY') String? isDisability,
    @JsonKey(name: 'FAMILY_INCOME_VALUE') String? familyIncome,
    @JsonKey(name: 'JAN_AADHAR') String? janAadhar,
  }) = _JanVerifiedMember;

  factory JanVerifiedMember.fromJson(Map<String, dynamic> json) =>
      _$JanVerifiedMemberFromJson(json);
}

@freezed
abstract class JanSaveResponse with _$JanSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory JanSaveResponse({
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Error') String? error,
  }) = _JanSaveResponse;

  factory JanSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$JanSaveResponseFromJson(json);
}

/// Maps OTP-validated member → `JSONData` for MPMasterSaveDataVerifyJanAadharNo.
Map<String, dynamic> janVerifyJsonData(JanVerifiedMember m) {
  return {
    'JA_enrId': m.srdrMid ?? '',
    'JA_janaadhaarId': m.janAadhar ?? '',
    'JA_nameEng': m.nameEn ?? '',
    'JA_nameHnd': m.nameLl ?? '',
    'JA_gender': m.gender ?? '',
    'JA_fnameEng': m.fatherNameEn ?? '',
    'JA_fnameHnd': m.fatherNameLl ?? '',
    'JA_mnameEng': m.motherNameEn ?? '',
    'JA_mnameHnd': m.motherNameLl ?? '',
    'JA_snameEng': m.spouseNameEn ?? '',
    'JA_snameHnd': m.spouseNameLl ?? '',
    'JA_dob': m.dob ?? '',
    'JA_age': m.age ?? '',
    'JA_maritalStatus': m.maritalStatus ?? '',
    'JA_jan_mid': m.srdrMid ?? '',
    'JA_aadhar': '',
    'JA_AADHAR_REF_NO': m.aadharRefId ?? '',
    'JA_eid': m.enrId ?? '',
    'JA_mobile': m.mobileNo ?? '',
    'JA_acc': m.accountNo ?? '',
    'JA_bankName': m.bank ?? '',
    'JA_ifsc': m.ifscCode ?? '',
    'JA_bankBranch': m.bankBranch ?? '',
    'JA_micr': m.micr ?? '',
    'JA_voterId': '',
    'JA_panNo': m.panNo ?? '',
    'JA_passport': '',
    'JA_dlNo': '',
    'JA_email': m.email ?? '',
    'JA_qualification': m.education ?? '',
    'JA_relationTyp': m.relWithHof ?? '',
    'JA_disability': m.isDisability ?? '',
    'JA_income': m.familyIncome ?? '',
    'JA_occupation': m.occupation ?? '',
    'JA_isorphan': m.isOrphan ?? '',
    'JA_isStateGovtEmp': '',
    'JA_rghs_no': m.rghsNo ?? '',
    'JA_disabilityPercentage': m.disabilityPercentage ?? '',
    'JA_disabilityType': m.disabilityType ?? '',
    'JA_categoryDescEng': m.categoryDescEng ?? '',
    'JA_caste': m.caste ?? '',
  };
}
