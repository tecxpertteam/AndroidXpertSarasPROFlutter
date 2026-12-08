import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dcs_bmc_register_models.dart';
import '../providers/dcs_bmc_register_providers.dart';
import 'dcs_bmc_register_excel.dart';
import 'dcs_bmc_register_pdf.dart';

class DcsBmcRegisterExporter {
  DcsBmcRegisterExporter._();

  static String _safeName(String? fileName, String fallbackPrefix) {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final raw = (fileName == null || fileName.trim().isEmpty)
        ? '$fallbackPrefix$stamp'
        : fileName.trim();
    return raw.replaceAll(RegExp(r'[^\w\-]+'), '_');
  }

  static Future<void> shareCsv({
    required AppLocalizations l10n,
    required String mccName,
    required String mccCode,
    required DcsBmcRegisterState state,
  }) async {
    final type = state.reportType;
    if (type == null) return;

    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    buffer.writeln(csv.meta(l10n.mcc, '$mccName [$mccCode]'));
    buffer.writeln(csv.periodLine(state.fromDate ?? '', state.toDate ?? ''));
    buffer.writeln(csv.meta(l10n.typeLabel, type.label));
    buffer.writeln();

    switch (type) {
      case DcsBmcReportType.dcs:
        buffer.writeln(
          csv.header([
            l10n.sno,
            l10n.date,
            l10n.shift,
            l10n.dcsCode,
            l10n.qty,
            l10n.fatPercent,
            l10n.fatKg,
            l10n.snfPercent,
            l10n.snfKg,
          ]),
        );
        for (final r in state.dcsRows) {
          buffer.writeln(
            [
              CsvLabels.cell(r.sno),
              CsvLabels.cell(r.date),
              CsvLabels.cell(csv.shift(r.shift)),
              CsvLabels.cell(r.vlcCodeUploader),
              CsvLabels.cell(r.qty),
              CsvLabels.cell(r.fat),
              CsvLabels.cell(r.fatKg),
              CsvLabels.cell(r.snf),
              CsvLabels.cell(r.snfKg),
            ].join(','),
          );
        }
      case DcsBmcReportType.dispatch:
        buffer.writeln(
          csv.header([
            l10n.sno,
            l10n.date,
            l10n.route,
            l10n.tankerNo,
            l10n.trip,
            l10n.sample,
            l10n.gaze,
            l10n.qty,
            l10n.temp,
          ]),
        );
        for (final r in state.tripRows) {
          buffer.writeln(
            [
              CsvLabels.cell(r.sno),
              CsvLabels.cell(r.date),
              CsvLabels.cell(r.routeName),
              CsvLabels.cell(r.vehicleNo),
              CsvLabels.cell(r.tripNo),
              CsvLabels.cell(r.sampleNo),
              CsvLabels.cell(r.gazeReading),
              CsvLabels.cell(r.qty),
              CsvLabels.cell(r.temp),
            ].join(','),
          );
        }
      case DcsBmcReportType.qcReport:
        buffer.writeln(
          csv.header([
            l10n.date,
            l10n.tankerNo,
            l10n.sample,
            l10n.fat,
            l10n.snf,
            l10n.retestingFat,
            l10n.retestingSnf,
            l10n.clr,
          ]),
        );
        for (final r in state.qcRows) {
          buffer.writeln(
            [
              CsvLabels.cell(r.documentDate),
              CsvLabels.cell(r.tankerNo),
              CsvLabels.cell(r.sampleNo),
              CsvLabels.cell(r.originalFat),
              CsvLabels.cell(r.originalSnf),
              CsvLabels.cell(r.retestingFat),
              CsvLabels.cell(r.retestingSnf),
              CsvLabels.cell(r.retestingClr),
            ].join(','),
          );
        }
      case DcsBmcReportType.ownBmcFatSnf:
        buffer.writeln(
          csv.header([
            l10n.date,
            l10n.shift,
            l10n.qty,
            l10n.fat,
            l10n.snf,
            l10n.clr,
          ]),
        );
        for (final r in state.ownRows) {
          buffer.writeln(
            [
              CsvLabels.cell(r.docDate),
              CsvLabels.cell(csv.shift(r.shift)),
              CsvLabels.cell(r.qty),
              CsvLabels.cell(r.fatPer),
              CsvLabels.cell(r.snfPer),
              CsvLabels.cell(r.clr),
            ].join(','),
          );
        }
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/DCS_BMC_Register_$stamp.csv');
    await file.writeAsString(buffer.toString());
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.menuDcsBmcRegister,
        text: '${l10n.menuDcsBmcRegister} — ${type.label}',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String mccName,
    required String mccCode,
    required DcsBmcRegisterState state,
    String? fileName,
  }) async {
    final bytes = await DcsBmcRegisterPdf.build(
      l10n: l10n,
      mccName: mccName,
      mccCode: mccCode,
      state: state,
    );
    final base = _safeName(fileName, 'Saras_Pdf');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.pdf');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: l10n.menuDcsBmcRegister,
        text: base,
      ),
    );
  }

  static Future<void> shareExcel({
    required AppLocalizations l10n,
    required String mccName,
    required String mccCode,
    required DcsBmcRegisterState state,
    String? fileName,
  }) async {
    final xml = DcsBmcRegisterExcel.buildXml(
      l10n: l10n,
      mccName: mccName,
      mccCode: mccCode,
      state: state,
    );
    final base = _safeName(fileName, 'Saras_Excel');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.xls');
    await file.writeAsString(xml, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/vnd.ms-excel')],
        subject: l10n.menuDcsBmcRegister,
        text: base,
      ),
    );
  }
}
