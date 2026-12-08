import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'approved_dbt_models.freezed.dart';
part 'approved_dbt_models.g.dart';

@freezed
abstract class ApproveBulkResponse with _$ApproveBulkResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ApproveBulkResponse({
    @JsonKey(name: 'MPIncentiveEntryGetDataBulk') List<BulkFarmerItem>? farmers,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _ApproveBulkResponse;

  factory ApproveBulkResponse.fromJson(Map<String, dynamic> json) =>
      _$ApproveBulkResponseFromJson(json);
}

@freezed
abstract class BulkFarmerItem with _$BulkFarmerItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BulkFarmerItem({
    @JsonKey(name: 'Status') String? status,
    @JsonKey(name: 'MP_Name') String? mpName,
    @JsonKey(name: 'MP_Code') String? mpCode,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'ActualQty') String? actualQty,
    @JsonKey(name: 'Father_Name') String? fatherName,
    @JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,
    @JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,
    @JsonKey(name: 'Gender') String? gender,
    @JsonKey(name: 'Telphone') String? telephone,
    @JsonKey(name: 'Result') String? result,
  }) = _BulkFarmerItem;

  factory BulkFarmerItem.fromJson(Map<String, dynamic> json) =>
      _$BulkFarmerItemFromJson(json);
}

@freezed
abstract class BulkSaveResponse with _$BulkSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BulkSaveResponse({
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Error') String? error,
  }) = _BulkSaveResponse;

  factory BulkSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$BulkSaveResponseFromJson(json);
}

@freezed
abstract class DayWiseApproveResponse with _$DayWiseApproveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DayWiseApproveResponse({
    @JsonKey(name: 'Loving') List<DayWiseApproveItem>? loving,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _DayWiseApproveResponse;

  factory DayWiseApproveResponse.fromJson(Map<String, dynamic> json) =>
      _$DayWiseApproveResponseFromJson(json);
}

@freezed
abstract class DayWiseApproveItem with _$DayWiseApproveItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DayWiseApproveItem({
    @JsonKey(name: 'Result') bool? result,
    @JsonKey(name: 'Response_Code') String? responseCode,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _DayWiseApproveItem;

  factory DayWiseApproveItem.fromJson(Map<String, dynamic> json) =>
      _$DayWiseApproveItemFromJson(json);
}
