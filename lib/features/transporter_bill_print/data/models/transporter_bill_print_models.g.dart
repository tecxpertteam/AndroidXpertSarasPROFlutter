// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transporter_bill_print_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransporterBillResponse _$TransporterBillResponseFromJson(
  Map<String, dynamic> json,
) => _TransporterBillResponse(
  bills: (json['GetTransporterBill'] as List<dynamic>?)
      ?.map((e) => TransporterBillItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TransporterBillResponseToJson(
  _TransporterBillResponse instance,
) => <String, dynamic>{'GetTransporterBill': instance.bills};

_TransporterBillItem _$TransporterBillItemFromJson(Map<String, dynamic> json) =>
    _TransporterBillItem(
      docCode: const AsmxStringConverter().fromJson(json['Document_Code']),
      fromDate: const AsmxStringConverter().fromJson(json['From_Date']),
      toDate: const AsmxStringConverter().fromJson(json['To_Date']),
      fileInfo: const AsmxStringConverter().fromJson(json['FILE_INFO']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$TransporterBillItemToJson(
  _TransporterBillItem instance,
) => <String, dynamic>{
  'Document_Code': const AsmxStringConverter().toJson(instance.docCode),
  'From_Date': const AsmxStringConverter().toJson(instance.fromDate),
  'To_Date': const AsmxStringConverter().toJson(instance.toDate),
  'FILE_INFO': const AsmxStringConverter().toJson(instance.fileInfo),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
