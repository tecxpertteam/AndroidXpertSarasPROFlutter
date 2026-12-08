import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/dbt_entry/data/models/dbt_register_models.dart';
import 'package:saras_pro/features/dbt_entry/presentation/utils/dbt_register_summary_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('DbtRegisterSummaryExcel builds SpreadsheetML with summary columns', () {
    final l10n = AppLocalizationsEn();
    final xml = DbtRegisterSummaryExcel.buildXml(
      l10n: l10n,
      vlcName: 'Society A',
      vlcCode: 'V001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      rows: const [
        DbtSummaryRow(
          vlcCodeUploader: 'V001',
          mpCode: 'F001',
          mpName: 'Ram',
          qty: '120',
          amount: '5400',
          fatherName: 'Shyam',
          mpAccountNo: '123456',
          mpIfscNo: 'SBIN0001',
          mpBank: 'SBI',
          status: 'Approve',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('Society A'));
    expect(xml, contains('Ram'));
    expect(xml, contains('SBIN0001'));
    expect(xml, contains(l10n.bank));
  });
}
