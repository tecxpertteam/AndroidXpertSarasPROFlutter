import '../../../../l10n/app_localizations.dart';
import '../../data/models/dbt_vs_reco_models.dart';

/// SpreadsheetML workbook Excel opens as `.xls`.
class DbtVsRecoExcel {
  DbtVsRecoExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String fromDate,
    required String toDate,
    required bool zoneView,
    required List<DbtVsRecoRow> rows,
  }) {
    final sheetName = '$fromDate to $toDate'.replaceAll(
      RegExp(r'[\\/*?:\[\]]'),
      '_',
    );
    final headers = [
      zoneView ? l10n.zoneCode : l10n.dcsCode,
      zoneView ? l10n.zoneName : l10n.dcsName,
      l10n.recoQty,
      l10n.mpCount,
      l10n.incentiveQty,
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

    buffer.write('<Row>');
    for (final h in headers) {
      buffer.write('<Cell><Data ss:Type="String">${_esc(h)}</Data></Cell>');
    }
    buffer.writeln('</Row>');

    for (final row in rows) {
      final cells = [
        zoneView ? row.zoneCode : row.dcsCode,
        zoneView ? row.zoneName : row.dcsName,
        row.recoQty,
        row.mpCount,
        row.incentiveQty,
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
