import '../../../../l10n/app_localizations.dart';
import '../../data/models/dbt_register_models.dart';

/// SpreadsheetML workbook Excel opens as `.xls`.
class DbtRegisterSummaryExcel {
  DbtRegisterSummaryExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String vlcName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DbtSummaryRow> rows,
  }) {
    final sheetName = '$fromDate to $toDate'.replaceAll(
      RegExp(r'[\\/*?:\[\]]'),
      '_',
    );
    final safeSheet = sheetName.isEmpty ? 'DBTRegister' : sheetName;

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

    row(['${l10n.society}: $vlcName [$vlcCode]']);
    row(['${l10n.period}: $fromDate ${l10n.toConnector} $toDate']);
    row(const []);
    row([
      l10n.dcsCode,
      l10n.mpCode,
      l10n.mpName,
      l10n.qty,
      l10n.amount,
      l10n.fatherName,
      l10n.accountNo,
      l10n.ifsc,
      l10n.bank,
      l10n.status,
    ]);
    for (final r in rows) {
      row([
        r.vlcCodeUploader,
        r.mpCode,
        r.mpName,
        r.qty,
        r.amount,
        r.fatherName,
        r.mpAccountNo,
        r.mpIfscNo,
        r.mpBank,
        r.status,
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
