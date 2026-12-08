import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/collection_entry/data/models/collection_entry_models.dart';
import 'package:saras_pro/features/collection_entry/presentation/utils/bmc_dcs_summary.dart';

void main() {
  group('BmcDcsSummaryTotals', () {
    test('computes dispatch / own / balance like native', () {
      final summary = BmcDcsSummaryTotals.compute(
        trips: [
          (qty: '100', fatKg: 4.0, snfKg: 8.5),
          (qty: '50', fatKg: 2.0, snfKg: 4.0),
        ],
        gaugeMode: false,
        includeClusterDcs: true,
        clusterDcs: const [
          DcsMobileRow(qty: '80', fat: '4', snf: '8.5'),
          DcsMobileRow(qty: '20', fat: '5', snf: '9'),
        ],
        ownBmcQty: '10',
        ownBmcQtyE: '0',
        looseQty: '0',
        looseQtyE: '0',
      );

      expect(summary.dispatchQty, 150);
      expect(summary.dispatchFat, 6.0);
      expect(summary.dcsQty, 100);
      // 80*4/100 + 20*5/100 = 3.2 + 1.0
      expect(summary.dcsFat, closeTo(4.2, 0.001));
      // own 10 * 1.028
      expect(summary.ownQty, closeTo(10.28, 0.001));
      // balance = 100 + 10.28 - 150
      expect(summary.balanceQty, closeTo(-39.72, 0.001));
    });

    test('applies gauge density on dispatch qty', () {
      final summary = BmcDcsSummaryTotals.compute(
        trips: [(qty: '100', fatKg: 0, snfKg: 0)],
        gaugeMode: true,
        includeClusterDcs: false,
        clusterDcs: const [],
        ownBmcQty: '0',
        ownBmcQtyE: '0',
        looseQty: '0',
        looseQtyE: '0',
      );
      expect(summary.dispatchQty, closeTo(102.8, 0.001));
    });

    test('route label formats Code [Name]', () {
      expect(
        bmcRouteLabel(const BmcRouteItem(code: 'R1', name: 'North')),
        'R1  [North]',
      );
      expect(bmcRouteLabel(const BmcRouteItem(code: 'R2')), 'R2');
      expect(nextAvailableSampleNo([1, 2, 4]), 3);
    });
  });
}
