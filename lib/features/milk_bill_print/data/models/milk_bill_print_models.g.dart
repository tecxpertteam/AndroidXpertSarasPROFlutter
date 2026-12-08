// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'milk_bill_print_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MilkPurchaseBillResponse _$MilkPurchaseBillResponseFromJson(
  Map<String, dynamic> json,
) => _MilkPurchaseBillResponse(
  bills: (json['GetMilkPurchaseBill'] as List<dynamic>?)
      ?.map((e) => MilkPurchaseBillItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MilkPurchaseBillResponseToJson(
  _MilkPurchaseBillResponse instance,
) => <String, dynamic>{'GetMilkPurchaseBill': instance.bills};

_MilkPurchaseBillItem _$MilkPurchaseBillItemFromJson(
  Map<String, dynamic> json,
) => _MilkPurchaseBillItem(
  docCode: const AsmxStringConverter().fromJson(json['DOC_CODE']),
  fromDate: const AsmxStringConverter().fromJson(json['From_Date']),
  toDate: const AsmxStringConverter().fromJson(json['To_Date']),
  fileInfo: const AsmxStringConverter().fromJson(json['FILE_INFO']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$MilkPurchaseBillItemToJson(
  _MilkPurchaseBillItem instance,
) => <String, dynamic>{
  'DOC_CODE': const AsmxStringConverter().toJson(instance.docCode),
  'From_Date': const AsmxStringConverter().toJson(instance.fromDate),
  'To_Date': const AsmxStringConverter().toJson(instance.toDate),
  'FILE_INFO': const AsmxStringConverter().toJson(instance.fileInfo),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
