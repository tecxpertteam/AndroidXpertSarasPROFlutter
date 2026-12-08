import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/tanker_testing_models.dart';
import 'tanker_testing_excel.dart';
import 'tanker_testing_pdf.dart';

class TankerTestingExporter {
  TankerTestingExporter._();

  static String _safeName(String? fileName, String fallbackPrefix) {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final raw = (fileName == null || fileName.trim().isEmpty)
        ? '$fallbackPrefix$stamp'
        : fileName.trim();
    return raw.replaceAll(RegExp(r'[^\w\-]+'), '_');
  }

  static Future<void> shareCsv({
    required AppLocalizations l10n,
    required String fromDate,
    required String toDate,
    required String userCode,
    required List<TankerTestingRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.meta(l10n.userLabel, userCode));
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();
    buffer.writeln(
      csv.header([
        l10n.date,
        l10n.tankerNo,
        l10n.tripNo,
        l10n.routeName,
        l10n.temp,
        l10n.fat,
        l10n.snf,
        l10n.retestingFat,
        l10n.retestingSnf,
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.documentDate),
          CsvLabels.cell(row.tankerNo),
          CsvLabels.cell(row.tripNo),
          CsvLabels.cell(row.routeName),
          CsvLabels.cell(row.temp),
          CsvLabels.cell(row.fat),
          CsvLabels.cell(row.snf),
          CsvLabels.cell(row.retestingFat),
          CsvLabels.cell(row.retestingSnf),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/Tanker_Testing_Report_$stamp.csv');
    await file.writeAsString(buffer.toString());
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.menuTankerTesting,
        text:
            '${l10n.menuTankerTesting} — $fromDate ${l10n.toConnector} $toDate',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String fromDate,
    required String toDate,
    required String userCode,
    required List<TankerTestingRow> rows,
    String? fileName,
  }) async {
    final bytes = await TankerTestingPdf.build(
      l10n: l10n,
      fromDate: fromDate,
      toDate: toDate,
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
        subject: l10n.menuTankerTesting,
        text: base,
      ),
    );
  }

  static Future<void> shareExcel({
    required AppLocalizations l10n,
    required String fromDate,
    required String toDate,
    required String userCode,
    required List<TankerTestingRow> rows,
    String? fileName,
  }) async {
    final xml = TankerTestingExcel.buildXml(
      l10n: l10n,
      fromDate: fromDate,
      toDate: toDate,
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
        subject: l10n.menuTankerTesting,
        text: base,
      ),
    );
  }
}
