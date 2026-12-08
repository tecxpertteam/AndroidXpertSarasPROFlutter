// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'farmer_sale_register_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FarmerSaleRegisterResponse _$FarmerSaleRegisterResponseFromJson(
  Map<String, dynamic> json,
) => _FarmerSaleRegisterResponse(
  rows: (json['MCCSaleRequestProductStatus'] as List<dynamic>?)
      ?.map((e) => FarmerSaleRegisterRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$FarmerSaleRegisterResponseToJson(
  _FarmerSaleRegisterResponse instance,
) => <String, dynamic>{'MCCSaleRequestProductStatus': instance.rows};

_FarmerSaleRegisterRow _$FarmerSaleRegisterRowFromJson(
  Map<String, dynamic> json,
) => _FarmerSaleRegisterRow(
  itemCode: const AsmxStringConverter().fromJson(json['Item_Code']),
  itemDesc: const AsmxStringConverter().fromJson(json['Item_Desc']),
  uomCode: const AsmxStringConverter().fromJson(json['UOM_Code']),
  opQty: const AsmxStringConverter().fromJson(json['OPQty']),
  receiveQty: const AsmxStringConverter().fromJson(json['ReceiveQty']),
  farmerSale: const AsmxStringConverter().fromJson(json['FarmerSale']),
  balanceQty: const AsmxStringConverter().fromJson(json['BalanceQty']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$FarmerSaleRegisterRowToJson(
  _FarmerSaleRegisterRow instance,
) => <String, dynamic>{
  'Item_Code': const AsmxStringConverter().toJson(instance.itemCode),
  'Item_Desc': const AsmxStringConverter().toJson(instance.itemDesc),
  'UOM_Code': const AsmxStringConverter().toJson(instance.uomCode),
  'OPQty': const AsmxStringConverter().toJson(instance.opQty),
  'ReceiveQty': const AsmxStringConverter().toJson(instance.receiveQty),
  'FarmerSale': const AsmxStringConverter().toJson(instance.farmerSale),
  'BalanceQty': const AsmxStringConverter().toJson(instance.balanceQty),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
