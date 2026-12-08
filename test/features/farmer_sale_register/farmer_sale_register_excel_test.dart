import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/farmer_sale_register/data/models/farmer_sale_register_models.dart';
import 'package:saras_pro/features/farmer_sale_register/presentation/utils/farmer_sale_register_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('FarmerSaleRegisterExcel builds SpreadsheetML with status columns', () {
    final l10n = AppLocalizationsEn();
    final xml = FarmerSaleRegisterExcel.buildXml(
      l10n: l10n,
      societyName: 'Society A',
      vlcCode: 'V001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      rows: const [
        FarmerSaleRegisterRow(
          itemCode: 'I1',
          itemDesc: 'Feed',
          uomCode: 'KG',
          opQty: '10',
          receiveQty: '5',
          farmerSale: '3',
          balanceQty: '12',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('Society A'));
    expect(xml, contains('Feed'));
    expect(xml, contains('12'));
    expect(xml, contains(l10n.farmerSaleQty));
  });
}
