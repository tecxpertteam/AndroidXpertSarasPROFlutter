import 'package:intl/intl.dart';

class AppDateUtils {
  AppDateUtils._();

  static final _apiFormat = DateFormat('dd-MMM-yyyy', 'en');
  static final _pickerInput = DateFormat('d-M-yyyy', 'en');

  /// Native BaseActivity.parseDate: dd-MM-yyyy → dd-MMM-yyyy
  static String toApiDate(DateTime date) => _apiFormat.format(date);

  /// Native BaseActivity.getFirstDateOfCurrentMonth.
  static String firstDateOfCurrentMonth() {
    final now = DateTime.now();
    return _apiFormat.format(DateTime(now.year, now.month, 1));
  }

  static String fromPickerParts(int day, int month, int year) {
    final raw = '$day-$month-$year';
    final parsed = _pickerInput.parse(raw);
    return _apiFormat.format(parsed);
  }

  static DateTime? tryParseApi(String? value) {
    if (value == null || value.isEmpty) return null;
    try {
      return _apiFormat.parse(value);
    } catch (_) {
      return null;
    }
  }
}
