import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'milk_bill_print_models.freezed.dart';
part 'milk_bill_print_models.g.dart';

@freezed
abstract class MilkPurchaseBillResponse with _$MilkPurchaseBillResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MilkPurchaseBillResponse({
    @JsonKey(name: 'GetMilkPurchaseBill') List<MilkPurchaseBillItem>? bills,
  }) = _MilkPurchaseBillResponse;

  factory MilkPurchaseBillResponse.fromJson(Map<String, dynamic> json) =>
      _$MilkPurchaseBillResponseFromJson(json);
}

@freezed
abstract class MilkPurchaseBillItem with _$MilkPurchaseBillItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MilkPurchaseBillItem({
    @JsonKey(name: 'DOC_CODE') String? docCode,
    @JsonKey(name: 'From_Date') String? fromDate,
    @JsonKey(name: 'To_Date') String? toDate,
    @JsonKey(name: 'FILE_INFO') String? fileInfo,
    @JsonKey(name: 'Result') String? result,
  }) = _MilkPurchaseBillItem;

  factory MilkPurchaseBillItem.fromJson(Map<String, dynamic> json) =>
      _$MilkPurchaseBillItemFromJson(json);
}
