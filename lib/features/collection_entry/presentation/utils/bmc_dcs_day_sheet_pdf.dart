import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../bmc_truck_sheet/data/models/bmc_truck_sheet_models.dart';
import '../providers/bmc_dcs_collection_providers.dart';

/// Native `CollectionEntryActivity.createPdf` — Dispatch Voucher layout.
class BmcDcsDaySheetPdf {
  BmcDcsDaySheetPdf._();

  static Future<Uint8List> build({
    required BmcDcsCollectionState state,
    required String mccName,
    required String userName,
  }) async {
    final doc = pw.Document();
    final trips = state.trips;
    final dcsRows = state.dayDcs.isNotEmpty
        ? state.dayDcs
        : state.clusterDcs
              .map(
                (d) => BmcTruckDcs(
                  vlcCode: d.vlcCode ?? d.vlcCodeUploader,
                  shift: d.iShift,
                  qty: '${d.qty ?? ''}',
                  fat: '${d.fat ?? ''}',
                  snf: '${d.snf ?? ''}',
                ),
              )
              .toList();
    final vehicle = trips.isNotEmpty ? trips.first.vehicleNo : '';
    final stamped = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(28),
        build: (context) => [
          pw.Center(
            child: pw.Column(
              children: [
                pw.Text(
                  'JAIPUR DAIRY',
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  '(JAIPUR JILA DUGDH UTPADAK SAHAKARI SANGH LTD.)',
                  style: const pw.TextStyle(fontSize: 12),
                ),
                pw.Text(
                  'Near Gandhi Nagar Railway station Jaipur-302015',
                  style: pw.TextStyle(
                    fontSize: 10,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 6),
                pw.Text(
                  'BULK MILK COOLER',
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(mccName, style: const pw.TextStyle(fontSize: 11)),
                pw.Text(
                  'DISPATCH VOUCHER',
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 16),
          _kvRow(
            'Truck Sheet Serial number : ${state.truckSheetSNo}',
            'Route No. :',
          ),
          _kvRow('Tanker No : $vehicle', 'Driver Name. ${state.driverName}'),
          _kvRow(
            'Arrival Time : ${state.arriveTime}',
            'Dispatch Time : ${state.dispatchTime}',
          ),
          _kvRow('Seal No. : ${state.lastBmcSealNo}', ''),
          pw.SizedBox(height: 12),
          pw.TableHelper.fromTextArray(
            headers: const [
              'SI.No.',
              'Trip No.',
              'Gaze',
              'Qty',
              'Fat',
              'Snf',
              'Temp',
            ],
            data: [
              for (var i = 0; i < trips.length; i++)
                [
                  '${i + 1}',
                  trips[i].tripNo,
                  trips[i].gazeReading,
                  trips[i].qty,
                  trips[i].fat,
                  trips[i].snf,
                  trips[i].temp,
                ],
            ],
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            cellAlignment: pw.Alignment.centerLeft,
            headerDecoration: const pw.BoxDecoration(
              border: pw.Border(bottom: pw.BorderSide(width: 0.5)),
            ),
          ),
          pw.SizedBox(height: 20),
          pw.Center(
            child: pw.Text(
              'DCS Collection',
              style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 8),
          pw.TableHelper.fromTextArray(
            headers: const [
              'SI.No',
              'Shift',
              'DCS Code',
              'Qty',
              'Fat%',
              'SNF%',
            ],
            data: [
              for (var i = 0; i < dcsRows.length; i++)
                [
                  '${i + 1}',
                  dcsRows[i].shift ?? '',
                  dcsRows[i].vlcCode ?? dcsRows[i].vlcCodeUploader ?? '',
                  dcsRows[i].qty ?? '',
                  dcsRows[i].fat ?? '',
                  dcsRows[i].snf ?? '',
                ],
            ],
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            cellAlignment: pw.Alignment.centerLeft,
          ),
          pw.SizedBox(height: 24),
          _kvRow(userName, stamped),
        ],
      ),
    );

    return doc.save();
  }

  static pw.Widget _kvRow(String left, String right) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Expanded(
            child: pw.Text(
              left,
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10),
            ),
          ),
          pw.Text(
            right,
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
