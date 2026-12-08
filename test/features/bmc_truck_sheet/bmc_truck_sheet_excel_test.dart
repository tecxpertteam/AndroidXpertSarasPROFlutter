import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/bmc_truck_sheet/data/models/bmc_truck_sheet_models.dart';
import 'package:saras_pro/features/bmc_truck_sheet/presentation/utils/bmc_truck_sheet_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('BmcTruckSheetExcel builds multi-section SpreadsheetML', () {
    final l10n = AppLocalizationsEn();
    final xml = BmcTruckSheetExcel.buildXml(
      l10n: l10n,
      mccName: 'BMC One',
      mccCode: 'M001',
      date: '15-10-2026',
      data: const BmcTruckSheetData(
        header: BmcTruckHeader(
          truckSheetSNo: 'TS1',
          driverName: 'Ramesh',
          ownBmcQty: '100',
          ownBmcLooseSaleQty: '5',
        ),
        trips: [
          BmcTruckTrip(tripNo: '1', qty: '50', fat: '6.1', vehicleNo: 'RJ14AB'),
        ],
        dcsRows: [
          BmcTruckDcs(
            shift: 'M',
            vlcCodeUploader: 'U1',
            vlcName: 'Society',
            qty: '20',
          ),
        ],
      ),
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('BMC One'));
    expect(xml, contains('TS1'));
    expect(xml, contains('RJ14AB'));
    expect(xml, contains('U1'));
    expect(xml, contains(l10n.ownBmc));
  });
}
