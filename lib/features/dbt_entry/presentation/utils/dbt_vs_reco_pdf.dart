import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../l10n/app_localizations.dart';
import '../../data/models/dbt_vs_reco_models.dart';

/// Native `DBTVsReco.createPdf`.
class DbtVsRecoPdf {
  DbtVsRecoPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String fromDate,
    required String toDate,
    required bool zoneView,
    required List<DbtVsRecoRow> rows,
  }) async {
    final doc = pw.Document();
    final codeHeader = zoneView ? l10n.zoneCode : l10n.dcsCode;
    final nameHeader = zoneView ? l10n.zoneName : l10n.dcsName;
    final headers = [
      codeHeader,
      nameHeader,
      l10n.recoQty,
      l10n.mpCount,
      l10n.incentiveQty,
    ];
    final data = [
      for (final row in rows)
        [
          zoneView ? (row.zoneCode ?? '') : (row.dcsCode ?? ''),
          zoneView ? (row.zoneName ?? '') : (row.dcsName ?? ''),
          row.recoQty ?? '',
          row.mpCount ?? '',
          row.incentiveQty ?? '',
        ],
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuDbtVsReco,
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 12),
          pw.Text('${l10n.period}: $fromDate ${l10n.toConnector} $toDate'),
          pw.SizedBox(height: 12),
          pw.TableHelper.fromTextArray(
            headers: headers,
            data: data,
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 9,
            ),
            cellStyle: const pw.TextStyle(fontSize: 8),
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
