import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'farmer_cycle_payment_models.freezed.dart';
part 'farmer_cycle_payment_models.g.dart';

@freezed
abstract class FarmerCyclePaymentResponse with _$FarmerCyclePaymentResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerCyclePaymentResponse({
    @JsonKey(name: 'CyclewiseFarmerMilkPurchaseRegister')
    List<FarmerCyclePaymentRow>? rows,
    @JsonKey(name: 'Error') String? error,
  }) = _FarmerCyclePaymentResponse;

  factory FarmerCyclePaymentResponse.fromJson(Map<String, dynamic> json) =>
      _$FarmerCyclePaymentResponseFromJson(json);
}

@freezed
abstract class FarmerCyclePaymentRow with _$FarmerCyclePaymentRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory FarmerCyclePaymentRow({
    @JsonKey(name: 'Farmer_Code') String? farmerCode,
    @JsonKey(name: 'CycleWise') String? cycleWise,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'AvgFatPer') String? avgFatPer,
    @JsonKey(name: 'AvgSnfPer') String? avgSnfPer,
    @JsonKey(name: 'Amount') String? amount,
  }) = _FarmerCyclePaymentRow;

  factory FarmerCyclePaymentRow.fromJson(Map<String, dynamic> json) =>
      _$FarmerCyclePaymentRowFromJson(json);
}
