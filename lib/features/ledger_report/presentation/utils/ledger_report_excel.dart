import '../../../../l10n/app_localizations.dart';
import '../../data/models/ledger_report_models.dart';

/// SpreadsheetML workbook Excel opens as `.xls`.
class LedgerReportExcel {
  LedgerReportExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<LedgerRow> rows,
  }) {
    final sheetName = '$fromDate to $toDate'.replaceAll(
      RegExp(r'[\\/*?:\[\]]'),
      '_',
    );
    final headers = [
      l10n.sno,
      l10n.docNo,
      l10n.docDate,
      l10n.docType,
      l10n.sourceCode,
      l10n.narration,
      l10n.amount,
    ];

    final buffer = StringBuffer()
      ..writeln('<?xml version="1.0"?>')
      ..writeln('<?mso-application progid="Excel.Sheet"?>')
      ..writeln(
        '<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet" '
        'xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet">',
      )
      ..writeln('<Worksheet ss:Name="${_esc(sheetName)}">')
      ..writeln('<Table>');

    buffer.writeln(
      '<Row><Cell><Data ss:Type="String">${_esc('${l10n.society}: $societyName [$vlcCode]')}</Data></Cell></Row>',
    );
    buffer.writeln(
      '<Row><Cell><Data ss:Type="String">${_esc('${l10n.period}: $fromDate ${l10n.toConnector} $toDate')}</Data></Cell></Row>',
    );
    buffer.writeln('<Row/>');

    buffer.write('<Row>');
    for (final h in headers) {
      buffer.write('<Cell><Data ss:Type="String">${_esc(h)}</Data></Cell>');
    }
    buffer.writeln('</Row>');

    for (final row in rows) {
      final cells = [
        row.rowNo,
        row.docNo,
        row.docDate,
        row.docType,
        row.sourceCode,
        row.docNarr,
        row.amount,
      ];
      buffer.write('<Row>');
      for (final c in cells) {
        buffer.write(
          '<Cell><Data ss:Type="String">${_esc(c ?? '')}</Data></Cell>',
        );
      }
      buffer.writeln('</Row>');
    }

    buffer
      ..writeln('</Table>')
      ..writeln('</Worksheet>')
      ..writeln('</Workbook>');
    return buffer.toString();
  }

  static String _esc(String value) {
    return value
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;');
  }
}
