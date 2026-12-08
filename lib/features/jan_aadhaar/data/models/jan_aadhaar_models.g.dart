// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jan_aadhaar_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JanMemberListResponse _$JanMemberListResponseFromJson(
  Map<String, dynamic> json,
) => _JanMemberListResponse(
  response: json['response'] == null
      ? null
      : JanMemberListBody.fromJson(json['response'] as Map<String, dynamic>),
);

Map<String, dynamic> _$JanMemberListResponseToJson(
  _JanMemberListResponse instance,
) => <String, dynamic>{'response': instance.response};

_JanMemberListBody _$JanMemberListBodyFromJson(Map<String, dynamic> json) =>
    _JanMemberListBody(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => JanMemberItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: const AsmxStringConverter().fromJson(json['message']),
      transactionId: const AsmxStringConverter().fromJson(
        json['transactionId'],
      ),
      tid: const AsmxStringConverter().fromJson(json['tid']),
      status: const AsmxStringConverter().fromJson(json['status']),
    );

Map<String, dynamic> _$JanMemberListBodyToJson(
  _JanMemberListBody instance,
) => <String, dynamic>{
  'data': instance.data,
  'message': const AsmxStringConverter().toJson(instance.message),
  'transactionId': const AsmxStringConverter().toJson(instance.transactionId),
  'tid': const AsmxStringConverter().toJson(instance.tid),
  'status': const AsmxStringConverter().toJson(instance.status),
};

_JanMemberItem _$JanMemberItemFromJson(Map<String, dynamic> json) =>
    _JanMemberItem(
      nameEn: const AsmxStringConverter().fromJson(json['NAME_EN']),
      memberId: const AsmxStringConverter().fromJson(json['MEMBER_ID']),
      memberType: const AsmxStringConverter().fromJson(json['MEMBER_TYPE']),
    );

Map<String, dynamic> _$JanMemberItemToJson(_JanMemberItem instance) =>
    <String, dynamic>{
      'NAME_EN': const AsmxStringConverter().toJson(instance.nameEn),
      'MEMBER_ID': const AsmxStringConverter().toJson(instance.memberId),
      'MEMBER_TYPE': const AsmxStringConverter().toJson(instance.memberType),
    };

_JanOtpResponse _$JanOtpResponseFromJson(Map<String, dynamic> json) =>
    _JanOtpResponse(
      response: json['response'] == null
          ? null
          : JanOtpBody.fromJson(json['response'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$JanOtpResponseToJson(_JanOtpResponse instance) =>
    <String, dynamic>{'response': instance.response};

_JanOtpBody _$JanOtpBodyFromJson(Map<String, dynamic> json) => _JanOtpBody(
  message: const AsmxStringConverter().fromJson(json['message']),
  transactionId: const AsmxStringConverter().fromJson(json['transactionId']),
  tid: const AsmxStringConverter().fromJson(json['tid']),
  status: const AsmxBoolConverter().fromJson(json['status']),
);

Map<String, dynamic> _$JanOtpBodyToJson(
  _JanOtpBody instance,
) => <String, dynamic>{
  'message': const AsmxStringConverter().toJson(instance.message),
  'transactionId': const AsmxStringConverter().toJson(instance.transactionId),
  'tid': const AsmxStringConverter().toJson(instance.tid),
  'status': const AsmxBoolConverter().toJson(instance.status),
};

_JanValidateOtpResponse _$JanValidateOtpResponseFromJson(
  Map<String, dynamic> json,
) => _JanValidateOtpResponse(
  response: json['response'] == null
      ? null
      : JanValidateOtpBody.fromJson(json['response'] as Map<String, dynamic>),
);

Map<String, dynamic> _$JanValidateOtpResponseToJson(
  _JanValidateOtpResponse instance,
) => <String, dynamic>{'response': instance.response};

_JanValidateOtpBody _$JanValidateOtpBodyFromJson(Map<String, dynamic> json) =>
    _JanValidateOtpBody(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => JanVerifiedMember.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: const AsmxStringConverter().fromJson(json['message']),
      status: const AsmxBoolConverter().fromJson(json['status']),
    );

Map<String, dynamic> _$JanValidateOtpBodyToJson(_JanValidateOtpBody instance) =>
    <String, dynamic>{
      'data': instance.data,
      'message': const AsmxStringConverter().toJson(instance.message),
      'status': const AsmxBoolConverter().toJson(instance.status),
    };

_JanVerifiedMember _$JanVerifiedMemberFromJson(
  Map<String, dynamic> json,
) => _JanVerifiedMember(
  nameEn: const AsmxStringConverter().fromJson(json['NAME_EN']),
  nameLl: const AsmxStringConverter().fromJson(json['NAME_LL']),
  srdrMid: const AsmxStringConverter().fromJson(json['SRDR_MID']),
  fatherNameEn: const AsmxStringConverter().fromJson(json['FATHER_NAME_EN']),
  fatherNameLl: const AsmxStringConverter().fromJson(json['FATHER_NAME_LL']),
  dob: const AsmxStringConverter().fromJson(json['DOB']),
  motherNameEn: const AsmxStringConverter().fromJson(json['MOTHER_NAME_EN']),
  motherNameLl: const AsmxStringConverter().fromJson(json['MOTHER_NAME_LL']),
  caste: const AsmxStringConverter().fromJson(json['CAST']),
  gender: const AsmxStringConverter().fromJson(json['GENDER']),
  maritalStatus: const AsmxStringConverter().fromJson(json['MARITAL_STATUS']),
  spouseNameEn: const AsmxStringConverter().fromJson(json['SPOUCE_NAME_EN']),
  spouseNameLl: const AsmxStringConverter().fromJson(json['SPOUCE_NAME_LL']),
  mobileNo: const AsmxStringConverter().fromJson(json['MOBILE_NO']),
  email: const AsmxStringConverter().fromJson(json['EMAIL']),
  isOrphan: const AsmxStringConverter().fromJson(json['IS_ORPHAN']),
  bank: const AsmxStringConverter().fromJson(json['BANK']),
  accountNo: const AsmxStringConverter().fromJson(json['ACCOUNT_NO']),
  ifscCode: const AsmxStringConverter().fromJson(json['IFSC_CODE']),
  relWithHof: const AsmxStringConverter().fromJson(json['REL_WITH_HOF']),
  panNo: const AsmxStringConverter().fromJson(json['PAN_NO']),
  occupation: const AsmxStringConverter().fromJson(json['OCCUPATION']),
  education: const AsmxStringConverter().fromJson(json['EDUCATION']),
  rghsNo: const AsmxStringConverter().fromJson(json['RGHS_NO']),
  bankBranch: const AsmxStringConverter().fromJson(json['BANK_BRANCH']),
  aadharRefId: const AsmxStringConverter().fromJson(json['AADHAR_REF_ID']),
  categoryDescEng: const AsmxStringConverter().fromJson(
    json['CATEGORY_DESC_ENG'],
  ),
  enrId: const AsmxStringConverter().fromJson(json['ENR_ID']),
  micr: const AsmxStringConverter().fromJson(json['MICR']),
  disabilityType: const AsmxStringConverter().fromJson(json['DISABILITY_TYPE']),
  disabilityPercentage: const AsmxStringConverter().fromJson(
    json['DISABILITY_PERCENTAGE'],
  ),
  age: const AsmxStringConverter().fromJson(json['AGE']),
  isDisability: const AsmxStringConverter().fromJson(json['IS_DISABILITY']),
  familyIncome: const AsmxStringConverter().fromJson(
    json['FAMILY_INCOME_VALUE'],
  ),
  janAadhar: const AsmxStringConverter().fromJson(json['JAN_AADHAR']),
);

Map<String, dynamic> _$JanVerifiedMemberToJson(
  _JanVerifiedMember instance,
) => <String, dynamic>{
  'NAME_EN': const AsmxStringConverter().toJson(instance.nameEn),
  'NAME_LL': const AsmxStringConverter().toJson(instance.nameLl),
  'SRDR_MID': const AsmxStringConverter().toJson(instance.srdrMid),
  'FATHER_NAME_EN': const AsmxStringConverter().toJson(instance.fatherNameEn),
  'FATHER_NAME_LL': const AsmxStringConverter().toJson(instance.fatherNameLl),
  'DOB': const AsmxStringConverter().toJson(instance.dob),
  'MOTHER_NAME_EN': const AsmxStringConverter().toJson(instance.motherNameEn),
  'MOTHER_NAME_LL': const AsmxStringConverter().toJson(instance.motherNameLl),
  'CAST': const AsmxStringConverter().toJson(instance.caste),
  'GENDER': const AsmxStringConverter().toJson(instance.gender),
  'MARITAL_STATUS': const AsmxStringConverter().toJson(instance.maritalStatus),
  'SPOUCE_NAME_EN': const AsmxStringConverter().toJson(instance.spouseNameEn),
  'SPOUCE_NAME_LL': const AsmxStringConverter().toJson(instance.spouseNameLl),
  'MOBILE_NO': const AsmxStringConverter().toJson(instance.mobileNo),
  'EMAIL': const AsmxStringConverter().toJson(instance.email),
  'IS_ORPHAN': const AsmxStringConverter().toJson(instance.isOrphan),
  'BANK': const AsmxStringConverter().toJson(instance.bank),
  'ACCOUNT_NO': const AsmxStringConverter().toJson(instance.accountNo),
  'IFSC_CODE': const AsmxStringConverter().toJson(instance.ifscCode),
  'REL_WITH_HOF': const AsmxStringConverter().toJson(instance.relWithHof),
  'PAN_NO': const AsmxStringConverter().toJson(instance.panNo),
  'OCCUPATION': const AsmxStringConverter().toJson(instance.occupation),
  'EDUCATION': const AsmxStringConverter().toJson(instance.education),
  'RGHS_NO': const AsmxStringConverter().toJson(instance.rghsNo),
  'BANK_BRANCH': const AsmxStringConverter().toJson(instance.bankBranch),
  'AADHAR_REF_ID': const AsmxStringConverter().toJson(instance.aadharRefId),
  'CATEGORY_DESC_ENG': const AsmxStringConverter().toJson(
    instance.categoryDescEng,
  ),
  'ENR_ID': const AsmxStringConverter().toJson(instance.enrId),
  'MICR': const AsmxStringConverter().toJson(instance.micr),
  'DISABILITY_TYPE': const AsmxStringConverter().toJson(
    instance.disabilityType,
  ),
  'DISABILITY_PERCENTAGE': const AsmxStringConverter().toJson(
    instance.disabilityPercentage,
  ),
  'AGE': const AsmxStringConverter().toJson(instance.age),
  'IS_DISABILITY': const AsmxStringConverter().toJson(instance.isDisability),
  'FAMILY_INCOME_VALUE': const AsmxStringConverter().toJson(
    instance.familyIncome,
  ),
  'JAN_AADHAR': const AsmxStringConverter().toJson(instance.janAadhar),
};

_JanSaveResponse _$JanSaveResponseFromJson(Map<String, dynamic> json) =>
    _JanSaveResponse(
      response: const AsmxStringConverter().fromJson(json['Response']),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$JanSaveResponseToJson(_JanSaveResponse instance) =>
    <String, dynamic>{
      'Response': const AsmxStringConverter().toJson(instance.response),
      'Error': const AsmxStringConverter().toJson(instance.error),
    };
