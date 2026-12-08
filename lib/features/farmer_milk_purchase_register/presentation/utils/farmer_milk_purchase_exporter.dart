import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/farmer_milk_purchase_models.dart';
import 'farmer_milk_purchase_excel.dart';
import 'farmer_milk_purchase_pdf.dart';

class FarmerMilkPurchaseExporter {
  FarmerMilkPurchaseExporter._();

  static String _safeName(String? fileName, String fallbackPrefix) {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final raw = (fileName == null || fileName.trim().isEmpty)
        ? '$fallbackPrefix$stamp'
        : fileName.trim();
    return raw.replaceAll(RegExp(r'[^\w\-]+'), '_');
  }

  static Future<void> shareCsv({
    required AppLocalizations l10n,
    required String mpCode,
    required String fromDate,
    required String toDate,
    required List<FarmerMilkPurchaseRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.meta(l10n.mpCode, mpCode));
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();
    buffer.writeln(
      csv.header([
        l10n.date,
        l10n.shift,
        l10n.qty,
        l10n.avgFat,
        l10n.avgSnf,
        l10n.amount,
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.docDate),
          CsvLabels.cell(csv.shift(row.shift)),
          CsvLabels.cell(row.farmerQty),
          CsvLabels.cell(row.avgFat),
          CsvLabels.cell(row.avgSnf),
          CsvLabels.cell(row.amount),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/Farmer_Milk_Purchase_$stamp.csv');
    await file.writeAsString(buffer.toString());
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.menuFarmerMilkPurchaseRegister,
        text: '${l10n.menuFarmerMilkPurchaseRegister} — $mpCode',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String mpCode,
    required String fromDate,
    required String toDate,
    required List<FarmerMilkPurchaseRow> rows,
    String? fileName,
  }) async {
    final bytes = await FarmerMilkPurchasePdf.build(
      l10n: l10n,
      mpCode: mpCode,
      fromDate: fromDate,
      toDate: toDate,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Pdf');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.pdf');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: l10n.menuFarmerMilkPurchaseRegister,
        text: base,
      ),
    );
  }

  static Future<void> shareExcel({
    required AppLocalizations l10n,
    required String mpCode,
    required String fromDate,
    required String toDate,
    required List<FarmerMilkPurchaseRow> rows,
    String? fileName,
  }) async {
    final xml = FarmerMilkPurchaseExcel.buildXml(
      l10n: l10n,
      mpCode: mpCode,
      fromDate: fromDate,
      toDate: toDate,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Excel');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.xls');
    await file.writeAsString(xml, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/vnd.ms-excel')],
        subject: l10n.menuFarmerMilkPurchaseRegister,
        text: base,
      ),
    );
  }
}
