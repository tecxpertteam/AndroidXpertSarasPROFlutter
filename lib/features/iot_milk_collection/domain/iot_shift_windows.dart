/// Native `isShiftStillValid` / `determineCurrentShift` windows.
class IotShiftWindows {
  const IotShiftWindows({
    this.morningStart = '',
    this.eveningStart = '',
    this.morningEndHours = 0,
    this.eveningEndHours = 0,
  });

  final String morningStart;
  final String eveningStart;
  final int morningEndHours;
  final int eveningEndHours;

  bool get hasConfig =>
      (morningStart.isNotEmpty && morningEndHours > 0) ||
      (eveningStart.isNotEmpty && eveningEndHours > 0);

  /// Parses API times like `06:00:00AM` (native `hh:mm:ssa`).
  static DateTime? parseApiTime(String timeStr, {DateTime? onDay}) {
    final raw = timeStr.trim().toUpperCase();
    if (raw.isEmpty) return null;
    final match = RegExp(
      r'^(\d{1,2}):(\d{2}):(\d{2})\s*(AM|PM)$',
    ).firstMatch(raw);
    if (match == null) return null;
    var hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    final second = int.parse(match.group(3)!);
    final ampm = match.group(4)!;
    if (ampm == 'AM') {
      if (hour == 12) hour = 0;
    } else if (hour != 12) {
      hour += 12;
    }
    final day = onDay ?? DateTime.now();
    return DateTime(day.year, day.month, day.day, hour, minute, second);
  }

  factory IotShiftWindows.fromParameterList(List<Map<String, dynamic>> items) {
    var morningStart = '';
    var eveningStart = '';
    var morningEndHours = 0;
    var eveningEndHours = 0;
    for (final item in items) {
      final code = item['Code']?.toString() ?? '';
      final desc = item['Description']?.toString() ?? '';
      switch (code) {
        case 'Morning Shift Start Time':
          morningStart = desc;
        case 'Evening Shift Start Time':
          eveningStart = desc;
        case 'Morning Shift End Hours':
          morningEndHours = int.tryParse(desc) ?? 0;
        case 'Evening Shift End Hours':
          eveningEndHours = int.tryParse(desc) ?? 0;
      }
    }
    return IotShiftWindows(
      morningStart: morningStart,
      eveningStart: eveningStart,
      morningEndHours: morningEndHours,
      eveningEndHours: eveningEndHours,
    );
  }

  /// Returns `M` / `E` / empty when outside configured windows.
  String determineCurrentShift([DateTime? now]) {
    final n = now ?? DateTime.now();
    final morning = parseApiTime(morningStart, onDay: n);
    if (morning != null && morningEndHours > 0) {
      final end = morning.add(Duration(hours: morningEndHours));
      if (!n.isBefore(morning) && n.isBefore(end)) return 'M';
    }
    final evening = parseApiTime(eveningStart, onDay: n);
    if (evening != null && eveningEndHours > 0) {
      final end = evening.add(Duration(hours: eveningEndHours));
      if (!n.isBefore(evening) && n.isBefore(end)) return 'E';
    }
    return '';
  }

  bool isShiftStillValid(String shift, [DateTime? now]) {
    if (shift.isEmpty) return false;
    if (!hasConfig) return true; // no server config → do not block
    final n = now ?? DateTime.now();
    if (shift == 'M') {
      final start = parseApiTime(morningStart, onDay: n);
      if (start == null || morningEndHours <= 0) return true;
      final end = start.add(Duration(hours: morningEndHours));
      return !n.isBefore(start) && n.isBefore(end);
    }
    if (shift == 'E') {
      final start = parseApiTime(eveningStart, onDay: n);
      if (start == null || eveningEndHours <= 0) return true;
      final end = start.add(Duration(hours: eveningEndHours));
      return !n.isBefore(start) && n.isBefore(end);
    }
    return false;
  }
}
