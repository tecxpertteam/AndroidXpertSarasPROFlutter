import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/farmer_milk_purchase_models.dart';

/// SpreadsheetML workbook Excel opens as `.xls`.
class FarmerMilkPurchaseExcel {
  FarmerMilkPurchaseExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String mpCode,
    required String fromDate,
    required String toDate,
    required List<FarmerMilkPurchaseRow> rows,
  }) {
    final csv = CsvLabels(l10n);
    final sheetName = '$fromDate to $toDate'.replaceAll(
      RegExp(r'[\\/*?:\[\]]'),
      '_',
    );
    final safeSheet = sheetName.isEmpty ? 'MilkPurchase' : sheetName;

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

    row(['${l10n.mpCode}: $mpCode']);
    row(['${l10n.period}: $fromDate ${l10n.toConnector} $toDate']);
    row(const []);
    row([
      l10n.date,
      l10n.shift,
      l10n.qty,
      l10n.avgFat,
      l10n.avgSnf,
      l10n.amount,
    ]);
    for (final r in rows) {
      row([
        r.docDate,
        csv.shift(r.shift),
        r.farmerQty,
        r.avgFat,
        r.avgSnf,
        r.amount,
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
