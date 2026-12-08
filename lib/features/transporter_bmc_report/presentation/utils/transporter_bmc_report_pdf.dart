import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../l10n/app_localizations.dart';
import '../../data/models/transporter_bmc_report_models.dart';

/// Native `TransporterBMC_Collection_ReportActivity.createPdf`.
class TransporterBmcReportPdf {
  TransporterBmcReportPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String date,
    required String route,
    required String userCode,
    required List<TransporterTripRow> rows,
  }) async {
    final doc = pw.Document();
    final headers = [
      l10n.tripNo,
      l10n.bmcNo,
      l10n.mccName,
      l10n.sealNo,
      l10n.arrival,
      l10n.dispatch,
      l10n.gaze,
      l10n.sample,
      l10n.qty,
    ];
    final data = [
      for (final row in rows)
        [
          row.tripNo ?? '',
          row.mccCodeUploader ?? '',
          row.mccName ?? '',
          row.lastBmcSealNo ?? '',
          row.arriveTime ?? '',
          row.dispatchTime ?? '',
          row.gazeReading ?? '',
          row.sampleNo ?? '',
          row.qty ?? '',
        ],
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuTransportReport,
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 12),
          pw.Text('${l10n.userLabel}: $userCode'),
          pw.Text('${l10n.date}: $date'),
          pw.Text('${l10n.route}: $route'),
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
            border: pw.TableBorder.all(width: 0.3),
          ),
        ],
      ),
    );
    return doc.save();
  }
}
