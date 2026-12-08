import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'ledger_report_models.freezed.dart';
part 'ledger_report_models.g.dart';

@freezed
abstract class LedgerReportResponse with _$LedgerReportResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory LedgerReportResponse({
    @JsonKey(name: 'GetVendorCustomerLedger') List<LedgerRow>? rows,
  }) = _LedgerReportResponse;

  factory LedgerReportResponse.fromJson(Map<String, dynamic> json) =>
      _$LedgerReportResponseFromJson(json);
}

@freezed
abstract class LedgerRow with _$LedgerRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory LedgerRow({
    @JsonKey(name: 'RowNo') String? rowNo,
    @JsonKey(name: 'DocNo') String? docNo,
    @JsonKey(name: 'DocDate') String? docDate,
    @JsonKey(name: 'DocType') String? docType,
    @JsonKey(name: 'SourceCode') String? sourceCode,
    @JsonKey(name: 'DocNarr') String? docNarr,
    @JsonKey(name: 'Amount') String? amount,
    @JsonKey(name: 'Result') String? result,
  }) = _LedgerRow;

  factory LedgerRow.fromJson(Map<String, dynamic> json) =>
      _$LedgerRowFromJson(json);
}
