import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'product_status_models.freezed.dart';
part 'product_status_models.g.dart';

@freezed
abstract class ProductStatusResponse with _$ProductStatusResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ProductStatusResponse({
    @JsonKey(name: 'MCCSaleRequestProductStatus') List<ProductStatusRow>? rows,
  }) = _ProductStatusResponse;

  factory ProductStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductStatusResponseFromJson(json);
}

@freezed
abstract class ProductStatusRow with _$ProductStatusRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ProductStatusRow({
    @JsonKey(name: 'Item_Code') String? itemCode,
    @JsonKey(name: 'Item_Desc') String? itemDesc,
    @JsonKey(name: 'UOM_Code') String? uomCode,
    @JsonKey(name: 'SaleQty') String? saleQty,
    @JsonKey(name: 'RequestQty') String? requestQty,
    @JsonKey(name: 'BalanceQty') String? balanceQty,
    @JsonKey(name: 'Result') String? result,
  }) = _ProductStatusRow;

  factory ProductStatusRow.fromJson(Map<String, dynamic> json) =>
      _$ProductStatusRowFromJson(json);
}
