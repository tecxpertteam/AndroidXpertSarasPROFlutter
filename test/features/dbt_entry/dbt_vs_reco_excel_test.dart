import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/dbt_entry/data/models/dbt_vs_reco_models.dart';
import 'package:saras_pro/features/dbt_entry/presentation/utils/dbt_vs_reco_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('DbtVsRecoExcel DCS view uses DCS columns', () {
    final l10n = AppLocalizationsEn();
    final xml = DbtVsRecoExcel.buildXml(
      l10n: l10n,
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      zoneView: false,
      rows: const [
        DbtVsRecoRow(
          dcsCode: 'D001',
          dcsName: 'Society A',
          recoQty: '10',
          mpCount: '5',
          incentiveQty: '9',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('DCS Code'));
    expect(xml, contains('D001'));
    expect(xml, contains('Society A'));
    expect(xml, isNot(contains('Zone Code')));
  });

  test('DbtVsRecoExcel zone view uses Zone columns', () {
    final l10n = AppLocalizationsEn();
    final xml = DbtVsRecoExcel.buildXml(
      l10n: l10n,
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      zoneView: true,
      rows: const [
        DbtVsRecoRow(
          zoneCode: 'Z1',
          zoneName: 'North',
          recoQty: '20',
          mpCount: '8',
          incentiveQty: '18',
        ),
      ],
    );
    expect(xml, contains('Zone Code'));
    expect(xml, contains('Z1'));
    expect(xml, contains('North'));
  });
}
