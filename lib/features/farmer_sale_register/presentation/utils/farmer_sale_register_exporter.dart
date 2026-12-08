import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/farmer_sale_register_models.dart';
import 'farmer_sale_register_excel.dart';
import 'farmer_sale_register_pdf.dart';

class FarmerSaleRegisterExporter {
  FarmerSaleRegisterExporter._();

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
    required String fromDate,
    required String toDate,
    required List<FarmerSaleRegisterRow> rows,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.societyLine(societyName, vlcCode));
    buffer.writeln(csv.periodLine(fromDate, toDate));
    buffer.writeln();
    buffer.writeln(
      csv.header([
        l10n.itemCode,
        l10n.itemDescription,
        l10n.uom,
        l10n.opQty,
        l10n.receiveQty,
        l10n.farmerSaleQty,
        l10n.balanceQty,
      ]),
    );
    for (final row in rows) {
      buffer.writeln(
        [
          CsvLabels.cell(row.itemCode),
          CsvLabels.cell(row.itemDesc),
          CsvLabels.cell(row.uomCode),
          CsvLabels.cell(row.opQty),
          CsvLabels.cell(row.receiveQty),
          CsvLabels.cell(row.farmerSale),
          CsvLabels.cell(row.balanceQty),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/Farmer_Sale_Register_$stamp.csv');
    await file.writeAsString(buffer.toString());
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.menuFarmerSaleRegister,
        text: '${l10n.menuFarmerSaleRegister} — $societyName [$vlcCode]',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<FarmerSaleRegisterRow> rows,
    String? fileName,
  }) async {
    final bytes = await FarmerSaleRegisterPdf.build(
      l10n: l10n,
      societyName: societyName,
      vlcCode: vlcCode,
      fromDate: fromDate,
      toDate: toDate,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Pdf');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.pdf');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: l10n.menuFarmerSaleRegister,
        text: base,
      ),
    );
  }

  static Future<void> shareExcel({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required String fromDate,
    required String toDate,
    required List<FarmerSaleRegisterRow> rows,
    String? fileName,
  }) async {
    final xml = FarmerSaleRegisterExcel.buildXml(
      l10n: l10n,
      societyName: societyName,
      vlcCode: vlcCode,
      fromDate: fromDate,
      toDate: toDate,
      rows: rows,
    );
    final base = _safeName(fileName, 'Saras_Excel');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.xls');
    await file.writeAsString(xml, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/vnd.ms-excel')],
        subject: l10n.menuFarmerSaleRegister,
        text: base,
      ),
    );
  }
}
