import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/dcs_demand/data/models/dcs_demand_models.dart';
import 'package:saras_pro/features/dcs_demand/presentation/utils/dcs_demand_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('DcsDemandExcel builds SpreadsheetML with demand columns', () {
    final l10n = AppLocalizationsEn();
    final xml = DcsDemandExcel.buildXml(
      l10n: l10n,
      societyName: 'Society A',
      vlcCode: 'V001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      rows: const [
        DcsDemandRow(
          docDate: '01-10-2026',
          itemCode: 'I1',
          itemDescription: 'Cattle Feed',
          uom: 'KG',
          qty: 20,
          rate: 10,
          amount: 200,
          status: 'Pending',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('Society A'));
    expect(xml, contains('Cattle Feed'));
    expect(xml, contains('Pending'));
    expect(xml, contains(l10n.status));
  });
}
