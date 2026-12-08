import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'farmer_milk_purchase_models.freezed.dart';
part 'farmer_milk_purchase_models.g.dart';

@freezed
abstract class FarmerMilkPurchaseResponse with _$FarmerMilkPurchaseResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerMilkPurchaseResponse({
    @JsonKey(name: 'FarmerMilkPurchaseRegister')
    List<FarmerMilkPurchaseRow>? rows,
    @JsonKey(name: 'Error') String? error,
  }) = _FarmerMilkPurchaseResponse;

  factory FarmerMilkPurchaseResponse.fromJson(Map<String, dynamic> json) =>
      _$FarmerMilkPurchaseResponseFromJson(json);
}

@freezed
abstract class FarmerMilkPurchaseRow with _$FarmerMilkPurchaseRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerMilkPurchaseRow({
    @JsonKey(name: 'DOC_DATE') String? docDate,
    @JsonKey(name: 'SHIFT') String? shift,
    @JsonKey(name: 'FARMER QTY') String? farmerQty,
    @JsonKey(name: 'Avg Fat') String? avgFat,
    @JsonKey(name: 'Avg Snf') String? avgSnf,
    @JsonKey(name: 'Amount') String? amount,
  }) = _FarmerMilkPurchaseRow;

  factory FarmerMilkPurchaseRow.fromJson(Map<String, dynamic> json) =>
      _$FarmerMilkPurchaseRowFromJson(json);
}
