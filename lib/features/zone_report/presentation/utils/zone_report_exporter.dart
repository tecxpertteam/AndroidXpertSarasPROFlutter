import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/zone_report_models.dart';
import '../providers/zone_report_providers.dart';
import 'zone_report_excel.dart';
import 'zone_report_pdf.dart';

class ZoneReportExporter {
  ZoneReportExporter._();

  static String _safeName(String? fileName, String fallbackPrefix) {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final raw = (fileName == null || fileName.trim().isEmpty)
        ? '$fallbackPrefix$stamp'
        : fileName.trim();
    return raw.replaceAll(RegExp(r'[^\w\-]+'), '_');
  }

  static Future<void> shareCsv({
    required AppLocalizations l10n,
    required String asOnDate,
    required ZoneReportViewMode viewMode,
    required List<ZoneReportRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    final modeLabel = viewMode == ZoneReportViewMode.summary
        ? l10n.zoneViewSummary
        : l10n.zoneViewRouteWise;
    buffer.writeln('${CsvLabels.cell(l10n.zoneReport)} — $modeLabel');
    buffer.writeln(
      '${CsvLabels.cell(l10n.asOnDate)}: ${CsvLabels.cell(asOnDate)}',
    );
    buffer.writeln();
    buffer.writeln(
      csv.header([
        l10n.route,
        l10n.zone,
        l10n.name,
        l10n.bmcUploader,
        l10n.dispatch,
        l10n.opBal,
        l10n.dcsQty,
        l10n.dispatchQty,
        l10n.localSaleQty,
        l10n.balanceQty,
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.routeCode),
          CsvLabels.cell(row.zoneName),
          CsvLabels.cell(row.mccName),
          CsvLabels.cell(row.mccCodeVlcUploader),
          CsvLabels.cell(row.dispatch),
          CsvLabels.cell(row.opBal),
          CsvLabels.cell(row.dcsQty),
          CsvLabels.cell(row.dispatchQty),
          CsvLabels.cell(row.localSaleQty),
          CsvLabels.cell(row.balanceQty),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/Zone_Report_$stamp.csv');
    await file.writeAsString(buffer.toString());
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.zoneReport,
        text: '${l10n.zoneReport} — $modeLabel — $asOnDate',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String asOnDate,
    required ZoneReportViewMode viewMode,
    required List<ZoneReportRow> rows,
    String? fileName,
  }) async {
    final bytes = await ZoneReportPdf.build(
      l10n: l10n,
      asOnDate: asOnDate,
      viewMode: viewMode,
      rows: rows,
    );
    final prefix = viewMode == ZoneReportViewMode.summary
        ? 'Zone_Report'
        : 'Zone_Route_Report';
    final base = _safeName(fileName, prefix);
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.pdf');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: l10n.zoneReport,
        text: base,
      ),
    );
  }

  static Future<void> shareExcel({
    required AppLocalizations l10n,
    required String asOnDate,
    required ZoneReportViewMode viewMode,
    required List<ZoneReportRow> rows,
    String? fileName,
  }) async {
    final xml = ZoneReportExcel.buildXml(
      l10n: l10n,
      asOnDate: asOnDate,
      viewMode: viewMode,
      rows: rows,
    );
    final prefix = viewMode == ZoneReportViewMode.summary
        ? 'Zone_Report'
        : 'Zone_Route_Report';
    final base = _safeName(fileName, prefix);
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.xls');
    await file.writeAsString(xml, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/vnd.ms-excel')],
        subject: l10n.zoneReport,
        text: base,
      ),
    );
  }

  /// Exposed for unit tests — PDF bytes only.
  static Future<Uint8List> buildPdfBytes({
    required AppLocalizations l10n,
    required String asOnDate,
    required ZoneReportViewMode viewMode,
    required List<ZoneReportRow> rows,
  }) {
    return ZoneReportPdf.build(
      l10n: l10n,
      asOnDate: asOnDate,
      viewMode: viewMode,
      rows: rows,
    );
  }
}
