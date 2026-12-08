import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/ledger_report_models.dart';
import 'ledger_report_excel.dart';
import 'ledger_report_pdf.dart';

class LedgerReportExporter {
  LedgerReportExporter._();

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
    required List<LedgerRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.societyLine(societyName, vlcCode));
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();
    buffer.writeln(
      csv.header([
        l10n.sno,
        l10n.docNo,
        l10n.docDate,
        l10n.docType,
        l10n.sourceCode,
        l10n.narration,
        l10n.amount,
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.rowNo),
          CsvLabels.cell(row.docNo),
          CsvLabels.cell(row.docDate),
          CsvLabels.cell(row.docType),
          CsvLabels.cell(row.sourceCode),
          CsvLabels.cell(row.docNarr),
          CsvLabels.cell(row.amount),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/Ledger_Report_$stamp.csv');
    await file.writeAsString(buffer.toString());
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.menuLedgerReport,
        text: '${l10n.menuLedgerReport} — $societyName [$vlcCode]',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<LedgerRow> rows,
    String? fileName,
  }) async {
    final bytes = await LedgerReportPdf.build(
      l10n: l10n,
      societyName: societyName,
      vlcCode: vlcCode,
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
        subject: l10n.menuLedgerReport,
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
    required List<LedgerRow> rows,
    String? fileName,
  }) async {
    final xml = LedgerReportExcel.buildXml(
      l10n: l10n,
      societyName: societyName,
      vlcCode: vlcCode,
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
        subject: l10n.menuLedgerReport,
        text: base,
      ),
    );
  }
}
