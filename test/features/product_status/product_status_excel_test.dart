import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/product_status/data/models/product_status_models.dart';
import 'package:saras_pro/features/product_status/presentation/utils/product_status_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('ProductStatusExcel builds SpreadsheetML with status columns', () {
    final l10n = AppLocalizationsEn();
    final xml = ProductStatusExcel.buildXml(
      l10n: l10n,
      societyName: 'Society A',
      vlcCode: 'V001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      rows: const [
        ProductStatusRow(
          itemCode: 'I1',
          itemDesc: 'Ghee',
          uomCode: 'KG',
          saleQty: '10',
          requestQty: '5',
          balanceQty: '15',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('Society A'));
    expect(xml, contains('Ghee'));
    expect(xml, contains('15'));
    expect(xml, contains(l10n.requestQty));
  });
}
