import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../l10n/app_localizations.dart';
import '../../data/models/dcs_demand_models.dart';

/// Native `DCSApprovedDemandActivity` PDF (columns aligned with Flutter CSV).
class DcsApprovedDemandPdf {
  DcsApprovedDemandPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DcsApprovedDemandRow> rows,
  }) async {
    final doc = pw.Document();
    final headers = [
      l10n.srNo,
      l10n.docDate,
      l10n.itemCode,
      l10n.itemDescription,
      l10n.uom,
      l10n.qty,
      l10n.approveQty,
      l10n.rate,
      l10n.amount,
    ];
    final data = [
      for (var i = 0; i < rows.length; i++)
        [
          '${i + 1}',
          rows[i].docDate ?? '',
          rows[i].itemCode ?? '',
          rows[i].itemDescription ?? '',
          rows[i].uom ?? '',
          '${rows[i].qty ?? ''}',
          '${rows[i].approveQty ?? ''}',
          '${rows[i].rate ?? ''}',
          '${rows[i].amount ?? ''}',
        ],
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuDcsApprovedDemand,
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
            border: pw.TableBorder.all(width: 0.3),
          ),
        ],
      ),
    );
    return doc.save();
  }
}
