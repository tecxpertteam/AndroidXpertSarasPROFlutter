import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/bmc_truck_sheet_models.dart';
import 'bmc_truck_sheet_excel.dart';
import 'bmc_truck_sheet_pdf.dart';

class BmcTruckSheetExporter {
  BmcTruckSheetExporter._();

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
    required String date,
    required BmcTruckSheetData data,
  }) async {
    final csv = CsvLabels(l10n);
    final buffer = StringBuffer();
    final header = data.header;
    buffer.writeln(csv.meta(l10n.mcc, '$mccName [$mccCode]'));
    buffer.writeln(csv.meta(l10n.date, date));
    if (header != null) {
      buffer.writeln(csv.meta(l10n.truckSheetSno, header.truckSheetSNo ?? ''));
      buffer.writeln(csv.meta(l10n.driver, header.driverName ?? ''));
      buffer.writeln(csv.meta(l10n.arrival, header.arriveTime ?? ''));
      buffer.writeln(csv.meta(l10n.dispatch, header.dispatchTime ?? ''));
      buffer.writeln(csv.meta(l10n.lastBmcSeal, header.lastBmcSealNo ?? ''));
      buffer.writeln(
        csv.meta(l10n.vehicleNo, data.trips.firstOrNull?.vehicleNo ?? ''),
      );
    }
    buffer.writeln();

    buffer.writeln(
      csv.header([
        l10n.section,
        l10n.shift,
        l10n.qty,
        l10n.fat,
        l10n.snf,
        l10n.remarks,
      ]),
    );
    if (header != null) {
      buffer.writeln(
        [
          CsvLabels.cell(l10n.ownBmc),
          CsvLabels.cell(l10n.morning),
          CsvLabels.cell(header.ownBmcQty),
          CsvLabels.cell(header.ownBmcFat),
          CsvLabels.cell(header.ownBmcSnf),
          CsvLabels.cell(header.remarks),
        ].join(','),
      );
      buffer.writeln(
        [
          CsvLabels.cell(l10n.ownBmc),
          CsvLabels.cell(l10n.evening),
          CsvLabels.cell(header.ownBmcQtyE),
          CsvLabels.cell(header.ownBmcFatE),
          CsvLabels.cell(header.ownBmcSnfE),
          CsvLabels.cell(header.remarks),
        ].join(','),
      );
      buffer.writeln(
        [
          CsvLabels.cell(l10n.localSale),
          CsvLabels.cell(l10n.morning),
          CsvLabels.cell(header.ownBmcLooseSaleQty),
          CsvLabels.cell(''),
          CsvLabels.cell(''),
          CsvLabels.cell(''),
        ].join(','),
      );
      buffer.writeln(
        [
          CsvLabels.cell(l10n.localSale),
          CsvLabels.cell(l10n.evening),
          CsvLabels.cell(header.ownBmcLooseSaleQtyE),
          CsvLabels.cell(''),
          CsvLabels.cell(''),
          CsvLabels.cell(''),
        ].join(','),
      );
    }
    buffer.writeln();

    buffer.writeln(
      csv.header([
        l10n.tripNo,
        l10n.gaze,
        l10n.qty,
        l10n.fat,
        l10n.snf,
        l10n.temp,
        l10n.sampleNo,
        l10n.routeCode,
        l10n.vehicleNo,
      ]),
    );
    for (final trip in data.trips) {
      buffer.writeln(
        [
          CsvLabels.cell(trip.tripNo),
          CsvLabels.cell(trip.gazeReading),
          CsvLabels.cell(trip.qty),
          CsvLabels.cell(trip.fat),
          CsvLabels.cell(trip.snf),
          CsvLabels.cell(trip.temp),
          CsvLabels.cell(trip.sampleNo),
          CsvLabels.cell(trip.routeCode),
          CsvLabels.cell(trip.vehicleNo),
        ].join(','),
      );
    }
    buffer.writeln();

    buffer.writeln(
      csv.header([
        l10n.shift,
        l10n.dcsCode,
        l10n.dcsName,
        l10n.qty,
        l10n.fat,
        l10n.snf,
      ]),
    );
    for (final row in data.dcsRows) {
      buffer.writeln(
        [
          CsvLabels.cell(csv.shift(row.shift)),
          CsvLabels.cell(row.vlcCodeUploader),
          CsvLabels.cell(row.vlcName),
          CsvLabels.cell(row.qty),
          CsvLabels.cell(row.fat),
          CsvLabels.cell(row.snf),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/BMC_Truck_Sheet_$stamp.csv');
    await file.writeAsString(buffer.toString());
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'text/csv')],
        subject: l10n.menuBmcTruckSheet,
        text: '${l10n.menuBmcTruckSheet} — $mccName [$mccCode] $date',
      ),
    );
  }

  static Future<void> sharePdf({
    required AppLocalizations l10n,
    required String mccName,
    required String mccCode,
    required String date,
    required BmcTruckSheetData data,
    String? fileName,
  }) async {
    final bytes = await BmcTruckSheetPdf.build(
      l10n: l10n,
      mccName: mccName,
      mccCode: mccCode,
      date: date,
      data: data,
    );
    final base = _safeName(fileName, 'Saras_Pdf');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.pdf');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: l10n.menuBmcTruckSheet,
        text: base,
      ),
    );
  }

  static Future<void> shareExcel({
    required AppLocalizations l10n,
    required String mccName,
    required String mccCode,
    required String date,
    required BmcTruckSheetData data,
    String? fileName,
  }) async {
    final xml = BmcTruckSheetExcel.buildXml(
      l10n: l10n,
      mccName: mccName,
      mccCode: mccCode,
      date: date,
      data: data,
    );
    final base = _safeName(fileName, 'Saras_Excel');
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$base.xls');
    await file.writeAsString(xml, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/vnd.ms-excel')],
        subject: l10n.menuBmcTruckSheet,
        text: base,
      ),
    );
  }
}
