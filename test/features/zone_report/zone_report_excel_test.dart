import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/zone_report/data/models/zone_report_models.dart';
import 'package:saras_pro/features/zone_report/presentation/providers/zone_report_providers.dart';
import 'package:saras_pro/features/zone_report/presentation/utils/zone_report_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('ZoneReportExcel builds SpreadsheetML with summary columns', () {
    final l10n = AppLocalizationsEn();
    final xml = ZoneReportExcel.buildXml(
      l10n: l10n,
      asOnDate: '15-10-2026',
      viewMode: ZoneReportViewMode.summary,
      rows: const [
        ZoneReportRow(
          routeCode: 'R1',
          zoneName: 'North',
          mccName: 'BMC',
          mccCodeVlcUploader: 'U1',
          dispatch: 'Y',
          opBal: '1',
          dcsQty: '2',
          dispatchQty: '3',
          localSaleQty: '0',
          balanceQty: '0',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('Zone Report'));
    expect(xml, contains('R1'));
    expect(xml, contains('BMC'));
    expect(xml, contains('15-10-2026'));
  });

  test('ZoneReportExcel route-wise omits name/uploader columns', () {
    final l10n = AppLocalizationsEn();
    final xml = ZoneReportExcel.buildXml(
      l10n: l10n,
      asOnDate: '15-10-2026',
      viewMode: ZoneReportViewMode.routeWise,
      rows: const [
        ZoneReportRow(routeCode: 'R2', zoneName: 'South', dispatch: 'N'),
      ],
    );
    expect(xml, contains('Zone Route Report'));
    expect(xml, contains('R2'));
    expect(xml, isNot(contains('>BMC Uploader<')));
  });
}
