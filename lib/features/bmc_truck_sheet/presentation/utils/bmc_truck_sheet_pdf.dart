import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/bmc_truck_sheet_models.dart';

/// Native `BMCCollectionReportActivity.createPdf`.
class BmcTruckSheetPdf {
  BmcTruckSheetPdf._();

  static Future<Uint8List> build({
    required AppLocalizations l10n,
    required String mccName,
    required String mccCode,
    required String date,
    required BmcTruckSheetData data,
  }) async {
    final csv = CsvLabels(l10n);
    final header = data.header;
    final vehicle = data.trips.isNotEmpty
        ? (data.trips.first.vehicleNo ?? '')
        : '';
    final doc = pw.Document();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              l10n.menuBmcTruckSheet,
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 8),
          pw.Text('$mccName [$mccCode]'),
          pw.Text('${l10n.date}: $date'),
          pw.SizedBox(height: 8),
          _line('${l10n.truckSheetSno}: ${header?.truckSheetSNo ?? l10n.na}'),
          _line('${l10n.vehicleNo}: $vehicle'),
          _line('${l10n.driver}: ${header?.driverName ?? l10n.na}'),
          _line('${l10n.arrival}: ${header?.arriveTime ?? ''}'),
          _line('${l10n.dispatch}: ${header?.dispatchTime ?? ''}'),
          _line('${l10n.lastBmcSeal}: ${header?.lastBmcSealNo ?? l10n.na}'),
          pw.SizedBox(height: 12),
          pw.Text(
            l10n.tripNo,
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12),
          ),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            headers: [
              l10n.srNo,
              l10n.tripNo,
              l10n.gaze,
              l10n.qty,
              l10n.fat,
              l10n.snf,
              l10n.temp,
              l10n.sampleNo,
              l10n.routeCode,
            ],
            data: [
              for (var i = 0; i < data.trips.length; i++)
                [
                  '${i + 1}',
                  data.trips[i].tripNo ?? '',
                  data.trips[i].gazeReading ?? '',
                  data.trips[i].qty ?? '',
                  data.trips[i].fat ?? '',
                  data.trips[i].snf ?? '',
                  data.trips[i].temp ?? '',
                  data.trips[i].sampleNo ?? '',
                  data.trips[i].routeCode ?? '',
                ],
            ],
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 8,
            ),
            cellStyle: const pw.TextStyle(fontSize: 7),
            cellAlignment: pw.Alignment.center,
            border: pw.TableBorder.all(width: 0.3),
          ),
          pw.SizedBox(height: 14),
          pw.Text(
            l10n.menuDcsCollection,
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12),
          ),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            headers: [
              l10n.srNo,
              l10n.shift,
              l10n.dcsCode,
              l10n.qty,
              l10n.fatPercent,
              l10n.snfPercent,
            ],
            data: [
              for (var i = 0; i < data.dcsRows.length; i++)
                [
                  '${i + 1}',
                  csv.shift(data.dcsRows[i].shift),
                  data.dcsRows[i].vlcCodeUploader ??
                      data.dcsRows[i].vlcCode ??
                      '',
                  data.dcsRows[i].qty ?? '',
                  data.dcsRows[i].fat ?? '',
                  data.dcsRows[i].snf ?? '',
                ],
            ],
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 8,
            ),
            cellStyle: const pw.TextStyle(fontSize: 7),
            cellAlignment: pw.Alignment.center,
            border: pw.TableBorder.all(width: 0.3),
          ),
          if (header != null) ...[
            pw.SizedBox(height: 14),
            _line(
              '${l10n.ownBmc} ${l10n.morning}: '
              '${l10n.qty} ${header.ownBmcQty ?? l10n.na}, '
              '${l10n.fat} ${header.ownBmcFat ?? l10n.na}, '
              '${l10n.snf} ${header.ownBmcSnf ?? l10n.na}',
            ),
            _line(
              '${l10n.ownBmc} ${l10n.evening}: '
              '${l10n.qty} ${header.ownBmcQtyE ?? l10n.na}, '
              '${l10n.fat} ${header.ownBmcFatE ?? l10n.na}, '
              '${l10n.snf} ${header.ownBmcSnfE ?? l10n.na}',
            ),
            _line(
              '${l10n.localSale} ${l10n.morning}: '
              '${header.ownBmcLooseSaleQty ?? l10n.na}',
            ),
            _line(
              '${l10n.localSale} ${l10n.evening}: '
              '${header.ownBmcLooseSaleQtyE ?? l10n.na}',
            ),
          ],
        ],
      ),
    );
    return doc.save();
  }

  static pw.Widget _line(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 3),
      child: pw.Text(text, style: const pw.TextStyle(fontSize: 10)),
    );
  }
}
