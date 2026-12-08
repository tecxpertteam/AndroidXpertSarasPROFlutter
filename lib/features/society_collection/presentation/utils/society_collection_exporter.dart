import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/society_collection_models.dart';
import 'society_collection_excel.dart';
import 'society_collection_pdf.dart';

class SocietyCollectionExporter {
  SocietyCollectionExporter._();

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
    required List<SocietyCollectionRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.societyLine(societyName, vlcCode));
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();
    buffer.writeln(
      csv.header([
        l10n.date,
        l10n.shift,
        l10n.milkType,
        l10n.qty,
        l10n.fatPercent,
        l10n.snfPercent,
        l10n.amount,
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.date),
          CsvLabels.cell(csv.shift(row.shift)),
          CsvLabels.cell(row.rejectType),
          CsvLabels.cell(_num(row.qty)),
          CsvLabels.cell(row.fat),
          CsvLabels.cell(row.snf),
          CsvLabels.cell(_num(row.amount)),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/Society_Collection_$stamp.csv');
    await file.writeAsString(buffer.toString());
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.menuSocietyCollection,
        text: '${l10n.menuSocietyCollection} — $societyName [$vlcCode]',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<SocietyCollectionRow> rows,
    String? fileName,
  }) async {
    final bytes = await SocietyCollectionPdf.build(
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
        subject: l10n.menuSocietyCollection,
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
    required List<SocietyCollectionRow> rows,
    String? fileName,
  }) async {
    final xml = SocietyCollectionExcel.buildXml(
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
        subject: l10n.menuSocietyCollection,
        text: base,
      ),
    );
  }

  static String _num(String? value) {
    final n = double.tryParse(value ?? '');
    if (n == null) return value ?? '';
    return n.toStringAsFixed(2);
  }
}
