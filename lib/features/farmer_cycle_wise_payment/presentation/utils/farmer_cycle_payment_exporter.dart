import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/farmer_cycle_payment_models.dart';
import 'farmer_cycle_payment_excel.dart';
import 'farmer_cycle_payment_pdf.dart';

class FarmerCyclePaymentExporter {
  FarmerCyclePaymentExporter._();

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
    required List<FarmerCyclePaymentRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.meta(l10n.mpCode, mpCode));
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();
    buffer.writeln(
      csv.header([
        l10n.farmerCode,
        l10n.paymentCycle,
        l10n.qty,
        l10n.fatPercent,
        l10n.snfPercent,
        l10n.amount,
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.farmerCode),
          CsvLabels.cell(row.cycleWise),
          CsvLabels.cell(row.qty),
          CsvLabels.cell(row.avgFatPer),
          CsvLabels.cell(row.avgSnfPer),
          CsvLabels.cell(row.amount),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/Farmer_Cycle_Payment_$stamp.csv');
    await file.writeAsString(buffer.toString());
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.menuFarmerCycleWisePayment,
        text: '${l10n.menuFarmerCycleWisePayment} — $mpCode',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String mpCode,
    required String fromDate,
    required String toDate,
    required List<FarmerCyclePaymentRow> rows,
    String? fileName,
  }) async {
    final bytes = await FarmerCyclePaymentPdf.build(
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
        subject: l10n.menuFarmerCycleWisePayment,
        text: base,
      ),
    );
  }

  static Future<void> shareExcel({
    required AppLocalizations l10n,
    required String mpCode,
    required String fromDate,
    required String toDate,
    required List<FarmerCyclePaymentRow> rows,
    String? fileName,
  }) async {
    final xml = FarmerCyclePaymentExcel.buildXml(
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
        subject: l10n.menuFarmerCycleWisePayment,
        text: base,
      ),
    );
  }
}
