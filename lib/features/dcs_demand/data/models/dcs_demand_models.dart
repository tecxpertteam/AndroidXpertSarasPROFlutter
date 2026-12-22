import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'dcs_demand_models.freezed.dart';
part 'dcs_demand_models.g.dart';

@freezed
abstract class ItemCodeListResponse with _$ItemCodeListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ItemCodeListResponse({
    @JsonKey(name: 'GetItemCodeList') List<DemandItemCode>? items,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _ItemCodeListResponse;

  factory ItemCodeListResponse.fromJson(Map<String, dynamic> json) =>
      _$ItemCodeListResponseFromJson(json);
}

@freezed
abstract class DemandItemCode with _$DemandItemCode {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DemandItemCode({
    @JsonKey(name: 'Item') String? item,
    @JsonKey(name: 'ItemDesc') String? itemDesc,
    @JsonKey(name: 'Short_Description') String? shortDescription,
    @JsonKey(name: 'UOM_Code') String? uomCode,
    @JsonKey(name: 'Result') String? result,
  }) = _DemandItemCode;

  factory DemandItemCode.fromJson(Map<String, dynamic> json) =>
      _$DemandItemCodeFromJson(json);
}

@freezed
abstract class ItemPriceResponse with _$ItemPriceResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ItemPriceResponse({
    @JsonKey(name: 'GetItemPrice') List<ItemPriceRow>? prices,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _ItemPriceResponse;

  factory ItemPriceResponse.fromJson(Map<String, dynamic> json) =>
      _$ItemPriceResponseFromJson(json);
}

@freezed
abstract class ItemPriceRow with _$ItemPriceRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ItemPriceRow({
    @JsonKey(name: 'PK_Id') dynamic pkId,
    @JsonKey(name: 'Rate') dynamic rate,
    @JsonKey(name: 'Result') String? result,
  }) = _ItemPriceRow;

  factory ItemPriceRow.fromJson(Map<String, dynamic> json) =>
      _$ItemPriceRowFromJson(json);
}

@freezed
abstract class DcsDemandReportResponse with _$DcsDemandReportResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsDemandReportResponse({
    @JsonKey(name: 'GetDCSDemandReport') List<DcsDemandRow>? rows,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _DcsDemandReportResponse;

  factory DcsDemandReportResponse.fromJson(Map<String, dynamic> json) =>
      _$DcsDemandReportResponseFromJson(json);
}

@freezed
abstract class DcsDemandRow with _$DcsDemandRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsDemandRow({
    @JsonKey(name: 'PK_Id') dynamic pkId,
    @JsonKey(name: 'Doc_Date') String? docDate,
    @JsonKey(name: 'Item_Code') String? itemCode,
    @JsonKey(name: 'Item_Description') String? itemDescription,
    @JsonKey(name: 'Qty') dynamic qty,
    @JsonKey(name: 'Approve_Qty') dynamic approveQty,
    @JsonKey(name: 'UOM') String? uom,
    @JsonKey(name: 'Rate') dynamic rate,
    @JsonKey(name: 'Amount') dynamic amount,
    @JsonKey(name: 'Price_code') dynamic priceCode,
    @JsonKey(name: 'Status') dynamic status,
    @JsonKey(name: 'Result') String? result,
  }) = _DcsDemandRow;

  factory DcsDemandRow.fromJson(Map<String, dynamic> json) =>
      _$DcsDemandRowFromJson(json);
}

@freezed
abstract class DcsDemandSaveResponse with _$DcsDemandSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsDemandSaveResponse({
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Error') String? error,
  }) = _DcsDemandSaveResponse;

  factory DcsDemandSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$DcsDemandSaveResponseFromJson(json);
}

@freezed
abstract class DcsApprovedDemandResponse with _$DcsApprovedDemandResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsApprovedDemandResponse({
    @JsonKey(name: 'GetDCSDemandApprovedQTYReport')
    List<DcsApprovedDemandRow>? rows,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _DcsApprovedDemandResponse;

  factory DcsApprovedDemandResponse.fromJson(Map<String, dynamic> json) =>
      _$DcsApprovedDemandResponseFromJson(json);
}

@freezed
abstract class DcsApprovedDemandRow with _$DcsApprovedDemandRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsApprovedDemandRow({
    @JsonKey(name: 'PK_Id') dynamic pkId,
    @JsonKey(name: 'Doc_Date') String? docDate,
    @JsonKey(name: 'Item_Code') String? itemCode,
    @JsonKey(name: 'Item_Description') String? itemDescription,
    @JsonKey(name: 'Qty') dynamic qty,
    @JsonKey(name: 'Approve_Qty') dynamic approveQty,
    @JsonKey(name: 'UOM') String? uom,
    @JsonKey(name: 'Rate') dynamic rate,
    @JsonKey(name: 'Amount') dynamic amount,
    @JsonKey(name: 'Result') String? result,
  }) = _DcsApprovedDemandRow;

  factory DcsApprovedDemandRow.fromJson(Map<String, dynamic> json) =>
      _$DcsApprovedDemandRowFromJson(json);
}

@freezed
abstract class GetDcsAddDemandDataResponse with _$GetDcsAddDemandDataResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory GetDcsAddDemandDataResponse({
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'GetDCSAddDemandData')
    List<DcsAddDemandDataItem>? demandDataList,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _GetDcsAddDemandDataResponse;

  factory GetDcsAddDemandDataResponse.fromJson(Map<String, dynamic> json) =>
      _$GetDcsAddDemandDataResponseFromJson(json);
}

@freezed
abstract class DcsAddDemandDataItem with _$DcsAddDemandDataItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsAddDemandDataItem({
    @JsonKey(name: 'ItemCode') String? itemCode,
    @JsonKey(name: 'ItemDesc') String? itemDesc,
    @JsonKey(name: 'Short_Description') String? shortDescription,
    @JsonKey(name: 'UOM') String? uom,
    @JsonKey(name: 'Rate') dynamic rate,
    @JsonKey(name: 'PriceCode') dynamic priceCode,
    @JsonKey(name: 'Qty') dynamic qty,
    @JsonKey(name: 'Amount') dynamic amount,
    @JsonKey(name: 'DemandPK_Id') dynamic demandPKId,
    @JsonKey(name: 'Status') dynamic status,
    @JsonKey(name: 'Approve_Qty') dynamic approveQty,
    @JsonKey(name: 'ImageUrl') String? imageUrl,
    @JsonKey(name: 'Result') String? result,
  }) = _DcsAddDemandDataItem;

  factory DcsAddDemandDataItem.fromJson(Map<String, dynamic> json) =>
      _$DcsAddDemandDataItemFromJson(json);
}

@freezed
abstract class SaveDcsAddDemandResponse with _$SaveDcsAddDemandResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory SaveDcsAddDemandResponse({
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Error') String? error,
  }) = _SaveDcsAddDemandResponse;

  factory SaveDcsAddDemandResponse.fromJson(Map<String, dynamic> json) =>
      _$SaveDcsAddDemandResponseFromJson(json);
}
