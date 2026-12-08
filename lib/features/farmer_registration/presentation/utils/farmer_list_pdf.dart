import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../l10n/app_localizations.dart';
import '../../data/models/farmer_registration_models.dart';

/// Native farmer-list PDF (columns aligned with Flutter CSV).
class FarmerListPdf {
  FarmerListPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required List<FarmerListItem> rows,
  }) async {
    final doc = pw.Document();
    final headers = [
      l10n.srNo,
      l10n.code,
      l10n.name,
      l10n.gender,
      l10n.fatherName,
      l10n.number,
      l10n.janAadhaar,
      l10n.status,
      l10n.accountNo,
      l10n.bankName,
      l10n.ifsc,
      l10n.jaName,
      l10n.jaMobile,
      l10n.jaAccountNo,
      l10n.jaIfsc,
      l10n.jaBankName,
      l10n.jaVerify,
    ];
    final data = [
      for (var i = 0; i < rows.length; i++)
        [
          '${i + 1}',
          rows[i].mpCodeVlcUploader ?? '',
          rows[i].mpName ?? '',
          rows[i].gender ?? '',
          rows[i].fatherName ?? '',
          rows[i].telphone ?? '',
          rows[i].janAadharNo ?? '',
          rows[i].status ?? '',
          rows[i].accountNo ?? '',
          rows[i].bankName ?? '',
          rows[i].ifscCode ?? '',
          rows[i].jaNameEng ?? '',
          rows[i].jaMobile ?? '',
          rows[i].jaAcc ?? '',
          rows[i].jaIfsc ?? '',
          rows[i].jaBankName ?? '',
          rows[i].janVerified ?? '',
        ],
    ];

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(16),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuFarmerRegistration,
              style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 10),
          pw.Text('${l10n.society}: $societyName ($vlcCode)'),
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
