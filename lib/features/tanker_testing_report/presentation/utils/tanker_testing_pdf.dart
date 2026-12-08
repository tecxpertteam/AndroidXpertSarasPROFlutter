import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../l10n/app_localizations.dart';
import '../../data/models/tanker_testing_models.dart';

/// Native `ActivityTenkerTestingReport.createPdf`.
class TankerTestingPdf {
  TankerTestingPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String fromDate,
    required String toDate,
    required String userCode,
    required List<TankerTestingRow> rows,
  }) async {
    final doc = pw.Document();
    final headers = [
      l10n.date,
      l10n.tankerNo,
      l10n.tripNo,
      l10n.routeName,
      l10n.temp,
      l10n.fat,
      l10n.snf,
      l10n.retestingFat,
      l10n.retestingSnf,
    ];
    final data = [
      for (final row in rows)
        [
          row.documentDate ?? '',
          row.tankerNo ?? '',
          row.tripNo ?? '',
          row.routeName ?? '',
          row.temp ?? '',
          row.fat ?? '',
          row.snf ?? '',
          row.retestingFat ?? '',
          row.retestingSnf ?? '',
        ],
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuTankerTesting,
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 12),
          pw.Text('${l10n.userLabel}: $userCode'),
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
