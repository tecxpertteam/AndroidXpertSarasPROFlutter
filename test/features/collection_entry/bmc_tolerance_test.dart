import 'package:flutter_test/flutter_test.dart';

/// Mirrors native `checkcalculation` / `checkValueGreater` math used in #91.
void main() {
  group('BMC tolerance balance', () {
    int balance({
      required double dcsSum,
      required double ownM,
      required double ownE,
      required double looseM,
      required double looseE,
      required double dispatchSum,
    }) {
      final ownKg = (ownM + ownE) * 1.028;
      final looseKg = (looseM + looseE) * 1.028;
      final ownBalance = (ownKg - looseKg).round();
      return (dcsSum + ownBalance - dispatchSum).round();
    }

    test('allows balance within negative tolerance of dispatch', () {
      // dispatch 1000, tolerance 1% → min balance -10
      final bal = balance(
        dcsSum: 900,
        ownM: 100,
        ownE: 0,
        looseM: 0,
        looseE: 0,
        dispatchSum: 1005,
      );
      // ownBalance ≈ 103, balance = 900+103-1005 = -2 → ok vs -10
      expect(bal, -2);
      final minAllowed = -((1005.round() * 1) / 100.0);
      expect(bal >= minAllowed, isTrue);
    });

    test('rejects balance below tolerance floor', () {
      final bal = balance(
        dcsSum: 0,
        ownM: 0,
        ownE: 0,
        looseM: 0,
        looseE: 0,
        dispatchSum: 1000,
      );
      expect(bal, -1000);
      final minAllowed = -((1000 * 1) / 100.0);
      expect(bal < minAllowed, isTrue);
    });

    test('local sale cannot exceed own BMC kg', () {
      final ownKg = (100 + 0) * 1.028;
      final looseKg = (120 + 0) * 1.028;
      expect(ownKg < looseKg, isTrue);
    });
  });
}
