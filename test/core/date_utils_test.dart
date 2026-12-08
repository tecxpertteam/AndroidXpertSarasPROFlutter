import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:saras_pro/core/utils/date_utils.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('en');
  });

  group('AppDateUtils', () {
    test('toApiDate formats dd-MMM-yyyy in English', () {
      expect(AppDateUtils.toApiDate(DateTime(2026, 10, 15)), '15-Oct-2026');
      expect(AppDateUtils.toApiDate(DateTime(2026, 1, 5)), '05-Jan-2026');
    });

    test('tryParseApi round-trips', () {
      final parsed = AppDateUtils.tryParseApi('15-Oct-2026');
      expect(parsed, isNotNull);
      expect(AppDateUtils.toApiDate(parsed!), '15-Oct-2026');
    });

    test('tryParseApi returns null for empty/invalid', () {
      expect(AppDateUtils.tryParseApi(null), isNull);
      expect(AppDateUtils.tryParseApi(''), isNull);
      expect(AppDateUtils.tryParseApi('not-a-date'), isNull);
    });

    test('fromPickerParts matches native parseDate path', () {
      expect(AppDateUtils.fromPickerParts(15, 10, 2026), '15-Oct-2026');
    });
  });
}
