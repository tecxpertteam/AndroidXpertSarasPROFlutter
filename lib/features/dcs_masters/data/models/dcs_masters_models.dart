import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'dcs_masters_models.freezed.dart';
part 'dcs_masters_models.g.dart';

@freezed
abstract class DcsMasterDetailResponse with _$DcsMasterDetailResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsMasterDetailResponse({
    @JsonKey(name: 'VSPVLCMasterGetData') List<DcsMasterDetail>? data,
    @JsonKey(name: 'Error') String? error,
  }) = _DcsMasterDetailResponse;

  factory DcsMasterDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$DcsMasterDetailResponseFromJson(json);
}

@freezed
abstract class DcsMasterDetail with _$DcsMasterDetail {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsMasterDetail({
    @JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,
    @JsonKey(name: 'Vendor_Name') String? vendorName,
    @JsonKey(name: 'VLC_Name') String? vlcName,
    @JsonKey(name: 'Phone1') String? phone1,
    @JsonKey(name: 'NoOfFarmer') String? noOfFarmer,
    @JsonKey(name: 'MCC') String? mcc,
    @JsonKey(name: 'MCC_NAME') String? mccName,
    @JsonKey(name: 'Active') String? active,
    @JsonKey(name: 'Manual_Farmer_Collection') String? manualFarmerCollection,
    @JsonKey(name: 'Result') String? result,
  }) = _DcsMasterDetail;

  factory DcsMasterDetail.fromJson(Map<String, dynamic> json) =>
      _$DcsMasterDetailFromJson(json);
}

@freezed
abstract class MccListResponse with _$MccListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MccListResponse({
    @JsonKey(name: 'MCCGetList') List<MccListItem>? items,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _MccListResponse;

  factory MccListResponse.fromJson(Map<String, dynamic> json) =>
      _$MccListResponseFromJson(json);
}

@freezed
abstract class MccListItem with _$MccListItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MccListItem({
    @JsonKey(name: 'MCC_NAME') String? mccName,
    @JsonKey(name: 'MCC_Code') String? mccCode,
    @JsonKey(name: 'Result') String? result,
  }) = _MccListItem;

  factory MccListItem.fromJson(Map<String, dynamic> json) =>
      _$MccListItemFromJson(json);
}

@freezed
abstract class DcsMasterSaveResponse with _$DcsMasterSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsMasterSaveResponse({
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Error') String? error,
  }) = _DcsMasterSaveResponse;

  factory DcsMasterSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$DcsMasterSaveResponseFromJson(json);
}
