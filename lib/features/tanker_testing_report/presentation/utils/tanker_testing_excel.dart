import '../../../../l10n/app_localizations.dart';
import '../../data/models/tanker_testing_models.dart';

/// SpreadsheetML workbook Excel opens as `.xls`.
class TankerTestingExcel {
  TankerTestingExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String fromDate,
    required String toDate,
    required String userCode,
    required List<TankerTestingRow> rows,
  }) {
    final sheetName = '$fromDate to $toDate'.replaceAll(
      RegExp(r'[\\/*?:\[\]]'),
      '_',
    );
    final headers = [
      l10n.date,
      l10n.tankerNo,
      l10n.tripNo,
      l10n.routeName,
      l10n.temp,
      l10n.fat,
      l10n.snf,
      l10n.retestingFat,
      l10n.retestingSnf,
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
      '<Row><Cell><Data ss:Type="String">${_esc('${l10n.userLabel}: $userCode')}</Data></Cell></Row>',
    );
    buffer.write('<Row>');
    for (final h in headers) {
      buffer.write('<Cell><Data ss:Type="String">${_esc(h)}</Data></Cell>');
    }
    buffer.writeln('</Row>');

    for (final row in rows) {
      final cells = [
        row.documentDate,
        row.tankerNo,
        row.tripNo,
        row.routeName,
        row.temp,
        row.fat,
        row.snf,
        row.retestingFat,
        row.retestingSnf,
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
