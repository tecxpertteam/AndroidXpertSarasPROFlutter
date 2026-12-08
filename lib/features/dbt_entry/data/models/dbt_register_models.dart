import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'dbt_register_models.freezed.dart';
part 'dbt_register_models.g.dart';

@freezed
abstract class DbtGetSummaryResponse with _$DbtGetSummaryResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DbtGetSummaryResponse({
    @JsonKey(name: 'Loving') List<DbtSummaryLovingItem>? loving,
  }) = _DbtGetSummaryResponse;

  factory DbtGetSummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$DbtGetSummaryResponseFromJson(json);
}

@freezed
abstract class DbtSummaryLovingItem with _$DbtSummaryLovingItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DbtSummaryLovingItem({
    @JsonKey(name: 'Response_Code') List<DbtSummaryRow>? responseCode,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _DbtSummaryLovingItem;

  factory DbtSummaryLovingItem.fromJson(Map<String, dynamic> json) =>
      _$DbtSummaryLovingItemFromJson(json);
}

@freezed
abstract class DbtSummaryRow with _$DbtSummaryRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DbtSummaryRow({
    @JsonKey(name: 'Status') String? status,
    @JsonKey(name: 'MP_IFSC_No') String? mpIfscNo,
    @JsonKey(name: 'MP_Name') String? mpName,
    @JsonKey(name: 'MP_Bank') String? mpBank,
    @JsonKey(name: 'Amount') String? amount,
    @JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,
    @JsonKey(name: 'VLC_Name') String? vlcName,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'VLC_Code') String? vlcCode,
    @JsonKey(name: 'PK_Id') String? pkId,
    @JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,
    @JsonKey(name: 'MP_Account_No') String? mpAccountNo,
    @JsonKey(name: 'MP_Code') String? mpCode,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'Father_Name') String? fatherName,
  }) = _DbtSummaryRow;

  factory DbtSummaryRow.fromJson(Map<String, dynamic> json) =>
      _$DbtSummaryRowFromJson(json);
}

@freezed
abstract class DbtMonthlyResponse with _$DbtMonthlyResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DbtMonthlyResponse({
    @JsonKey(name: 'DbtMonthFarmerMilkPurchaseRegisterData')
    List<DbtMonthlyItem>? dataList,
    @JsonKey(name: 'Error') String? error,
  }) = _DbtMonthlyResponse;

  factory DbtMonthlyResponse.fromJson(Map<String, dynamic> json) =>
      _$DbtMonthlyResponseFromJson(json);
}

@freezed
abstract class DbtMonthlyItem with _$DbtMonthlyItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DbtMonthlyItem({
    @JsonKey(name: 'Month') String? month,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'amount') String? amount,
    @JsonKey(name: 'Status') String? status,
    @JsonKey(name: 'Farmer Code') String? farmerCode,
  }) = _DbtMonthlyItem;

  factory DbtMonthlyItem.fromJson(Map<String, dynamic> json) =>
      _$DbtMonthlyItemFromJson(json);
}
