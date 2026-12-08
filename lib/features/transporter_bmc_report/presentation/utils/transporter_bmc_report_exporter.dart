import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/transporter_bmc_report_models.dart';
import 'transporter_bmc_report_excel.dart';
import 'transporter_bmc_report_pdf.dart';

class TransporterBmcReportExporter {
  TransporterBmcReportExporter._();

  static String _safeName(String? fileName, String fallbackPrefix) {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final raw = (fileName == null || fileName.trim().isEmpty)
        ? '$fallbackPrefix$stamp'
        : fileName.trim();
    return raw.replaceAll(RegExp(r'[^\w\-]+'), '_');
  }

  static Future<void> shareCsv({
    required AppLocalizations l10n,
    required String date,
    required String route,
    required String userCode,
    required List<TransporterTripRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.meta(l10n.date, date));
    buffer.writeln(csv.meta(l10n.route, route));
    buffer.writeln(csv.meta(l10n.userLabel, userCode));
    buffer.writeln();
    buffer.writeln(
      csv.header([
        l10n.tripNo,
        l10n.bmcNo,
        l10n.mccName,
        l10n.sealNo,
        l10n.arrival,
        l10n.dispatch,
        l10n.gaze,
        l10n.sample,
        l10n.qty,
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.tripNo),
          CsvLabels.cell(row.mccCodeUploader),
          CsvLabels.cell(row.mccName),
          CsvLabels.cell(row.lastBmcSealNo),
          CsvLabels.cell(row.arriveTime),
          CsvLabels.cell(row.dispatchTime),
          CsvLabels.cell(row.gazeReading),
          CsvLabels.cell(row.sampleNo),
          CsvLabels.cell(row.qty),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/Transporter_BMC_Report_$stamp.csv');
    await file.writeAsString(buffer.toString());
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.menuTransportReport,
        text: '${l10n.menuTransportReport} — $route $date',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String date,
    required String route,
    required String userCode,
    required List<TransporterTripRow> rows,
    String? fileName,
  }) async {
    final bytes = await TransporterBmcReportPdf.build(
      l10n: l10n,
      date: date,
      route: route,
      userCode: userCode,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Pdf');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.pdf');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: l10n.menuTransportReport,
        text: base,
      ),
    );
  }

  static Future<void> shareExcel({
    required AppLocalizations l10n,
    required String date,
    required String route,
    required String userCode,
    required List<TransporterTripRow> rows,
    String? fileName,
  }) async {
    final xml = TransporterBmcReportExcel.buildXml(
      l10n: l10n,
      date: date,
      route: route,
      userCode: userCode,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Excel');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.xls');
    await file.writeAsString(xml, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/vnd.ms-excel')],
        subject: l10n.menuTransportReport,
        text: base,
      ),
    );
  }
}
