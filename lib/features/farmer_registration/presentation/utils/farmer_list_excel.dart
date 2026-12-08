import '../../../../l10n/app_localizations.dart';
import '../../data/models/farmer_registration_models.dart';

/// SpreadsheetML workbook Excel opens as `.xls`.
class FarmerListExcel {
  FarmerListExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String societyName,
    required String vlcCode,
    required List<FarmerListItem> rows,
  }) {
    final buffer = StringBuffer()
      ..writeln('<?xml version="1.0"?>')
      ..writeln('<?mso-application progid="Excel.Sheet"?>')
      ..writeln(
        '<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet" '
        'xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet">',
      )
      ..writeln('<Worksheet ss:Name="FarmerList">')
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

    row(['${l10n.society}: $societyName ($vlcCode)']);
    row(const []);
    row([
      l10n.code,
      l10n.name,
      l10n.gender,
      l10n.fatherName,
      l10n.number,
      l10n.janAadhaar,
      l10n.status,
      l10n.accountNo,
      l10n.bankName,
      l10n.ifsc,
      l10n.jaName,
      l10n.jaMobile,
      l10n.jaAccountNo,
      l10n.jaIfsc,
      l10n.jaBankName,
      l10n.jaVerify,
    ]);
    for (final r in rows) {
      row([
        r.mpCodeVlcUploader,
        r.mpName,
        r.gender,
        r.fatherName,
        r.telphone,
        r.janAadharNo,
        r.status,
        r.accountNo,
        r.bankName,
        r.ifscCode,
        r.jaNameEng,
        r.jaMobile,
        r.jaAcc,
        r.jaIfsc,
        r.jaBankName,
        r.janVerified,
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
