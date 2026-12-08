// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'farmer_milk_purchase_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FarmerMilkPurchaseResponse _$FarmerMilkPurchaseResponseFromJson(
  Map<String, dynamic> json,
) => _FarmerMilkPurchaseResponse(
  rows: (json['FarmerMilkPurchaseRegister'] as List<dynamic>?)
      ?.map((e) => FarmerMilkPurchaseRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$FarmerMilkPurchaseResponseToJson(
  _FarmerMilkPurchaseResponse instance,
) => <String, dynamic>{
  'FarmerMilkPurchaseRegister': instance.rows,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_FarmerMilkPurchaseRow _$FarmerMilkPurchaseRowFromJson(
  Map<String, dynamic> json,
) => _FarmerMilkPurchaseRow(
  docDate: const AsmxStringConverter().fromJson(json['DOC_DATE']),
  shift: const AsmxStringConverter().fromJson(json['SHIFT']),
  farmerQty: const AsmxStringConverter().fromJson(json['FARMER QTY']),
  avgFat: const AsmxStringConverter().fromJson(json['Avg Fat']),
  avgSnf: const AsmxStringConverter().fromJson(json['Avg Snf']),
  amount: const AsmxStringConverter().fromJson(json['Amount']),
);

Map<String, dynamic> _$FarmerMilkPurchaseRowToJson(
  _FarmerMilkPurchaseRow instance,
) => <String, dynamic>{
  'DOC_DATE': const AsmxStringConverter().toJson(instance.docDate),
  'SHIFT': const AsmxStringConverter().toJson(instance.shift),
  'FARMER QTY': const AsmxStringConverter().toJson(instance.farmerQty),
  'Avg Fat': const AsmxStringConverter().toJson(instance.avgFat),
  'Avg Snf': const AsmxStringConverter().toJson(instance.avgSnf),
  'Amount': const AsmxStringConverter().toJson(instance.amount),
};
