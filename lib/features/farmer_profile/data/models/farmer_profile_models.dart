import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'farmer_profile_models.freezed.dart';
part 'farmer_profile_models.g.dart';

@freezed
abstract class FarmerProfileResponse with _$FarmerProfileResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerProfileResponse({
    @JsonKey(name: 'VSPVLCMasterGetFarmerData') List<FarmerProfileItem>? rows,
    @JsonKey(name: 'Error') String? error,
  }) = _FarmerProfileResponse;

  factory FarmerProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$FarmerProfileResponseFromJson(json);
}

@freezed
abstract class FarmerProfileItem with _$FarmerProfileItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerProfileItem({
    @JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcUploaderCode,
    @JsonKey(name: 'VLC_Name') String? vlcName,
    @JsonKey(name: 'MP_Code_VLC_Uploader') String? mpUploaderCode,
    @JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,
    @JsonKey(name: 'Jan_Aadhar_No_Verified') String? janAadharVerified,
    @JsonKey(name: 'BankBranch') String? bankBranch,
    @JsonKey(name: 'PayeeName') String? payeeName,
    @JsonKey(name: 'BankName') String? bankName,
    @JsonKey(name: 'AccountNO') String? accountNo,
    @JsonKey(name: 'IFCICode') String? ifscCode,
    @JsonKey(name: 'Gender') String? gender,
    @JsonKey(name: 'Add1') String? address1,
    @JsonKey(name: 'Add2') String? address2,
    @JsonKey(name: 'DISTRICT_Code') String? districtCode,
    @JsonKey(name: 'Zone_Code') String? zoneCode,
    @JsonKey(name: 'BLOCK_CODE') String? blockCode,
    @JsonKey(name: 'REVENUE_VILLAGE_CODE') String? revenueVillageCode,
    @JsonKey(name: 'GRAMPANCHAYAT_CODE') String? gramPanchayatCode,
    @JsonKey(name: 'PANCHAYAT_SAMITI_CODE') String? panchayatSamitiCode,
    @JsonKey(name: 'VIDHAN_SABHA_CODE') String? vidhanSabhaCode,
    @JsonKey(name: 'Village_Code') String? villageCode,
    @JsonKey(name: 'CAST_CATEGORY_CODE') String? castCode,
    @JsonKey(name: 'JA_caste') String? caste,
    @JsonKey(name: 'JA_aadhar') String? jaAadhar,
    @JsonKey(name: 'JA_mobile') String? mobile,
    @JsonKey(name: 'DISTRICT_NAME') String? districtName,
    @JsonKey(name: 'BLOCK_NAME') String? blockName,
    @JsonKey(name: 'GRAMPANCHAYAT_NAME') String? gramPanchayatName,
    @JsonKey(name: 'Zone_Name') String? zoneName,
  }) = _FarmerProfileItem;

  factory FarmerProfileItem.fromJson(Map<String, dynamic> json) =>
      _$FarmerProfileItemFromJson(json);
}
