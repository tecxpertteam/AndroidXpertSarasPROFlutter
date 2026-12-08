import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/cattle/data/models/cattle_models.dart';
import 'package:saras_pro/features/cattle/presentation/utils/cattle_register_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('CattleRegisterExcel builds SpreadsheetML with cattle columns', () {
    final l10n = AppLocalizationsEn();
    final xml = CattleRegisterExcel.buildXml(
      l10n: l10n,
      mpCode: 'MP001',
      rows: const [
        CattleListItem(
          lineNo: '1',
          typeOfAnimal: 'Cow',
          countOfAnimal: '3',
          breedOfAnimal: 'Gir',
          animalStatus: 'Active',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('MP001'));
    expect(xml, contains('Cow'));
    expect(xml, contains('Gir'));
    expect(xml, contains(l10n.breed));
  });
}
