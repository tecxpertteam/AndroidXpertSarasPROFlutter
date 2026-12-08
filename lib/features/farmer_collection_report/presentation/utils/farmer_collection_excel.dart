import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/farmer_collection_models.dart';

/// SpreadsheetML workbook Excel opens as `.xls`.
class FarmerCollectionExcel {
  FarmerCollectionExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required bool showRateAmount,
    required List<FarmerCollLedgerRow> rows,
  }) {
    final csv = CsvLabels(l10n);
    final sheetName = '$fromDate to $toDate'.replaceAll(
      RegExp(r'[\\/*?:\[\]]'),
      '_',
    );
    final headers = [
      l10n.date,
      l10n.shift,
      l10n.mpCode,
      l10n.uom,
      l10n.qty,
      l10n.fatPercent,
      l10n.snfPercent,
      if (showRateAmount) ...[
        l10n.amount,
        l10n.incentiveRate,
        l10n.incentiveAmt,
      ],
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
      '<Row><Cell><Data ss:Type="String">${_esc('${l10n.society}: $societyName ($vlcCode)')}</Data></Cell></Row>',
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
        row.date,
        csv.shift(row.shift),
        row.mpCode,
        row.uom,
        _qty(row.qty),
        row.fatPct,
        row.snfPct,
        if (showRateAmount) ...[
          row.amount,
          row.incentiveRate,
          row.incentiveAmt,
        ],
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

  static String _qty(String? value) {
    final n = double.tryParse(value ?? '');
    if (n == null) return value ?? '';
    return n.toStringAsFixed(2);
  }

  static String _esc(String value) {
    return value
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;');
  }
}
