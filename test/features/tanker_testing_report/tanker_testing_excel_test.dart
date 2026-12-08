import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/tanker_testing_report/data/models/tanker_testing_models.dart';
import 'package:saras_pro/features/tanker_testing_report/presentation/utils/tanker_testing_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('TankerTestingExcel builds SpreadsheetML with native columns', () {
    final l10n = AppLocalizationsEn();
    final xml = TankerTestingExcel.buildXml(
      l10n: l10n,
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      userCode: 'U100',
      rows: const [
        TankerTestingRow(
          documentDate: '10-10-2026',
          tankerNo: 'RJ14AB1234',
          tripNo: '1',
          routeName: 'Route A',
          temp: '4',
          fat: '6.1',
          snf: '8.5',
          retestingFat: '6.0',
          retestingSnf: '8.4',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('U100'));
    expect(xml, contains('RJ14AB1234'));
    expect(xml, contains('Route A'));
    expect(xml, contains('01-10-2026 to 15-10-2026'));
  });
}
