import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'farmer_collection_models.freezed.dart';
part 'farmer_collection_models.g.dart';

@freezed
abstract class FarmerCollListResponse with _$FarmerCollListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerCollListResponse({
    @JsonKey(name: 'MPGetListWithALL') List<FarmerCollMpItem>? farmers,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _FarmerCollListResponse;

  factory FarmerCollListResponse.fromJson(Map<String, dynamic> json) =>
      _$FarmerCollListResponseFromJson(json);
}

@freezed
abstract class FarmerCollMpItem with _$FarmerCollMpItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerCollMpItem({
    @JsonKey(name: 'MP_Name') String? mpName,
    @JsonKey(name: 'MP_Code') String? mpCode,
    @JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,
    @JsonKey(name: 'Father_Name') String? fatherName,
    @JsonKey(name: 'Result') String? result,
  }) = _FarmerCollMpItem;

  factory FarmerCollMpItem.fromJson(Map<String, dynamic> json) =>
      _$FarmerCollMpItemFromJson(json);
}

@freezed
abstract class FarmerCollLedgerResponse with _$FarmerCollLedgerResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerCollLedgerResponse({
    @JsonKey(name: 'MPGetLedger') List<FarmerCollLedgerRow>? rows,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _FarmerCollLedgerResponse;

  factory FarmerCollLedgerResponse.fromJson(Map<String, dynamic> json) =>
      _$FarmerCollLedgerResponseFromJson(json);
}

@freezed
abstract class FarmerCollLedgerRow with _$FarmerCollLedgerRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerCollLedgerRow({
    @JsonKey(name: 'Date') String? date,
    @JsonKey(name: 'Shift') String? shift,
    @JsonKey(name: 'MP_CODE') String? mpCode,
    @JsonKey(name: 'UOM') String? uom,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'FAT(%)') String? fatPct,
    @JsonKey(name: 'SNF(%)') String? snfPct,
    @JsonKey(name: 'Amount') String? amount,
    @JsonKey(name: 'Incentive_Rate') String? incentiveRate,
    @JsonKey(name: 'Incentive_Amt') String? incentiveAmt,
    @JsonKey(name: 'FATKG') String? fatKg,
    @JsonKey(name: 'SNFKG') String? snfKg,
    @JsonKey(name: 'Result') String? result,
  }) = _FarmerCollLedgerRow;

  factory FarmerCollLedgerRow.fromJson(Map<String, dynamic> json) =>
      _$FarmerCollLedgerRowFromJson(json);
}
