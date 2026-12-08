import '../../../../l10n/app_localizations.dart';
import '../../data/models/cattle_models.dart';

/// SpreadsheetML workbook Excel opens as `.xls`.
class CattleRegisterExcel {
  CattleRegisterExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String mpCode,
    required List<CattleListItem> rows,
  }) {
    final buffer = StringBuffer()
      ..writeln('<?xml version="1.0"?>')
      ..writeln('<?mso-application progid="Excel.Sheet"?>')
      ..writeln(
        '<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet" '
        'xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet">',
      )
      ..writeln('<Worksheet ss:Name="CattleRegister">')
      ..writeln('<Table>');

    void row(List<String?> cells) {
      buffer.write('<Row>');
      for (final c in cells) {
        buffer.write(
          '<Cell><Data ss:Type="String">${_esc(c ?? '')}</Data></Cell>',
        );
      }
      buffer.writeln('</Row>');
    }

    row(['${l10n.mpCode}: $mpCode']);
    row(const []);
    row([l10n.lineNo, l10n.typeLabel, l10n.count, l10n.breed, l10n.status]);
    for (final r in rows) {
      row([
        r.lineNo,
        r.typeOfAnimal,
        r.countOfAnimal,
        r.breedOfAnimal,
        r.animalStatus,
      ]);
    }

    buffer
      ..writeln('</Table>')
      ..writeln('</Worksheet>')
      ..writeln('</Workbook>');
    return buffer.toString();
  }

  static String _esc(String value) {
    return value
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;');
  }
}
