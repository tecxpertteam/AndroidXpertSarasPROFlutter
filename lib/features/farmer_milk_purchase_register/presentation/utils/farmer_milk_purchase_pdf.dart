import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/farmer_milk_purchase_models.dart';

/// Native `ActivityFarmerMilkPurchaseRegister` PDF (columns aligned with Flutter CSV).
class FarmerMilkPurchasePdf {
  FarmerMilkPurchasePdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String mpCode,
    required String fromDate,
    required String toDate,
    required List<FarmerMilkPurchaseRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final doc = pw.Document();
    final headers = [
      l10n.srNo,
      l10n.date,
      l10n.shift,
      l10n.qty,
      l10n.avgFat,
      l10n.avgSnf,
      l10n.amount,
    ];
    final data = [
      for (var i = 0; i < rows.length; i++)
        [
          '${i + 1}',
          rows[i].docDate ?? '',
          csv.shift(rows[i].shift),
          rows[i].farmerQty ?? '',
          rows[i].avgFat ?? '',
          rows[i].avgSnf ?? '',
          rows[i].amount ?? '',
        ],
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuFarmerMilkPurchaseRegister,
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 12),
          pw.Text('${l10n.mpCode}: $mpCode'),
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
