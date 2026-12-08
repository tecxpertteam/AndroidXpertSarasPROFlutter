import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'dcs_profile_models.freezed.dart';
part 'dcs_profile_models.g.dart';

@freezed
abstract class DcsProfileResponse with _$DcsProfileResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsProfileResponse({
    @JsonKey(name: 'VSPVLCMasterGetData') List<DcsProfileDetail>? data,
    @JsonKey(name: 'Error') String? error,
  }) = _DcsProfileResponse;

  factory DcsProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$DcsProfileResponseFromJson(json);
}

@freezed
abstract class DcsProfileDetail with _$DcsProfileDetail {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsProfileDetail({
    @JsonKey(name: 'VLC_Code') String? vlcCode,
    @JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,
    @JsonKey(name: 'VLC_Name') String? vlcName,
    @JsonKey(name: 'Vendor_Name') String? vendorName,
    @JsonKey(name: 'MCC') String? mcc,
    @JsonKey(name: 'MCC_NAME') String? mccName,
    @JsonKey(name: 'Phone1') String? phone1,
    @JsonKey(name: 'Gender') String? gender,
    @JsonKey(name: 'Zone_Code') String? zoneCode,
    @JsonKey(name: 'Zone_Name') String? zoneName,
    @JsonKey(name: 'isOwnBMC') String? isOwnBmc,
    @JsonKey(name: 'Bank_Name') String? bankName,
    @JsonKey(name: 'Branch_Name') String? branchName,
    @JsonKey(name: 'Account_No') String? accountNo,
    @JsonKey(name: 'BankBranch2') String? bankBranch2,
    @JsonKey(name: 'AccNo2') String? accNo2,
    @JsonKey(name: 'PAN') String? pan,
    @JsonKey(name: 'SupervisorOrRPName') String? supervisorOrRpName,
    @JsonKey(name: 'REVENUE_VILLAGE_NAME') String? revenueVillageName,
    @JsonKey(name: 'GRAMPANCHAYAT_Name') String? gramPanchayatName,
    @JsonKey(name: 'VIDHAN_SABHA_NAME') String? vidhanSabhaName,
    @JsonKey(name: 'Latitude') String? latitude,
    @JsonKey(name: 'Longitude') String? longitude,
    @JsonKey(name: 'File_Info') String? fileInfo,
    @JsonKey(name: 'IsAMCU') String? isAmcu,
    @JsonKey(name: 'BrandName') String? amcuBrandName,

    /// Native API typo: SerailNo
    @JsonKey(name: 'SerailNo') String? amcuSerialNo,
    @JsonKey(name: 'AMCU_FILE_INFO') String? amcuFileInfo,
    @JsonKey(name: 'AMCU_FILE_LATITUDE') String? amcuFileLatitude,
    @JsonKey(name: 'AMCU_FILE_LONGITUDE') String? amcuFileLongitude,
    @JsonKey(name: 'AMCU_EXTRA_1') String? amcuExtra1,
    @JsonKey(name: 'AMCU_EXTRA_2') String? amcuExtra2,
    @JsonKey(name: 'AMCU_EXTRA_3') String? amcuExtra3,
    @JsonKey(name: 'IsWeighing') String? isWeighing,
    @JsonKey(name: 'Weighing_BrandName') String? weighingBrandName,
    @JsonKey(name: 'Weighing_SerailNo') String? weighingSerialNo,
    @JsonKey(name: 'Weighing_FILE_INFO') String? weighingFileInfo,
    @JsonKey(name: 'Weighing_FILE_LATITUDE') String? weighingFileLatitude,
    @JsonKey(name: 'Weighing_FILE_LONGITUDE') String? weighingFileLongitude,
    @JsonKey(name: 'Weighing_EXTRA_1') String? weighingExtra1,
    @JsonKey(name: 'Weighing_EXTRA_2') String? weighingExtra2,
    @JsonKey(name: 'Weighing_EXTRA_3') String? weighingExtra3,
    @JsonKey(name: 'Result') String? result,
  }) = _DcsProfileDetail;

  factory DcsProfileDetail.fromJson(Map<String, dynamic> json) =>
      _$DcsProfileDetailFromJson(json);
}

@freezed
abstract class AmcuBrandListResponse with _$AmcuBrandListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory AmcuBrandListResponse({
    @JsonKey(name: 'GetAMCUList') List<AmcuBrandItem>? items,
  }) = _AmcuBrandListResponse;

  factory AmcuBrandListResponse.fromJson(Map<String, dynamic> json) =>
      _$AmcuBrandListResponseFromJson(json);
}

@freezed
abstract class WeighingBrandListResponse with _$WeighingBrandListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory WeighingBrandListResponse({
    @JsonKey(name: 'GetWeighingBrandsList') List<AmcuBrandItem>? items,
  }) = _WeighingBrandListResponse;

  factory WeighingBrandListResponse.fromJson(Map<String, dynamic> json) =>
      _$WeighingBrandListResponseFromJson(json);
}

@freezed
abstract class AmcuBrandItem with _$AmcuBrandItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory AmcuBrandItem({
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'Result') String? result,
  }) = _AmcuBrandItem;

  factory AmcuBrandItem.fromJson(Map<String, dynamic> json) =>
      _$AmcuBrandItemFromJson(json);
}

@freezed
abstract class DcsProfileSaveResponse with _$DcsProfileSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsProfileSaveResponse({
    @JsonKey(name: 'Loving') List<DcsProfileSaveItem>? loving,
    @JsonKey(name: 'rows') List<DcsProfileSaveItem>? rows,
  }) = _DcsProfileSaveResponse;

  factory DcsProfileSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$DcsProfileSaveResponseFromJson(json);
}

@freezed
abstract class DcsProfileSaveItem with _$DcsProfileSaveItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsProfileSaveItem({
    @JsonKey(name: 'Response_Code') String? responseCode,
    @JsonKey(name: 'Result') String? result,
  }) = _DcsProfileSaveItem;

  factory DcsProfileSaveItem.fromJson(Map<String, dynamic> json) =>
      _$DcsProfileSaveItemFromJson(json);
}
