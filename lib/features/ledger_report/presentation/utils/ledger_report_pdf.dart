import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../l10n/app_localizations.dart';
import '../../data/models/ledger_report_models.dart';

/// Native `LedgerActivity.createPdf` data columns (Excel-aligned headers).
class LedgerReportPdf {
  LedgerReportPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<LedgerRow> rows,
  }) async {
    final doc = pw.Document();
    final headers = [
      l10n.sno,
      l10n.docNo,
      l10n.docDate,
      l10n.docType,
      l10n.sourceCode,
      l10n.narration,
      l10n.amount,
    ];
    final data = [
      for (final row in rows)
        [
          row.rowNo ?? '',
          row.docNo ?? '',
          row.docDate ?? '',
          row.docType ?? '',
          row.sourceCode ?? '',
          row.docNarr ?? '',
          row.amount ?? '',
        ],
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuLedgerReport,
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 12),
          pw.Text('${l10n.society}: $societyName [$vlcCode]'),
          pw.Text('${l10n.period}: $fromDate ${l10n.toConnector} $toDate'),
          pw.SizedBox(height: 12),
          pw.TableHelper.fromTextArray(
            headers: headers,
            data: data,
            headerStyle: pw.TextStyle(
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
