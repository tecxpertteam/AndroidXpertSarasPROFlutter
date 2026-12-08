import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dbt_register_models.dart';
import 'dbt_monthly_excel.dart';
import 'dbt_monthly_pdf.dart';
import 'dbt_register_summary_excel.dart';
import 'dbt_register_summary_pdf.dart';

/// CSV / PDF / Excel export for DBT register + monthly reports.
class DbtRegisterExporter {
  DbtRegisterExporter._();

  static String _safeName(String? fileName, String fallbackPrefix) {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final raw = (fileName == null || fileName.trim().isEmpty)
        ? '$fallbackPrefix$stamp'
        : fileName.trim();
    return raw.replaceAll(RegExp(r'[^\w\-]+'), '_');
  }

  static Future<void> shareSummaryCsv({
    required AppLocalizations l10n,
    required String vlcName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DbtSummaryRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.societyLine(vlcName, vlcCode));
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();
    buffer.writeln(
      csv.header([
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
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.vlcCodeUploader),
          CsvLabels.cell(row.mpCode),
          CsvLabels.cell(row.mpName),
          CsvLabels.cell(row.qty),
          CsvLabels.cell(row.amount),
          CsvLabels.cell(row.fatherName),
          CsvLabels.cell(row.mpAccountNo),
          CsvLabels.cell(row.mpIfscNo),
          CsvLabels.cell(row.mpBank),
          CsvLabels.cell(row.status),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/DBT_Register_$stamp.csv');
    await file.writeAsString(buffer.toString());

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject:
            '${l10n.menuDbtRegister} $fromDate ${l10n.toConnector} $toDate',
        text: '${l10n.menuDbtRegister} — $vlcName [$vlcCode]',
      ),
    );
  }

  static Future<void> shareSummaryPdf({
    required AppLocalizations l10n,
    required String vlcName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DbtSummaryRow> rows,
    String? fileName,
  }) async {
    final bytes = await DbtRegisterSummaryPdf.build(
      l10n: l10n,
      vlcName: vlcName,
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
        subject: l10n.menuDbtRegister,
        text: base,
      ),
    );
  }

  static Future<void> shareSummaryExcel({
    required AppLocalizations l10n,
    required String vlcName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DbtSummaryRow> rows,
    String? fileName,
  }) async {
    final xml = DbtRegisterSummaryExcel.buildXml(
      l10n: l10n,
      vlcName: vlcName,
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
        subject: l10n.menuDbtRegister,
        text: base,
      ),
    );
  }

  static Future<void> shareMonthlyCsv({
    required AppLocalizations l10n,
    required String vlcName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DbtMonthlyItem> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.societyLine(vlcName, vlcCode));
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();
    buffer.writeln(
      csv.header([
        l10n.farmerCode,
        l10n.month,
        l10n.qty,
        l10n.amount,
        l10n.status,
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.farmerCode),
          CsvLabels.cell(row.month),
          CsvLabels.cell(row.qty),
          CsvLabels.cell(row.amount),
          CsvLabels.cell(row.status),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/DBT_Monthly_$stamp.csv');
    await file.writeAsString(buffer.toString());

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject:
            '${l10n.dbtFarmerMonthly} $fromDate ${l10n.toConnector} $toDate',
        text: '${l10n.farmerMonthlyReport} — $vlcName [$vlcCode]',
      ),
    );
  }

  static Future<void> shareMonthlyPdf({
    required AppLocalizations l10n,
    required String reportTitle,
    required String vlcName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DbtMonthlyItem> rows,
    String? fileName,
  }) async {
    final bytes = await DbtMonthlyPdf.build(
      l10n: l10n,
      reportTitle: reportTitle,
      vlcName: vlcName,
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
        subject: reportTitle,
        text: base,
      ),
    );
  }

  static Future<void> shareMonthlyExcel({
    required AppLocalizations l10n,
    required String reportTitle,
    required String vlcName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DbtMonthlyItem> rows,
    String? fileName,
  }) async {
    final xml = DbtMonthlyExcel.buildXml(
      l10n: l10n,
      vlcName: vlcName,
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
        subject: reportTitle,
        text: base,
      ),
    );
  }
}
