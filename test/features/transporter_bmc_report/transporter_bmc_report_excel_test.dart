import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/transporter_bmc_report/data/models/transporter_bmc_report_models.dart';
import 'package:saras_pro/features/transporter_bmc_report/presentation/utils/transporter_bmc_report_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('TransporterBmcReportExcel builds SpreadsheetML with trip columns', () {
    final l10n = AppLocalizationsEn();
    final xml = TransporterBmcReportExcel.buildXml(
      l10n: l10n,
      date: '15-10-2026',
      route: 'Route A',
      userCode: 'U100',
      rows: const [
        TransporterTripRow(
          tripNo: '1',
          mccCodeUploader: 'M001',
          mccName: 'BMC One',
          lastBmcSealNo: 'S1',
          arriveTime: '08:00',
          dispatchTime: '09:00',
          gazeReading: '10',
          sampleNo: 'SMP1',
          qty: '500',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('U100'));
    expect(xml, contains('Route A'));
    expect(xml, contains('BMC One'));
    expect(xml, contains('SMP1'));
  });
}
