import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/bmc_truck_sheet_models.dart';

/// SpreadsheetML workbook (native Excel export was commented out).
class BmcTruckSheetExcel {
  BmcTruckSheetExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String mccName,
    required String mccCode,
    required String date,
    required BmcTruckSheetData data,
  }) {
    final csv = CsvLabels(l10n);
    final header = data.header;
    final sheetName = date.replaceAll(RegExp(r'[\\/*?:\[\]]'), '_');
    final safeSheet = sheetName.isEmpty ? 'TruckSheet' : sheetName;

    final buffer = StringBuffer()
      ..writeln('<?xml version="1.0"?>')
      ..writeln('<?mso-application progid="Excel.Sheet"?>')
      ..writeln(
        '<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet" '
        'xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet">',
      )
      ..writeln('<Worksheet ss:Name="${_esc(safeSheet)}">')
      ..writeln('<Table>');

    void row(List<String?> cells) {
      buffer.write('<Row>');
      for (final c in cells) {
        buffer.write(
          '<Cell><Data ss:Type="String">${_esc(c ?? '')}</Data></Cell>',
        );
      }
      buffer.writeln('</Row>');
    }

    row(['$mccName [$mccCode]']);
    row(['${l10n.date}: $date']);
    if (header != null) {
      row(['${l10n.truckSheetSno}: ${header.truckSheetSNo ?? ''}']);
      row(['${l10n.driver}: ${header.driverName ?? ''}']);
      row(['${l10n.arrival}: ${header.arriveTime ?? ''}']);
      row(['${l10n.dispatch}: ${header.dispatchTime ?? ''}']);
      row(['${l10n.lastBmcSeal}: ${header.lastBmcSealNo ?? ''}']);
      row([
        '${l10n.vehicleNo}: ${data.trips.isNotEmpty ? (data.trips.first.vehicleNo ?? '') : ''}',
      ]);
    }
    row(const []);

    row([l10n.section, l10n.shift, l10n.qty, l10n.fat, l10n.snf, l10n.remarks]);
    if (header != null) {
      row([
        l10n.ownBmc,
        l10n.morning,
        header.ownBmcQty,
        header.ownBmcFat,
        header.ownBmcSnf,
        header.remarks,
      ]);
      row([
        l10n.ownBmc,
        l10n.evening,
        header.ownBmcQtyE,
        header.ownBmcFatE,
        header.ownBmcSnfE,
        header.remarks,
      ]);
      row([
        l10n.localSale,
        l10n.morning,
        header.ownBmcLooseSaleQty,
        '',
        '',
        '',
      ]);
      row([
        l10n.localSale,
        l10n.evening,
        header.ownBmcLooseSaleQtyE,
        '',
        '',
        '',
      ]);
    }
    row(const []);

    row([
      l10n.tripNo,
      l10n.gaze,
      l10n.qty,
      l10n.fat,
      l10n.snf,
      l10n.temp,
      l10n.sampleNo,
      l10n.routeCode,
      l10n.vehicleNo,
    ]);
    for (final trip in data.trips) {
      row([
        trip.tripNo,
        trip.gazeReading,
        trip.qty,
        trip.fat,
        trip.snf,
        trip.temp,
        trip.sampleNo,
        trip.routeCode,
        trip.vehicleNo,
      ]);
    }
    row(const []);

    row([l10n.shift, l10n.dcsCode, l10n.dcsName, l10n.qty, l10n.fat, l10n.snf]);
    for (final dcs in data.dcsRows) {
      row([
        csv.shift(dcs.shift),
        dcs.vlcCodeUploader,
        dcs.vlcName,
        dcs.qty,
        dcs.fat,
        dcs.snf,
      ]);
    }

    buffer
      ..writeln('</Table>')
      ..writeln('</Worksheet>')
      ..writeln('</Workbook>');
    return buffer.toString();
  }

  static String _esc(String value) {
    return value
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;');
  }
}
