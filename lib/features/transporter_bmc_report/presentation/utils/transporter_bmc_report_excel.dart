import '../../../../l10n/app_localizations.dart';
import '../../data/models/transporter_bmc_report_models.dart';

/// SpreadsheetML workbook (native had PDF only).
class TransporterBmcReportExcel {
  TransporterBmcReportExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String date,
    required String route,
    required String userCode,
    required List<TransporterTripRow> rows,
  }) {
    final sheetName = date.replaceAll(RegExp(r'[\\/*?:\[\]]'), '_');
    final safeSheet = sheetName.isEmpty ? 'Transport' : sheetName;

    final buffer = StringBuffer()
      ..writeln('<?xml version="1.0"?>')
      ..writeln('<?mso-application progid="Excel.Sheet"?>')
      ..writeln(
        '<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet" '
        'xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet">',
      )
      ..writeln('<Worksheet ss:Name="${_esc(safeSheet)}">')
      ..writeln('<Table>');

    void row(List<String?> cells) {
      buffer.write('<Row>');
      for (final c in cells) {
        buffer.write(
          '<Cell><Data ss:Type="String">${_esc(c ?? '')}</Data></Cell>',
        );
      }
      buffer.writeln('</Row>');
    }

    row(['${l10n.userLabel}: $userCode']);
    row(['${l10n.date}: $date']);
    row(['${l10n.route}: $route']);
    row(const []);
    row([
      l10n.tripNo,
      l10n.bmcNo,
      l10n.mccName,
      l10n.sealNo,
      l10n.arrival,
      l10n.dispatch,
      l10n.gaze,
      l10n.sample,
      l10n.qty,
    ]);
    for (final r in rows) {
      row([
        r.tripNo,
        r.mccCodeUploader,
        r.mccName,
        r.lastBmcSealNo,
        r.arriveTime,
        r.dispatchTime,
        r.gazeReading,
        r.sampleNo,
        r.qty,
      ]);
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
