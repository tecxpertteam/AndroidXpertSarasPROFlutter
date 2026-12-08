import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/dcs_demand/data/models/dcs_demand_models.dart';
import 'package:saras_pro/features/dcs_demand/presentation/utils/dcs_approved_demand_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('DcsApprovedDemandExcel builds SpreadsheetML with approved columns', () {
    final l10n = AppLocalizationsEn();
    final xml = DcsApprovedDemandExcel.buildXml(
      l10n: l10n,
      societyName: 'Society A',
      vlcCode: 'V001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      rows: const [
        DcsApprovedDemandRow(
          docDate: '01-10-2026',
          itemCode: 'I1',
          itemDescription: 'Cattle Feed',
          uom: 'KG',
          qty: 20,
          approveQty: 18,
          rate: 10,
          amount: 180,
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('Society A'));
    expect(xml, contains('Cattle Feed'));
    expect(xml, contains('18'));
    expect(xml, contains(l10n.approveQty));
  });
}
