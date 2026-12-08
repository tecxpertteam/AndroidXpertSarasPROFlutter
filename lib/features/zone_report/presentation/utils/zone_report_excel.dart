import '../../../../l10n/app_localizations.dart';
import '../../data/models/zone_report_models.dart';
import '../providers/zone_report_providers.dart';

/// SpreadsheetML workbook Excel opens as `.xls` (native HSSF columns).
class ZoneReportExcel {
  ZoneReportExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String asOnDate,
    required ZoneReportViewMode viewMode,
    required List<ZoneReportRow> rows,
  }) {
    final summary = viewMode == ZoneReportViewMode.summary;
    final sheetName = summary ? 'Zone Report' : 'Zone Route Report';
    final headers = summary
        ? [
            l10n.route,
            l10n.zone,
            l10n.name,
            l10n.bmcUploader,
            l10n.dispatch,
            l10n.opBal,
            l10n.dcsQty,
            l10n.dispatchQty,
            l10n.localSaleQty,
            l10n.balanceQty,
          ]
        : [
            l10n.route,
            l10n.zone,
            l10n.dispatch,
            l10n.opBal,
            l10n.dcsQty,
            l10n.dispatchQty,
            l10n.localSaleQty,
            l10n.balanceQty,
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
      '<Row><Cell><Data ss:Type="String">'
      '${_esc('${l10n.asOnDate}: $asOnDate')}</Data></Cell></Row>',
    );
    buffer.writeln('<Row/>');

    buffer.write('<Row>');
    for (final h in headers) {
      buffer.write('<Cell><Data ss:Type="String">${_esc(h)}</Data></Cell>');
    }
    buffer.writeln('</Row>');

    for (final row in rows) {
      final cells = summary
          ? [
              row.routeCode,
              row.zoneName,
              row.mccName,
              row.mccCodeVlcUploader,
              row.dispatch,
              row.opBal,
              row.dcsQty,
              row.dispatchQty,
              row.localSaleQty,
              row.balanceQty,
            ]
          : [
              row.routeCode,
              row.zoneName,
              row.dispatch,
              row.opBal,
              row.dcsQty,
              row.dispatchQty,
              row.localSaleQty,
              row.balanceQty,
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
