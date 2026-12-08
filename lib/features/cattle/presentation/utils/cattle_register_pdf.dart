import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../l10n/app_localizations.dart';
import '../../data/models/cattle_models.dart';

/// Native `ActivityCattleDetailRegister` PDF (list columns).
class CattleRegisterPdf {
  CattleRegisterPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String mpCode,
    required List<CattleListItem> rows,
  }) async {
    final doc = pw.Document();
    final headers = [
      l10n.srNo,
      l10n.lineNo,
      l10n.typeLabel,
      l10n.count,
      l10n.breed,
      l10n.status,
    ];
    final data = [
      for (var i = 0; i < rows.length; i++)
        [
          '${i + 1}',
          rows[i].lineNo ?? '',
          rows[i].typeOfAnimal ?? '',
          rows[i].countOfAnimal ?? '',
          rows[i].breedOfAnimal ?? '',
          rows[i].animalStatus ?? '',
        ],
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuCattleRegister,
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 12),
          pw.Text('${l10n.mpCode}: $mpCode'),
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
