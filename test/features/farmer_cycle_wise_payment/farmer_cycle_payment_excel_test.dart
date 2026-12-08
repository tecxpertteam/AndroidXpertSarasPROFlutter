import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/farmer_cycle_wise_payment/data/models/farmer_cycle_payment_models.dart';
import 'package:saras_pro/features/farmer_cycle_wise_payment/presentation/utils/farmer_cycle_payment_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('FarmerCyclePaymentExcel builds SpreadsheetML with cycle columns', () {
    final l10n = AppLocalizationsEn();
    final xml = FarmerCyclePaymentExcel.buildXml(
      l10n: l10n,
      mpCode: 'MP001',
      fromDate: '01-10-2026',
      toDate: '15-10-2026',
      rows: const [
        FarmerCyclePaymentRow(
          farmerCode: 'F001',
          cycleWise: '01-15 Oct',
          qty: '120',
          avgFatPer: '4.2',
          avgSnfPer: '8.1',
          amount: '5400',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('MP001'));
    expect(xml, contains('F001'));
    expect(xml, contains('5400'));
    expect(xml, contains(l10n.paymentCycle));
  });
}
