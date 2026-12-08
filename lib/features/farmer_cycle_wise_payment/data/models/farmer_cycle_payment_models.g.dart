// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'farmer_cycle_payment_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FarmerCyclePaymentResponse _$FarmerCyclePaymentResponseFromJson(
  Map<String, dynamic> json,
) => _FarmerCyclePaymentResponse(
  rows: (json['CyclewiseFarmerMilkPurchaseRegister'] as List<dynamic>?)
      ?.map((e) => FarmerCyclePaymentRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$FarmerCyclePaymentResponseToJson(
  _FarmerCyclePaymentResponse instance,
) => <String, dynamic>{
  'CyclewiseFarmerMilkPurchaseRegister': instance.rows,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_FarmerCyclePaymentRow _$FarmerCyclePaymentRowFromJson(
  Map<String, dynamic> json,
) => _FarmerCyclePaymentRow(
  farmerCode: const AsmxStringConverter().fromJson(json['Farmer_Code']),
  cycleWise: const AsmxStringConverter().fromJson(json['CycleWise']),
  qty: const AsmxStringConverter().fromJson(json['Qty']),
  avgFatPer: const AsmxStringConverter().fromJson(json['AvgFatPer']),
  avgSnfPer: const AsmxStringConverter().fromJson(json['AvgSnfPer']),
  amount: const AsmxStringConverter().fromJson(json['Amount']),
);

Map<String, dynamic> _$FarmerCyclePaymentRowToJson(
  _FarmerCyclePaymentRow instance,
) => <String, dynamic>{
  'Farmer_Code': const AsmxStringConverter().toJson(instance.farmerCode),
  'CycleWise': const AsmxStringConverter().toJson(instance.cycleWise),
  'Qty': const AsmxStringConverter().toJson(instance.qty),
  'AvgFatPer': const AsmxStringConverter().toJson(instance.avgFatPer),
  'AvgSnfPer': const AsmxStringConverter().toJson(instance.avgSnfPer),
  'Amount': const AsmxStringConverter().toJson(instance.amount),
};
