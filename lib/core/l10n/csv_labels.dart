import '../../l10n/app_localizations.dart';

/// Localized CSV meta rows and column headers for report exports.
class CsvLabels {
  CsvLabels(this.l10n);

  final AppLocalizations l10n;

  String meta(String label, String value) =>
      '$label,"${value.replaceAll('"', '""')}"';

  String societyLine(String name, String code) =>
      meta(l10n.society, '$name [$code]');

  String societyLineParen(String name, String code) =>
      meta(l10n.society, '$name ($code)');

  String periodLine(String from, String to) =>
      meta(l10n.period, '$from ${l10n.toConnector} $to');

  String header(List<String> cols) => cols.join(',');

  String shift(String? value) {
    final s = (value ?? '').toUpperCase();
    if (s == 'M') return l10n.morning;
    if (s == 'E') return l10n.evening;
    return value ?? '';
  }

  static String cell(String? value) {
    final escaped = (value ?? '').replaceAll('"', '""');
    return '"$escaped"';
  }
}
