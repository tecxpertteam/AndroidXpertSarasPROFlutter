import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'dcs_sale_bill_print_models.freezed.dart';
part 'dcs_sale_bill_print_models.g.dart';

@freezed
abstract class DcsSaleBillResponse with _$DcsSaleBillResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsSaleBillResponse({
    @JsonKey(name: 'GetDCSSaleBill') List<DcsSaleBillItem>? bills,
    @JsonKey(name: 'Error') String? error,
  }) = _DcsSaleBillResponse;

  factory DcsSaleBillResponse.fromJson(Map<String, dynamic> json) =>
      _$DcsSaleBillResponseFromJson(json);
}

@freezed
abstract class DcsSaleBillItem with _$DcsSaleBillItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsSaleBillItem({
    @JsonKey(name: 'Document_Code') String? documentCode,
    @JsonKey(name: 'Date') String? date,
    @JsonKey(name: 'FILE_INFO') String? fileInfo,
    @JsonKey(name: 'Result') String? result,
  }) = _DcsSaleBillItem;

  factory DcsSaleBillItem.fromJson(Map<String, dynamic> json) =>
      _$DcsSaleBillItemFromJson(json);
}
