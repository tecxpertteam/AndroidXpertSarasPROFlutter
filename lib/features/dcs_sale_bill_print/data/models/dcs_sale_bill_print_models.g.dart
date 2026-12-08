// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dcs_sale_bill_print_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DcsSaleBillResponse _$DcsSaleBillResponseFromJson(Map<String, dynamic> json) =>
    _DcsSaleBillResponse(
      bills: (json['GetDCSSaleBill'] as List<dynamic>?)
          ?.map((e) => DcsSaleBillItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$DcsSaleBillResponseToJson(
  _DcsSaleBillResponse instance,
) => <String, dynamic>{
  'GetDCSSaleBill': instance.bills,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_DcsSaleBillItem _$DcsSaleBillItemFromJson(Map<String, dynamic> json) =>
    _DcsSaleBillItem(
      documentCode: const AsmxStringConverter().fromJson(json['Document_Code']),
      date: const AsmxStringConverter().fromJson(json['Date']),
      fileInfo: const AsmxStringConverter().fromJson(json['FILE_INFO']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$DcsSaleBillItemToJson(
  _DcsSaleBillItem instance,
) => <String, dynamic>{
  'Document_Code': const AsmxStringConverter().toJson(instance.documentCode),
  'Date': const AsmxStringConverter().toJson(instance.date),
  'FILE_INFO': const AsmxStringConverter().toJson(instance.fileInfo),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
