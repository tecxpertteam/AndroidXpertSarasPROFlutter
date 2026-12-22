import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'transporter_bill_print_models.freezed.dart';
part 'transporter_bill_print_models.g.dart';

@freezed
abstract class TransporterBillResponse with _$TransporterBillResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TransporterBillResponse({
    @JsonKey(name: 'GetTransporterBill') List<TransporterBillItem>? bills,
  }) = _TransporterBillResponse;

  factory TransporterBillResponse.fromJson(Map<String, dynamic> json) =>
      _$TransporterBillResponseFromJson(json);
}

@freezed
abstract class TransporterBillItem with _$TransporterBillItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TransporterBillItem({
    @JsonKey(name: 'Document_Code') String? docCode,
    @JsonKey(name: 'From_Date') String? fromDate,
    @JsonKey(name: 'To_Date') String? toDate,
    @JsonKey(name: 'FILE_INFO') String? fileInfo,
    @JsonKey(name: 'Result') String? result,
  }) = _TransporterBillItem;

  factory TransporterBillItem.fromJson(Map<String, dynamic> json) =>
      _$TransporterBillItemFromJson(json);
}
