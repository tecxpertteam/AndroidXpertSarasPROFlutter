import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/dbt_entry/data/models/dbt_register_models.dart';
import 'package:saras_pro/features/dbt_entry/presentation/utils/dbt_monthly_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('DbtMonthlyExcel builds SpreadsheetML with monthly columns', () {
    final l10n = AppLocalizationsEn();
    final xml = DbtMonthlyExcel.buildXml(
      l10n: l10n,
      vlcName: 'Society A',
      vlcCode: 'V001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      rows: const [
        DbtMonthlyItem(
          farmerCode: 'F001',
          month: 'Oct-2026',
          qty: '120',
          amount: '5400',
          status: 'Approve',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('Society A'));
    expect(xml, contains('F001'));
    expect(xml, contains('Approve'));
    expect(xml, contains(l10n.month));
  });
}
