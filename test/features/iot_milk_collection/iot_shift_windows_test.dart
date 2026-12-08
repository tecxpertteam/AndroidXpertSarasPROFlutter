import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/iot_milk_collection/domain/iot_shift_windows.dart';

void main() {
  group('IotShiftWindows', () {
    const windows = IotShiftWindows(
      morningStart: '06:00:00AM',
      eveningStart: '04:00:00PM',
      morningEndHours: 6,
      eveningEndHours: 6,
    );

    test('parses API hh:mm:ssa times', () {
      final t = IotShiftWindows.parseApiTime(
        '06:00:00AM',
        onDay: DateTime(2026, 10, 15),
      );
      expect(t?.hour, 6);
      expect(t?.minute, 0);
    });

    test('morning window valid mid-morning', () {
      final now = DateTime(2026, 10, 15, 9, 0);
      expect(windows.isShiftStillValid('M', now), isTrue);
      expect(windows.determineCurrentShift(now), 'M');
    });

    test('morning window invalid after end', () {
      final now = DateTime(2026, 10, 15, 13, 0);
      expect(windows.isShiftStillValid('M', now), isFalse);
    });

    test('evening window valid', () {
      final now = DateTime(2026, 10, 15, 17, 0);
      expect(windows.isShiftStillValid('E', now), isTrue);
      expect(windows.determineCurrentShift(now), 'E');
    });

    test('fromParameterList maps native codes', () {
      final w = IotShiftWindows.fromParameterList([
        {
          'Code': 'Morning Shift Start Time',
          'Description': '05:30:00AM',
        },
        {
          'Code': 'Morning Shift End Hours',
          'Description': '5',
        },
      ]);
      expect(w.morningStart, '05:30:00AM');
      expect(w.morningEndHours, 5);
    });
  });
}
