import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/collection_entry/presentation/providers/bmc_dcs_collection_providers.dart';

void main() {
  group('EditableTrip.isComplete', () {
    test('manual mode ignores silo/gaze', () {
      final t = EditableTrip(
        vehicleNo: 'RJ01',
        tripNo: '1',
        qty: '100',
        fat: '4',
        snf: '8',
        temp: '5',
      );
      expect(t.isComplete(gaugeMode: false), isTrue);
      expect(t.isComplete(gaugeMode: true), isFalse);
    });

    test('gauge mode requires silo + gaze fields', () {
      final t = EditableTrip(
        vehicleNo: 'RJ01',
        tripNo: '1',
        qty: '100',
        fat: '4',
        snf: '8',
        temp: '5',
        siloCapacity: '50',
        gazeReading: '12.5',
        gazeReadingCode: 'G1',
      );
      expect(t.isComplete(gaugeMode: true), isTrue);
    });
  });
}
