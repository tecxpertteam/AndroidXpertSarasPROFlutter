import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/society_collection/data/models/society_collection_models.dart';
import 'package:saras_pro/features/society_collection/presentation/utils/society_collection_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('SocietyCollectionExcel builds SpreadsheetML with rounded qty/amount', () {
    final l10n = AppLocalizationsEn();
    final xml = SocietyCollectionExcel.buildXml(
      l10n: l10n,
      societyName: 'Society A',
      vlcCode: 'V001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      rows: const [
        SocietyCollectionRow(
          date: '10-10-2026',
          shift: 'M',
          rejectType: 'Cow',
          qty: '12.5',
          fat: '6.1',
          snf: '8.5',
          amount: '250.5',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('Society A'));
    expect(xml, contains('Cow'));
    expect(xml, contains('12.50'));
    expect(xml, contains('250.50'));
  });
}
