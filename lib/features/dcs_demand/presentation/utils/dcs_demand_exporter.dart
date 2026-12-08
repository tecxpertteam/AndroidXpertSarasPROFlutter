import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dcs_demand_models.dart';
import 'dcs_approved_demand_excel.dart';
import 'dcs_approved_demand_pdf.dart';
import 'dcs_demand_excel.dart';
import 'dcs_demand_pdf.dart';

class DcsDemandExporter {
  DcsDemandExporter._();

  static String _safeName(String? fileName, String fallbackPrefix) {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final raw = (fileName == null || fileName.trim().isEmpty)
        ? '$fallbackPrefix$stamp'
        : fileName.trim();
    return raw.replaceAll(RegExp(r'[^\w\-]+'), '_');
  }

  static Future<void> shareDemandCsv({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DcsDemandRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.societyLine(societyName, vlcCode));
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();
    buffer.writeln(
      csv.header([
        l10n.docDate,
        l10n.itemCode,
        l10n.itemDescription,
        l10n.uom,
        l10n.qty,
        l10n.rate,
        l10n.amount,
        l10n.status,
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.docDate),
          CsvLabels.cell(row.itemCode),
          CsvLabels.cell(row.itemDescription),
          CsvLabels.cell(row.uom),
          CsvLabels.cell('${row.qty ?? ''}'),
          CsvLabels.cell('${row.rate ?? ''}'),
          CsvLabels.cell('${row.amount ?? ''}'),
          CsvLabels.cell('${row.status ?? ''}'),
        ].join(','),
      );
    }
    await _shareCsv(buffer.toString(), 'DCS_Demand', l10n.menuDcsDemand);
  }

  static Future<void> shareDemandPdf({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DcsDemandRow> rows,
    String? fileName,
  }) async {
    final bytes = await DcsDemandPdf.build(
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
        subject: l10n.menuDcsDemand,
        text: base,
      ),
    );
  }

  static Future<void> shareDemandExcel({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DcsDemandRow> rows,
    String? fileName,
  }) async {
    final xml = DcsDemandExcel.buildXml(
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
        subject: l10n.menuDcsDemand,
        text: base,
      ),
    );
  }

  static Future<void> shareApprovedCsv({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DcsApprovedDemandRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.societyLine(societyName, vlcCode));
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();
    buffer.writeln(
      csv.header([
        l10n.docDate,
        l10n.itemCode,
        l10n.itemDescription,
        l10n.uom,
        l10n.qty,
        l10n.approveQty,
        l10n.rate,
        l10n.amount,
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.docDate),
          CsvLabels.cell(row.itemCode),
          CsvLabels.cell(row.itemDescription),
          CsvLabels.cell(row.uom),
          CsvLabels.cell('${row.qty ?? ''}'),
          CsvLabels.cell('${row.approveQty ?? ''}'),
          CsvLabels.cell('${row.rate ?? ''}'),
          CsvLabels.cell('${row.amount ?? ''}'),
        ].join(','),
      );
    }
    await _shareCsv(
      buffer.toString(),
      'DCS_Approved_Demand',
      l10n.menuDcsApprovedDemand,
    );
  }

  static Future<void> shareApprovedPdf({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DcsApprovedDemandRow> rows,
    String? fileName,
  }) async {
    final bytes = await DcsApprovedDemandPdf.build(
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
        subject: l10n.menuDcsApprovedDemand,
        text: base,
      ),
    );
  }

  static Future<void> shareApprovedExcel({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DcsApprovedDemandRow> rows,
    String? fileName,
  }) async {
    final xml = DcsApprovedDemandExcel.buildXml(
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
        subject: l10n.menuDcsApprovedDemand,
        text: base,
      ),
    );
  }

  static Future<void> _shareCsv(
    String content,
    String prefix,
    String subject,
  ) async {
    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/${prefix}_$stamp.csv');
    await file.writeAsString(content);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: subject,
      ),
    );
  }
}
