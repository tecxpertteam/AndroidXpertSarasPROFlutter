// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ledger_report_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LedgerReportResponse _$LedgerReportResponseFromJson(
  Map<String, dynamic> json,
) => _LedgerReportResponse(
  rows: (json['GetVendorCustomerLedger'] as List<dynamic>?)
      ?.map((e) => LedgerRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$LedgerReportResponseToJson(
  _LedgerReportResponse instance,
) => <String, dynamic>{'GetVendorCustomerLedger': instance.rows};

_LedgerRow _$LedgerRowFromJson(Map<String, dynamic> json) => _LedgerRow(
  rowNo: const AsmxStringConverter().fromJson(json['RowNo']),
  docNo: const AsmxStringConverter().fromJson(json['DocNo']),
  docDate: const AsmxStringConverter().fromJson(json['DocDate']),
  docType: const AsmxStringConverter().fromJson(json['DocType']),
  sourceCode: const AsmxStringConverter().fromJson(json['SourceCode']),
  docNarr: const AsmxStringConverter().fromJson(json['DocNarr']),
  amount: const AsmxStringConverter().fromJson(json['Amount']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$LedgerRowToJson(_LedgerRow instance) =>
    <String, dynamic>{
      'RowNo': const AsmxStringConverter().toJson(instance.rowNo),
      'DocNo': const AsmxStringConverter().toJson(instance.docNo),
      'DocDate': const AsmxStringConverter().toJson(instance.docDate),
      'DocType': const AsmxStringConverter().toJson(instance.docType),
      'SourceCode': const AsmxStringConverter().toJson(instance.sourceCode),
      'DocNarr': const AsmxStringConverter().toJson(instance.docNarr),
      'Amount': const AsmxStringConverter().toJson(instance.amount),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };
