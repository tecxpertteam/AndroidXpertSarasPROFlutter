import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../l10n/app_localizations.dart';
import '../../data/models/dbt_register_models.dart';

/// Native `DBTRegisterActivity` summary PDF (columns aligned with Flutter CSV).
class DbtRegisterSummaryPdf {
  DbtRegisterSummaryPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String vlcName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<DbtSummaryRow> rows,
  }) async {
    final doc = pw.Document();
    final headers = [
      l10n.srNo,
      l10n.dcsCode,
      l10n.mpCode,
      l10n.mpName,
      l10n.qty,
      l10n.amount,
      l10n.fatherName,
      l10n.accountNo,
      l10n.ifsc,
      l10n.bank,
      l10n.status,
    ];
    final data = [
      for (var i = 0; i < rows.length; i++)
        [
          '${i + 1}',
          rows[i].vlcCodeUploader ?? '',
          rows[i].mpCode ?? '',
          rows[i].mpName ?? '',
          rows[i].qty ?? '',
          rows[i].amount ?? '',
          rows[i].fatherName ?? '',
          rows[i].mpAccountNo ?? '',
          rows[i].mpIfscNo ?? '',
          rows[i].mpBank ?? '',
          rows[i].status ?? '',
        ],
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(16),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuDbtRegister,
              style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 10),
          pw.Text('${l10n.society}: $vlcName [$vlcCode]'),
          pw.Text('${l10n.period}: $fromDate ${l10n.toConnector} $toDate'),
          pw.SizedBox(height: 10),
          pw.TableHelper.fromTextArray(
            headers: headers,
            data: data,
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 6,
            ),
            cellStyle: const pw.TextStyle(fontSize: 5),
            cellAlignment: pw.Alignment.center,
            border: pw.TableBorder.all(width: 0.3),
          ),
        ],
      ),
    );
    return doc.save();
  }
}
