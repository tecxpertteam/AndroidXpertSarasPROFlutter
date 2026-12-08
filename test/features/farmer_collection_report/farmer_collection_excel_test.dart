import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/farmer_collection_report/data/models/farmer_collection_models.dart';
import 'package:saras_pro/features/farmer_collection_report/presentation/utils/farmer_collection_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('FarmerCollectionExcel includes rate columns when enabled', () {
    final l10n = AppLocalizationsEn();
    final xml = FarmerCollectionExcel.buildXml(
      l10n: l10n,
      societyName: 'Society A',
      vlcCode: 'V001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      showRateAmount: true,
      rows: const [
        FarmerCollLedgerRow(
          date: '10-10-2026',
          shift: 'M',
          mpCode: 'MP1',
          uom: 'LTR',
          qty: '12.5',
          fatPct: '6.1',
          snfPct: '8.5',
          amount: '100',
          incentiveRate: '1',
          incentiveAmt: '5',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('Society A'));
    expect(xml, contains('MP1'));
    expect(xml, contains('12.50'));
    expect(xml, contains(l10n.incentiveAmt));
  });

  test('FarmerCollectionExcel omits rate columns when disabled', () {
    final l10n = AppLocalizationsEn();
    final xml = FarmerCollectionExcel.buildXml(
      l10n: l10n,
      societyName: 'Society A',
      vlcCode: 'V001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      showRateAmount: false,
      rows: const [
        FarmerCollLedgerRow(date: '10-10-2026', shift: 'E', mpCode: 'MP2', qty: '3'),
      ],
    );
    expect(xml, contains('MP2'));
    expect(xml, isNot(contains(l10n.incentiveAmt)));
  });
}
