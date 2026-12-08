import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/ledger_report/data/models/ledger_report_models.dart';
import 'package:saras_pro/features/ledger_report/presentation/utils/ledger_report_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('LedgerReportExcel builds SpreadsheetML with ledger columns', () {
    final l10n = AppLocalizationsEn();
    final xml = LedgerReportExcel.buildXml(
      l10n: l10n,
      societyName: 'Society A',
      vlcCode: 'V001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      rows: const [
        LedgerRow(
          rowNo: '1',
          docNo: 'D100',
          docDate: '10-10-2026',
          docType: 'Sale',
          sourceCode: 'SRC',
          docNarr: 'Milk sale',
          amount: '250.50',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('Society A'));
    expect(xml, contains('D100'));
    expect(xml, contains('Milk sale'));
    expect(xml, contains('250.50'));
  });
}
