import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'farmer_shift_models.freezed.dart';
part 'farmer_shift_models.g.dart';

@freezed
abstract class FatSnfResponse with _$FatSnfResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FatSnfResponse({
    @JsonKey(name: 'MPGetQtyFATSNF') List<FatSnfItem>? items,
    @JsonKey(name: 'Error') String? error,
  }) = _FatSnfResponse;

  factory FatSnfResponse.fromJson(Map<String, dynamic> json) =>
      _$FatSnfResponseFromJson(json);
}

@freezed
abstract class FatSnfItem with _$FatSnfItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FatSnfItem({
    @JsonKey(name: 'qty') String? qty,
    @JsonKey(name: 'fat') String? fat,
    @JsonKey(name: 'snf') String? snf,
    @JsonKey(name: 'Uom_Code') String? uom,
    @JsonKey(name: 'Result') String? result,
  }) = _FatSnfItem;

  factory FatSnfItem.fromJson(Map<String, dynamic> json) =>
      _$FatSnfItemFromJson(json);
}

@freezed
abstract class ShiftSummaryResponse with _$ShiftSummaryResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ShiftSummaryResponse({
    @JsonKey(name: 'MPShiftSummaryData') List<ShiftSummaryRow>? rows,
    @JsonKey(name: 'Error') String? error,
  }) = _ShiftSummaryResponse;

  factory ShiftSummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$ShiftSummaryResponseFromJson(json);
}

@freezed
abstract class ShiftSummaryRow with _$ShiftSummaryRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ShiftSummaryRow({
    @JsonKey(name: 'MP_CODE') String? mpCode,
    @JsonKey(name: 'Milk_Type') String? milkType,
    @JsonKey(name: 'qty') String? qty,
    @JsonKey(name: 'UOM') String? uom,
    @JsonKey(name: 'FAT') String? fat,
    @JsonKey(name: 'SNF') String? snf,
    @JsonKey(name: 'Rate') String? rate,
    @JsonKey(name: 'Amount') String? amount,
    @JsonKey(name: 'Incentive_Rate') String? incentiveRate,
    @JsonKey(name: 'Incentive_Amt') String? incentiveAmt,
    @JsonKey(name: 'FATKG') String? fatKg,
    @JsonKey(name: 'SNFKG') String? snfKg,
    @JsonKey(name: 'Result') String? result,
  }) = _ShiftSummaryRow;

  factory ShiftSummaryRow.fromJson(Map<String, dynamic> json) =>
      _$ShiftSummaryRowFromJson(json);
}

@freezed
abstract class ShiftTotalResponse with _$ShiftTotalResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ShiftTotalResponse({
    @JsonKey(name: 'MPGetShiftSummaryTotal') List<ShiftTotalItem>? totals,
    @JsonKey(name: 'Error') String? error,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _ShiftTotalResponse;

  factory ShiftTotalResponse.fromJson(Map<String, dynamic> json) =>
      _$ShiftTotalResponseFromJson(json);
}

@freezed
abstract class ShiftTotalItem with _$ShiftTotalItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ShiftTotalItem({
    @JsonKey(name: 'Samples') String? samples,
    @JsonKey(name: 'qty') String? qty,
    @JsonKey(name: 'FAT') String? fat,
    @JsonKey(name: 'SNF') String? snf,
    @JsonKey(name: 'Rate') String? rate,
    @JsonKey(name: 'Amount') String? amount,
    @JsonKey(name: 'Incentive_Rate') String? incentiveRate,
    @JsonKey(name: 'Incentive_Amt') String? incentiveAmt,
    @JsonKey(name: 'FATKG') String? fatKg,
    @JsonKey(name: 'SNFKG') String? snfKg,
    @JsonKey(name: 'Result') String? result,
  }) = _ShiftTotalItem;

  factory ShiftTotalItem.fromJson(Map<String, dynamic> json) =>
      _$ShiftTotalItemFromJson(json);
}

@freezed
abstract class ShiftDeleteResponse with _$ShiftDeleteResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ShiftDeleteResponse({
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Error') String? error,
  }) = _ShiftDeleteResponse;

  factory ShiftDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$ShiftDeleteResponseFromJson(json);
}

@freezed
abstract class ShiftBulkSaveResponse with _$ShiftBulkSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ShiftBulkSaveResponse({
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Loving') List<ShiftBulkLoving>? loving,
  }) = _ShiftBulkSaveResponse;

  factory ShiftBulkSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$ShiftBulkSaveResponseFromJson(json);
}

@freezed
abstract class ShiftBulkLoving with _$ShiftBulkLoving {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ShiftBulkLoving({
    @JsonKey(name: 'Response_Code') List<ShiftTotalItem>? responseCode,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _ShiftBulkLoving;

  factory ShiftBulkLoving.fromJson(Map<String, dynamic> json) =>
      _$ShiftBulkLovingFromJson(json);
}
