import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/society_collection_models.dart';

/// Native `ActSocietyCollection.createPdf`.
class SocietyCollectionPdf {
  SocietyCollectionPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<SocietyCollectionRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final doc = pw.Document();
    final headers = [
      l10n.date,
      l10n.shift,
      l10n.milkType,
      l10n.qty,
      l10n.fatPercent,
      l10n.snfPercent,
      l10n.amount,
    ];
    final data = [
      for (final row in rows)
        [
          row.date ?? '',
          csv.shift(row.shift),
          row.rejectType ?? '',
          _num(row.qty),
          row.fat ?? '',
          row.snf ?? '',
          _num(row.amount),
        ],
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuSocietyCollection,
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

  static String _num(String? value) {
    final n = double.tryParse(value ?? '');
    if (n == null) return value ?? '';
    return n.toStringAsFixed(2);
  }
}
