import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dbt_vs_reco_models.dart';
import 'dbt_vs_reco_excel.dart';
import 'dbt_vs_reco_pdf.dart';

class DbtVsRecoExporter {
  DbtVsRecoExporter._();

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
    required bool zoneView,
    required List<DbtVsRecoRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();
    if (zoneView) {
      buffer.writeln(
        csv.header([
          l10n.zoneCode,
          l10n.zoneName,
          l10n.recoQty,
          l10n.mpCount,
          l10n.incentiveQty,
          l10n.status,
        ]),
      );
      for (final row in rows) {
        buffer.writeln(
          [
            CsvLabels.cell(row.zoneCode),
            CsvLabels.cell(row.zoneName),
            CsvLabels.cell(row.recoQty),
            CsvLabels.cell(row.mpCount),
            CsvLabels.cell(row.incentiveQty),
            CsvLabels.cell(row.status),
          ].join(','),
        );
      }
    } else {
      buffer.writeln(
        csv.header([
          l10n.dcsCode,
          l10n.dcsName,
          l10n.recoQty,
          l10n.mpCount,
          l10n.incentiveQty,
          l10n.status,
        ]),
      );
      for (final row in rows) {
        buffer.writeln(
          [
            CsvLabels.cell(row.dcsCode),
            CsvLabels.cell(row.dcsName),
            CsvLabels.cell(row.recoQty),
            CsvLabels.cell(row.mpCount),
            CsvLabels.cell(row.incentiveQty),
            CsvLabels.cell(row.status),
          ].join(','),
        );
      }
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/DBT_Vs_Reco_$stamp.csv');
    await file.writeAsString(buffer.toString());

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: '${l10n.menuDbtVsReco} $fromDate ${l10n.toConnector} $toDate',
        text: l10n.menuDbtVsReco,
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String fromDate,
    required String toDate,
    required bool zoneView,
    required List<DbtVsRecoRow> rows,
    String? fileName,
  }) async {
    final bytes = await DbtVsRecoPdf.build(
      l10n: l10n,
      fromDate: fromDate,
      toDate: toDate,
      zoneView: zoneView,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Pdf');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.pdf');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: l10n.menuDbtVsReco,
        text: base,
      ),
    );
  }

  static Future<void> shareExcel({
    required AppLocalizations l10n,
    required String fromDate,
    required String toDate,
    required bool zoneView,
    required List<DbtVsRecoRow> rows,
    String? fileName,
  }) async {
    final xml = DbtVsRecoExcel.buildXml(
      l10n: l10n,
      fromDate: fromDate,
      toDate: toDate,
      zoneView: zoneView,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Excel');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.xls');
    await file.writeAsString(xml, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/vnd.ms-excel')],
        subject: l10n.menuDbtVsReco,
        text: base,
      ),
    );
  }
}
