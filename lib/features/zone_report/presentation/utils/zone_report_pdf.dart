import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../l10n/app_localizations.dart';
import '../../data/models/zone_report_models.dart';
import '../providers/zone_report_providers.dart';

/// Native `ZoneUserReportActivity.createPdf` / `createRouteWisePdf`.
class ZoneReportPdf {
  ZoneReportPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String asOnDate,
    required ZoneReportViewMode viewMode,
    required List<ZoneReportRow> rows,
  }) async {
    final doc = pw.Document();
    final title = viewMode == ZoneReportViewMode.summary
        ? l10n.zoneReport
        : '${l10n.zoneReport} — ${l10n.zoneViewRouteWise}';
    final summary = viewMode == ZoneReportViewMode.summary;

    final headers = summary
        ? [
            l10n.srNo,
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
          ]
        : [
            l10n.srNo,
            l10n.route,
            l10n.zone,
            l10n.dispatch,
            l10n.opBal,
            l10n.dcsQty,
            l10n.dispatchQty,
            l10n.localSaleQty,
            l10n.balanceQty,
          ];

    final data = <List<String>>[
      for (var i = 0; i < rows.length; i++)
        summary
            ? [
                '${i + 1}',
                rows[i].routeCode ?? '',
                rows[i].zoneName ?? '',
                rows[i].mccName ?? '',
                rows[i].mccCodeVlcUploader ?? '',
                rows[i].dispatch ?? '',
                rows[i].opBal ?? l10n.na,
                rows[i].dcsQty ?? l10n.na,
                rows[i].dispatchQty ?? l10n.na,
                rows[i].localSaleQty ?? l10n.na,
                rows[i].balanceQty ?? l10n.na,
              ]
            : [
                '${i + 1}',
                rows[i].routeCode ?? '',
                rows[i].zoneName ?? '',
                rows[i].dispatch ?? '',
                rows[i].opBal ?? l10n.na,
                rows[i].dcsQty ?? l10n.na,
                rows[i].dispatchQty ?? l10n.na,
                rows[i].localSaleQty ?? l10n.na,
                rows[i].balanceQty ?? l10n.na,
              ],
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              title,
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 12),
          pw.Text('${l10n.asOnDate}: $asOnDate'),
          pw.SizedBox(height: 12),
          pw.TableHelper.fromTextArray(
            headers: headers,
            data: data,
            headerStyle: const pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 8,
            ),
            cellStyle: const pw.TextStyle(fontSize: 7),
            cellAlignment: pw.Alignment.center,
            headerDecoration: const pw.BoxDecoration(
              border: pw.Border(bottom: pw.BorderSide(width: 0.5)),
            ),
            border: pw.TableBorder.all(width: 0.3),
          ),
        ],
      ),
    );

    return doc.save();
  }
}
