import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'dbt_approve_models.freezed.dart';
part 'dbt_approve_models.g.dart';

@freezed
abstract class DbtDcsRecoStatusResponse with _$DbtDcsRecoStatusResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DbtDcsRecoStatusResponse({
    @JsonKey(name: 'Loving') List<DbtRecoLovingItem>? loving,
  }) = _DbtDcsRecoStatusResponse;

  factory DbtDcsRecoStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$DbtDcsRecoStatusResponseFromJson(json);
}

@freezed
abstract class DbtRecoLovingItem with _$DbtRecoLovingItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DbtRecoLovingItem({
    @JsonKey(name: 'Result') bool? result,
    @JsonKey(name: 'Response_Code') List<DbtRecoQtyItem>? responseCode,
    @JsonKey(name: 'ERROR_Code') String? errorMsg,
  }) = _DbtRecoLovingItem;

  factory DbtRecoLovingItem.fromJson(Map<String, dynamic> json) =>
      _$DbtRecoLovingItemFromJson(json);
}

@freezed
abstract class DbtRecoQtyItem with _$DbtRecoQtyItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DbtRecoQtyItem({
    @JsonKey(name: 'PK_Id') int? pkId,
    @JsonKey(name: 'Qty') double? qty,
    @JsonKey(name: 'MPQty') double? mpQty,
    @JsonKey(name: 'DiffQty') double? diffQty,
    @JsonKey(name: 'Status') int? status,
    @JsonKey(name: 'Result') String? result,
  }) = _DbtRecoQtyItem;

  factory DbtRecoQtyItem.fromJson(Map<String, dynamic> json) =>
      _$DbtRecoQtyItemFromJson(json);
}

@freezed
abstract class MessageRulesResponse with _$MessageRulesResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MessageRulesResponse({
    @JsonKey(name: 'Loving') List<MessageRulesLovingItem>? loving,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _MessageRulesResponse;

  factory MessageRulesResponse.fromJson(Map<String, dynamic> json) =>
      _$MessageRulesResponseFromJson(json);
}

@freezed
abstract class MessageRulesLovingItem with _$MessageRulesLovingItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MessageRulesLovingItem({
    @JsonKey(name: 'Result') bool? result,
    @JsonKey(name: 'Response_Code') List<MessageRuleItem>? responseCode,
  }) = _MessageRulesLovingItem;

  factory MessageRulesLovingItem.fromJson(Map<String, dynamic> json) =>
      _$MessageRulesLovingItemFromJson(json);
}

@freezed
abstract class MessageRuleItem with _$MessageRuleItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MessageRuleItem({
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Description') String? description,
    @JsonKey(name: 'Result') String? result,
  }) = _MessageRuleItem;

  factory MessageRuleItem.fromJson(Map<String, dynamic> json) =>
      _$MessageRuleItemFromJson(json);
}
