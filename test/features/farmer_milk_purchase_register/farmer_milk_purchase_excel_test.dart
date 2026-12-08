import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/farmer_milk_purchase_register/data/models/farmer_milk_purchase_models.dart';
import 'package:saras_pro/features/farmer_milk_purchase_register/presentation/utils/farmer_milk_purchase_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('FarmerMilkPurchaseExcel builds SpreadsheetML with purchase columns', () {
    final l10n = AppLocalizationsEn();
    final xml = FarmerMilkPurchaseExcel.buildXml(
      l10n: l10n,
      mpCode: 'MP001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      rows: const [
        FarmerMilkPurchaseRow(
          docDate: '01-10-2026',
          shift: 'M',
          farmerQty: '12.5',
          avgFat: '4.1',
          avgSnf: '8.2',
          amount: '450',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('MP001'));
    expect(xml, contains(l10n.morning));
    expect(xml, contains('12.5'));
    expect(xml, contains(l10n.avgFat));
  });
}
