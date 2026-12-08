import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'dbt_entry_models.freezed.dart';
part 'dbt_entry_models.g.dart';

@freezed
abstract class PaymentCycleResponse with _$PaymentCycleResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory PaymentCycleResponse({
    @JsonKey(name: 'MPIncentiveEntryGetPaymentCycle')
    List<PaymentCycleItem>? paymentCycle,
    @JsonKey(name: 'Error') String? error,
  }) = _PaymentCycleResponse;

  factory PaymentCycleResponse.fromJson(Map<String, dynamic> json) =>
      _$PaymentCycleResponseFromJson(json);
}

@freezed
abstract class PaymentCycleItem with _$PaymentCycleItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory PaymentCycleItem({
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Result') String? result,
  }) = _PaymentCycleItem;

  factory PaymentCycleItem.fromJson(Map<String, dynamic> json) =>
      _$PaymentCycleItemFromJson(json);
}

@freezed
abstract class MpActiveListResponse with _$MpActiveListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MpActiveListResponse({
    @JsonKey(name: 'MPData') List<MpDataItem>? mpData,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _MpActiveListResponse;

  factory MpActiveListResponse.fromJson(Map<String, dynamic> json) =>
      _$MpActiveListResponseFromJson(json);
}

@freezed
abstract class MpDataItem with _$MpDataItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MpDataItem({
    @JsonKey(name: 'Status') String? status,
    @JsonKey(name: 'MP_Name') String? mpName,
    @JsonKey(name: 'MP_Code') String? mpCode,
    @JsonKey(name: 'Father_Name') String? fatherName,
    @JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,
    @JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,
    @JsonKey(name: 'Gender') String? gender,
    @JsonKey(name: 'Telphone') String? telephone,
    @JsonKey(name: 'Jan_Aadhar_No_Verified') String? janAadharNoVerified,
    @JsonKey(name: 'Jan_Aadhar_No_Verified1') String? janAadharNoVerified1,
    @JsonKey(name: 'Result') String? result,
  }) = _MpDataItem;

  factory MpDataItem.fromJson(Map<String, dynamic> json) =>
      _$MpDataItemFromJson(json);
}

@freezed
abstract class MpIncentiveBilledResponse with _$MpIncentiveBilledResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MpIncentiveBilledResponse({
    @JsonKey(name: 'MPIncentiveEntryGetBilledQty')
    List<BilledQtyItem>? billedQty,
    @JsonKey(name: 'Error') String? error,
  }) = _MpIncentiveBilledResponse;

  factory MpIncentiveBilledResponse.fromJson(Map<String, dynamic> json) =>
      _$MpIncentiveBilledResponseFromJson(json);
}

@freezed
abstract class BilledQtyItem with _$BilledQtyItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BilledQtyItem({
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'PK_Id') int? pkId,
    @JsonKey(name: 'Reco_Staus') int? status,
    @JsonKey(name: 'Result') String? result,
  }) = _BilledQtyItem;

  factory BilledQtyItem.fromJson(Map<String, dynamic> json) =>
      _$BilledQtyItemFromJson(json);
}

@freezed
abstract class MpIncentiveEntryResponse with _$MpIncentiveEntryResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MpIncentiveEntryResponse({
    @JsonKey(name: 'Loving') List<IncentiveLovingItem>? loving,
  }) = _MpIncentiveEntryResponse;

  factory MpIncentiveEntryResponse.fromJson(Map<String, dynamic> json) =>
      _$MpIncentiveEntryResponseFromJson(json);
}

@freezed
abstract class IncentiveLovingItem with _$IncentiveLovingItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory IncentiveLovingItem({
    @JsonKey(name: 'Response_Code') List<QtyResponseItem>? responseCode,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _IncentiveLovingItem;

  factory IncentiveLovingItem.fromJson(Map<String, dynamic> json) =>
      _$IncentiveLovingItemFromJson(json);
}

@freezed
abstract class QtyResponseItem with _$QtyResponseItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory QtyResponseItem({
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'ActualQty') String? actualQty,
    @JsonKey(name: 'Result') String? result,
  }) = _QtyResponseItem;

  factory QtyResponseItem.fromJson(Map<String, dynamic> json) =>
      _$QtyResponseItemFromJson(json);
}

@freezed
abstract class SubmitResponse with _$SubmitResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory SubmitResponse({
    @JsonKey(name: 'Loving') List<SubmitLovingItem>? loving,
  }) = _SubmitResponse;

  factory SubmitResponse.fromJson(Map<String, dynamic> json) =>
      _$SubmitResponseFromJson(json);
}

@freezed
abstract class SubmitLovingItem with _$SubmitLovingItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory SubmitLovingItem({
    @JsonKey(name: 'Response_Code') List<SummaryCodeItem>? responseCode,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _SubmitLovingItem;

  factory SubmitLovingItem.fromJson(Map<String, dynamic> json) =>
      _$SubmitLovingItemFromJson(json);
}

@freezed
abstract class DbtDeleteResponse with _$DbtDeleteResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DbtDeleteResponse({
    @JsonKey(name: 'Loving') List<SubmitLovingItem>? loving,
  }) = _DbtDeleteResponse;

  factory DbtDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$DbtDeleteResponseFromJson(json);
}

@freezed
abstract class SummaryResponse with _$SummaryResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory SummaryResponse({
    @JsonKey(name: 'Loving') List<SummaryLovingItem>? loving,
  }) = _SummaryResponse;

  factory SummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$SummaryResponseFromJson(json);
}

@freezed
abstract class SummaryLovingItem with _$SummaryLovingItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory SummaryLovingItem({
    @JsonKey(name: 'Response_Code') List<SummaryCodeItem>? responseCode,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _SummaryLovingItem;

  factory SummaryLovingItem.fromJson(Map<String, dynamic> json) =>
      _$SummaryLovingItemFromJson(json);
}

@freezed
abstract class SummaryCodeItem with _$SummaryCodeItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory SummaryCodeItem({
    @JsonKey(name: 'Samples') String? samples,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'Amount') String? amount,
    @JsonKey(name: 'Result') String? result,
  }) = _SummaryCodeItem;

  factory SummaryCodeItem.fromJson(Map<String, dynamic> json) =>
      _$SummaryCodeItemFromJson(json);
}
