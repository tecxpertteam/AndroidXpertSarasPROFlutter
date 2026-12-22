import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'farmer_registration_models.freezed.dart';
part 'farmer_registration_models.g.dart';

@freezed
abstract class FarmerListResponse with _$FarmerListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerListResponse({
    @JsonKey(name: 'MPData') List<FarmerListItem>? mpData,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _FarmerListResponse;

  factory FarmerListResponse.fromJson(Map<String, dynamic> json) =>
      _$FarmerListResponseFromJson(json);
}

@freezed
abstract class FarmerListItem with _$FarmerListItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerListItem({
    @JsonKey(name: 'Status') String? status,
    @JsonKey(name: 'MP_Name') String? mpName,
    @JsonKey(name: 'MP_Code') String? mpCode,
    @JsonKey(name: 'Father_Name') String? fatherName,
    @JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,
    @JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,
    @JsonKey(name: 'Gender') String? gender,
    @JsonKey(name: 'Telphone') String? telphone,
    @JsonKey(name: 'BankName') String? bankName,
    @JsonKey(name: 'IFCICode') String? ifscCode,
    @JsonKey(name: 'AccountNO') String? accountNo,
    @JsonKey(name: 'JA_nameEng') String? jaNameEng,
    @JsonKey(name: 'JA_acc') String? jaAcc,
    @JsonKey(name: 'JA_bankName') String? jaBankName,
    @JsonKey(name: 'JA_mobile') String? jaMobile,
    @JsonKey(name: 'JA_ifsc') String? jaIfsc,
    @JsonKey(name: 'Jan_Aadhar_No_Verified1') String? janVerified1,
    @JsonKey(name: 'Jan_Aadhar_No_Verified') String? janVerified,
    @JsonKey(name: 'Result') String? result,
  }) = _FarmerListItem;

  factory FarmerListItem.fromJson(Map<String, dynamic> json) =>
      _$FarmerListItemFromJson(json);
}

@freezed
abstract class FarmerDetailResponse with _$FarmerDetailResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerDetailResponse({
    @JsonKey(name: 'MPData') List<FarmerDetailItem>? mpData,
    @JsonKey(name: 'Error') String? error,
  }) = _FarmerDetailResponse;

  factory FarmerDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$FarmerDetailResponseFromJson(json);
}

@freezed
abstract class FarmerDetailItem with _$FarmerDetailItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerDetailItem({
    @JsonKey(name: 'BankName') String? bankName,
    @JsonKey(name: 'REVENUE_VILLAGE_CODE') String? revenueVillageCode,
    @JsonKey(name: 'District_Name') String? districtName,
    @JsonKey(name: 'BLOCK_NAME') String? blockName,
    @JsonKey(name: 'MP_NAME') String? mpName,
    @JsonKey(name: 'AccountNO') String? accountNo,
    @JsonKey(name: 'VIDHAN_SABHA_NAME') String? vidhanSabhaName,
    @JsonKey(name: 'PANCHAYAT_SAMITI_CODE') String? panchayatSamitiCode,
    @JsonKey(name: 'Gender') String? gender,
    @JsonKey(name: 'Telphone') String? telphone,
    @JsonKey(name: 'Add1') String? add1,
    @JsonKey(name: 'Add2') String? add2,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'MP_CODE_VLC_UPLOADER') String? mpCodeVlcUploader,
    @JsonKey(name: 'DISTRICT_Code') String? districtCode,
    @JsonKey(name: 'Father_Name') String? fatherName,
    @JsonKey(name: 'PANCHAYAT_SAMITI_NAME') String? panchayatSamitiName,
    @JsonKey(name: 'GRAMPANCHAYAT_CODE') String? gramPanchayatCode,
    @JsonKey(name: 'InActive') String? inActive,
    @JsonKey(name: 'IsDBTDone') String? isDbtDone,
    @JsonKey(name: 'CAST_CATEGORY_CODE') String? castCategoryCode,
    @JsonKey(name: 'Age') String? age,
    @JsonKey(name: 'AadharNo') String? aadharNo,
    @JsonKey(name: 'VIDHAN_SABHA_CODE') String? vidhanSabhaCode,
    @JsonKey(name: 'GRAMPANCHAYAT_NAME') String? gramPanchayatName,
    @JsonKey(name: 'Zone_Name') String? zoneName,
    @JsonKey(name: 'REVENUE_VILLAGE_NAME') String? revenueVillageName,
    @JsonKey(name: 'MP_Name_Hindi') String? mpNameHindi,
    @JsonKey(name: 'BLOCK_CODE') String? blockCode,
    @JsonKey(name: 'IFCICode') String? ifscCode,
    @JsonKey(name: 'Zone_Code') String? zoneCode,
    @JsonKey(name: 'CAST_CATEGORY_NAME') String? castCategoryName,
    @JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,
    @JsonKey(name: 'Jan_Aadhar_No_Verified1') String? janVerified1,
    @JsonKey(name: 'Jan_Aadhar_No_Verified') String? janVerified,
    @JsonKey(name: 'JA_acc') String? jaAcc,
    @JsonKey(name: 'JA_ifsc') String? jaIfsc,
    @JsonKey(name: 'JA_bankName') String? jaBankName,
  }) = _FarmerDetailItem;

  factory FarmerDetailItem.fromJson(Map<String, dynamic> json) =>
      _$FarmerDetailItemFromJson(json);
}

@freezed
abstract class MasterOption with _$MasterOption {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MasterOption({
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'Result') String? result,
  }) = _MasterOption;

  factory MasterOption.fromJson(Map<String, dynamic> json) =>
      _$MasterOptionFromJson(json);
}

@freezed
abstract class FarmerSaveResponse with _$FarmerSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerSaveResponse({
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Error') String? error,
  }) = _FarmerSaveResponse;

  factory FarmerSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$FarmerSaveResponseFromJson(json);
}

@freezed
abstract class BankDetailResponse with _$BankDetailResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BankDetailResponse({
    @JsonKey(name: 'Loving') List<BankDetailItem>? loving,
  }) = _BankDetailResponse;

  factory BankDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$BankDetailResponseFromJson(json);
}

@freezed
abstract class BankDetailItem with _$BankDetailItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BankDetailItem({
    @JsonKey(name: 'BANK') String? bank,
    @JsonKey(name: 'BRANCH') String? branch,
    @JsonKey(name: 'IFSC') String? ifsc,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'CITY') String? city,
    @JsonKey(name: 'STATE') String? state,
    @JsonKey(name: 'ADDRESS') String? address,
  }) = _BankDetailItem;

  factory BankDetailItem.fromJson(Map<String, dynamic> json) =>
      _$BankDetailItemFromJson(json);
}

/// Payload for [MPMasterSaveData] — field names match native @Field.
class FarmerSaveRequest {
  const FarmerSaveRequest({
    required this.mpUploaderCode,
    required this.mpName,
    required this.fatherName,
    required this.gender,
    required this.address1,
    required this.aadharNo,
    required this.bankName,
    required this.bankAcNo,
    required this.bankIfsc,
    required this.telphone,
    required this.mpCode,
    required this.inActive,
    required this.mpNameHindi,
    required this.mpJanAadharNo,
    required this.age,
    required this.castCategory,
    required this.districtCode,
    required this.zoneCode,
    required this.blockCode,
    required this.revenueVillageCode,
    required this.gramPanchayatCode,
    required this.panchayatSamitiCode,
    required this.vidhanSabhaCode,
    required this.latitude,
    required this.longitude,
    required this.androidSecureId,
    required this.deviceMfg,
    required this.osVersion,
  });

  final String mpUploaderCode;
  final String mpName;
  final String fatherName;
  final String gender;
  final String address1;
  final String aadharNo;
  final String bankName;
  final String bankAcNo;
  final String bankIfsc;
  final String telphone;
  final String mpCode;
  final String inActive;
  final String mpNameHindi;
  final String mpJanAadharNo;
  final String age;
  final String castCategory;
  final String districtCode;
  final String zoneCode;
  final String blockCode;
  final String revenueVillageCode;
  final String gramPanchayatCode;
  final String panchayatSamitiCode;
  final String vidhanSabhaCode;
  final String latitude;
  final String longitude;
  final String androidSecureId;
  final String deviceMfg;
  final String osVersion;
}
