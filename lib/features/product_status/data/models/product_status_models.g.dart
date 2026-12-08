// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_status_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductStatusResponse _$ProductStatusResponseFromJson(
  Map<String, dynamic> json,
) => _ProductStatusResponse(
  rows: (json['MCCSaleRequestProductStatus'] as List<dynamic>?)
      ?.map((e) => ProductStatusRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductStatusResponseToJson(
  _ProductStatusResponse instance,
) => <String, dynamic>{'MCCSaleRequestProductStatus': instance.rows};

_ProductStatusRow _$ProductStatusRowFromJson(Map<String, dynamic> json) =>
    _ProductStatusRow(
      itemCode: const AsmxStringConverter().fromJson(json['Item_Code']),
      itemDesc: const AsmxStringConverter().fromJson(json['Item_Desc']),
      uomCode: const AsmxStringConverter().fromJson(json['UOM_Code']),
      saleQty: const AsmxStringConverter().fromJson(json['SaleQty']),
      requestQty: const AsmxStringConverter().fromJson(json['RequestQty']),
      balanceQty: const AsmxStringConverter().fromJson(json['BalanceQty']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$ProductStatusRowToJson(_ProductStatusRow instance) =>
    <String, dynamic>{
      'Item_Code': const AsmxStringConverter().toJson(instance.itemCode),
      'Item_Desc': const AsmxStringConverter().toJson(instance.itemDesc),
      'UOM_Code': const AsmxStringConverter().toJson(instance.uomCode),
      'SaleQty': const AsmxStringConverter().toJson(instance.saleQty),
      'RequestQty': const AsmxStringConverter().toJson(instance.requestQty),
      'BalanceQty': const AsmxStringConverter().toJson(instance.balanceQty),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };
