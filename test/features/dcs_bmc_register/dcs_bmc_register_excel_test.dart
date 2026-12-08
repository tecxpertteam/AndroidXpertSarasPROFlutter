import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/dcs_bmc_register/data/models/dcs_bmc_register_models.dart';
import 'package:saras_pro/features/dcs_bmc_register/presentation/providers/dcs_bmc_register_providers.dart';
import 'package:saras_pro/features/dcs_bmc_register/presentation/utils/dcs_bmc_register_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('DcsBmcRegisterExcel DCS mode columns', () {
    final l10n = AppLocalizationsEn();
    final xml = DcsBmcRegisterExcel.buildXml(
      l10n: l10n,
      mccName: 'BMC',
      mccCode: 'M1',
      state: const DcsBmcRegisterState(
        fromDate: '01-10-2026',
        toDate: '15-10-2026',
        reportType: DcsBmcReportType.dcs,
        dcsRows: [
          DcsRegisterRow(
            sno: '1',
            date: '10-10-2026',
            shift: 'M',
            vlcCodeUploader: 'U1',
            qty: '20',
            fat: '6.1',
            fatKg: '1.2',
            snf: '8.5',
            snfKg: '1.7',
          ),
        ],
      ),
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('DCS'));
    expect(xml, contains('U1'));
    expect(xml, contains(l10n.fatKg));
  });

  test('DcsBmcRegisterExcel dispatch mode columns', () {
    final l10n = AppLocalizationsEn();
    final xml = DcsBmcRegisterExcel.buildXml(
      l10n: l10n,
      mccName: 'BMC',
      mccCode: 'M1',
      state: const DcsBmcRegisterState(
        reportType: DcsBmcReportType.dispatch,
        tripRows: [
          TripRegisterRow(
            sno: '1',
            routeName: 'R1',
            vehicleNo: 'RJ14',
            tripNo: '2',
            qty: '100',
          ),
        ],
      ),
    );
    expect(xml, contains('DISPATCH'));
    expect(xml, contains('RJ14'));
    expect(xml, contains(l10n.gaze));
  });
}
