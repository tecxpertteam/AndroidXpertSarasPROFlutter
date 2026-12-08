import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'farmer_sale_register_models.freezed.dart';
part 'farmer_sale_register_models.g.dart';

@freezed
abstract class FarmerSaleRegisterResponse with _$FarmerSaleRegisterResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerSaleRegisterResponse({
    @JsonKey(name: 'MCCSaleRequestProductStatus')
    List<FarmerSaleRegisterRow>? rows,
  }) = _FarmerSaleRegisterResponse;

  factory FarmerSaleRegisterResponse.fromJson(Map<String, dynamic> json) =>
      _$FarmerSaleRegisterResponseFromJson(json);
}

@freezed
abstract class FarmerSaleRegisterRow with _$FarmerSaleRegisterRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerSaleRegisterRow({
    @JsonKey(name: 'Item_Code') String? itemCode,
    @JsonKey(name: 'Item_Desc') String? itemDesc,
    @JsonKey(name: 'UOM_Code') String? uomCode,
    @JsonKey(name: 'OPQty') String? opQty,
    @JsonKey(name: 'ReceiveQty') String? receiveQty,
    @JsonKey(name: 'FarmerSale') String? farmerSale,
    @JsonKey(name: 'BalanceQty') String? balanceQty,
    @JsonKey(name: 'Result') String? result,
  }) = _FarmerSaleRegisterRow;

  factory FarmerSaleRegisterRow.fromJson(Map<String, dynamic> json) =>
      _$FarmerSaleRegisterRowFromJson(json);
}
