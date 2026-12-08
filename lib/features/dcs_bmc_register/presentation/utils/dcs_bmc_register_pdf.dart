import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dcs_bmc_register_models.dart';
import '../providers/dcs_bmc_register_providers.dart';

/// Native `DCSBMCRegister.createPdf` / `createPdfTrip` (+ QC/Own via CSV columns).
class DcsBmcRegisterPdf {
  DcsBmcRegisterPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String mccName,
    required String mccCode,
    required DcsBmcRegisterState state,
  }) async {
    final type = state.reportType;
    if (type == null) {
      throw StateError('Report type required');
    }
    final csv = CsvLabels(l10n);
    final doc = pw.Document();
    late final List<String> headers;
    late final List<List<String>> data;

    switch (type) {
      case DcsBmcReportType.dcs:
        headers = [
          l10n.sno,
          l10n.date,
          l10n.shift,
          l10n.dcsCode,
          l10n.qty,
          l10n.fatPercent,
          l10n.fatKg,
          l10n.snfPercent,
          l10n.snfKg,
        ];
        data = [
          for (final r in state.dcsRows)
            [
              r.sno ?? '',
              r.date ?? '',
              csv.shift(r.shift),
              r.vlcCodeUploader ?? '',
              r.qty ?? '',
              r.fat ?? '',
              r.fatKg ?? '',
              r.snf ?? '',
              r.snfKg ?? '',
            ],
        ];
      case DcsBmcReportType.dispatch:
        headers = [
          l10n.sno,
          l10n.date,
          l10n.route,
          l10n.tankerNo,
          l10n.trip,
          l10n.sample,
          l10n.gaze,
          l10n.qty,
          l10n.temp,
        ];
        data = [
          for (final r in state.tripRows)
            [
              r.sno ?? '',
              r.date ?? '',
              r.routeName ?? '',
              r.vehicleNo ?? '',
              r.tripNo ?? '',
              r.sampleNo ?? '',
              r.gazeReading ?? '',
              r.qty ?? '',
              r.temp ?? '',
            ],
        ];
      case DcsBmcReportType.qcReport:
        headers = [
          l10n.date,
          l10n.tankerNo,
          l10n.sample,
          l10n.fat,
          l10n.snf,
          l10n.retestingFat,
          l10n.retestingSnf,
          l10n.clr,
        ];
        data = [
          for (final r in state.qcRows)
            [
              r.documentDate ?? '',
              r.tankerNo ?? '',
              r.sampleNo ?? '',
              r.originalFat ?? '',
              r.originalSnf ?? '',
              r.retestingFat ?? '',
              r.retestingSnf ?? '',
              r.retestingClr ?? '',
            ],
        ];
      case DcsBmcReportType.ownBmcFatSnf:
        headers = [
          l10n.date,
          l10n.shift,
          l10n.qty,
          l10n.fat,
          l10n.snf,
          l10n.clr,
        ];
        data = [
          for (final r in state.ownRows)
            [
              r.docDate ?? '',
              csv.shift(r.shift),
              r.qty ?? '',
              r.fatPer ?? '',
              r.snfPer ?? '',
              r.clr ?? '',
            ],
        ];
    }

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuDcsBmcRegister,
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 8),
          pw.Text('$mccName [$mccCode]'),
          pw.Text(
            '${l10n.period}: ${state.fromDate ?? ''} ${l10n.toConnector} ${state.toDate ?? ''}',
          ),
          pw.Text('${l10n.typeLabel}: ${type.label}'),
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
