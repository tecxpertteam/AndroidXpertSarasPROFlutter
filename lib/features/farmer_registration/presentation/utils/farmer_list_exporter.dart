import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/farmer_registration_models.dart';
import 'farmer_list_excel.dart';
import 'farmer_list_pdf.dart';

/// Exports matching native Excel/PDF farmer-list columns.
class FarmerListExporter {
  FarmerListExporter._();

  static String _safeName(String? fileName, String fallbackPrefix) {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final raw = (fileName == null || fileName.trim().isEmpty)
        ? '$fallbackPrefix$stamp'
        : fileName.trim();
    return raw.replaceAll(RegExp(r'[^\w\-]+'), '_');
  }

  static Future<void> shareCsv({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required List<FarmerListItem> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.societyLineParen(societyName, vlcCode));
    buffer.writeln();
    buffer.writeln(
      csv.header([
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
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.mpCodeVlcUploader),
          CsvLabels.cell(row.mpName),
          CsvLabels.cell(row.gender),
          CsvLabels.cell(row.fatherName),
          CsvLabels.cell(row.telphone),
          CsvLabels.cell(row.janAadharNo),
          CsvLabels.cell(row.status),
          CsvLabels.cell(row.accountNo),
          CsvLabels.cell(row.bankName),
          CsvLabels.cell(row.ifscCode),
          CsvLabels.cell(row.jaNameEng),
          CsvLabels.cell(row.jaMobile),
          CsvLabels.cell(row.jaAcc),
          CsvLabels.cell(row.jaIfsc),
          CsvLabels.cell(row.jaBankName),
          CsvLabels.cell(row.janVerified),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/Saras_Farmer_List_$stamp.csv');
    await file.writeAsString(buffer.toString());

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.menuFarmerRegistration,
        text: '${l10n.menuFarmerRegistration} — $societyName ($vlcCode)',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required List<FarmerListItem> rows,
    String? fileName,
  }) async {
    final bytes = await FarmerListPdf.build(
      l10n: l10n,
      societyName: societyName,
      vlcCode: vlcCode,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Pdf');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.pdf');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: l10n.menuFarmerRegistration,
        text: base,
      ),
    );
  }

  static Future<void> shareExcel({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required List<FarmerListItem> rows,
    String? fileName,
  }) async {
    final xml = FarmerListExcel.buildXml(
      l10n: l10n,
      societyName: societyName,
      vlcCode: vlcCode,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Excel');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.xls');
    await file.writeAsString(xml, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/vnd.ms-excel')],
        subject: l10n.menuFarmerRegistration,
        text: base,
      ),
    );
  }
}
