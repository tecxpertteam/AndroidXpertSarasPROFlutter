import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/farmer_collection_models.dart';
import 'farmer_collection_excel.dart';
import 'farmer_collection_pdf.dart';

/// CSV / PDF / Excel export matching native farmer collection columns.
class FarmerCollectionExporter {
  FarmerCollectionExporter._();

  static String _safeName(String? fileName, String fallbackPrefix) {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final raw = (fileName == null || fileName.trim().isEmpty)
        ? '$fallbackPrefix$stamp'
        : fileName.trim();
    return raw.replaceAll(RegExp(r'[^\w\-]+'), '_');
  }

  static Future<void> shareCsv({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required bool showRateAmount,
    required List<FarmerCollLedgerRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.societyLine(societyName, vlcCode));
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();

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
    buffer.writeln(csv.header(headers));

    for (final row in rows) {
      final cells = [
        CsvLabels.cell(row.date),
        CsvLabels.cell(csv.shift(row.shift)),
        CsvLabels.cell(row.mpCode),
        CsvLabels.cell(row.uom),
        CsvLabels.cell(_qty(row.qty)),
        CsvLabels.cell(row.fatPct),
        CsvLabels.cell(row.snfPct),
        if (showRateAmount) ...[
          CsvLabels.cell(row.amount),
          CsvLabels.cell(row.incentiveRate),
          CsvLabels.cell(row.incentiveAmt),
        ],
      ];
      buffer.writeln(cells.join(','));
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/Farmer_Collection_$stamp.csv');
    await file.writeAsString(buffer.toString());

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.menuFarmerCollection,
        text: '${l10n.menuFarmerCollection} — $societyName [$vlcCode]',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required bool showRateAmount,
    required List<FarmerCollLedgerRow> rows,
    String? fileName,
  }) async {
    final bytes = await FarmerCollectionPdf.build(
      l10n: l10n,
      societyName: societyName,
      vlcCode: vlcCode,
      fromDate: fromDate,
      toDate: toDate,
      showRateAmount: showRateAmount,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Pdf');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.pdf');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: l10n.menuFarmerCollection,
        text: base,
      ),
    );
  }

  static Future<void> shareExcel({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required bool showRateAmount,
    required List<FarmerCollLedgerRow> rows,
    String? fileName,
  }) async {
    final xml = FarmerCollectionExcel.buildXml(
      l10n: l10n,
      societyName: societyName,
      vlcCode: vlcCode,
      fromDate: fromDate,
      toDate: toDate,
      showRateAmount: showRateAmount,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Excel');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.xls');
    await file.writeAsString(xml, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/vnd.ms-excel')],
        subject: l10n.menuFarmerCollection,
        text: base,
      ),
    );
  }

  static String _qty(String? value) {
    final n = double.tryParse(value ?? '');
    if (n == null) return value ?? '';
    return n.toStringAsFixed(2);
  }
}
