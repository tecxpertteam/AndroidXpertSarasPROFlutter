import '../../../../core/l10n/csv_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dcs_bmc_register_models.dart';
import '../providers/dcs_bmc_register_providers.dart';

/// SpreadsheetML workbook Excel opens as `.xls`.
class DcsBmcRegisterExcel {
  DcsBmcRegisterExcel._();

  static String buildXml({
    required AppLocalizations l10n,
    required String mccName,
    required String mccCode,
    required DcsBmcRegisterState state,
  }) {
    final type = state.reportType;
    if (type == null) {
      throw StateError('Report type required');
    }
    final csv = CsvLabels(l10n);
    final sheetName = type.label.replaceAll(RegExp(r'[\\/*?:\[\]]'), '_');

    final buffer = StringBuffer()
      ..writeln('<?xml version="1.0"?>')
      ..writeln('<?mso-application progid="Excel.Sheet"?>')
      ..writeln(
        '<Workbook xmlns="urn:schemas-microsoft-com:office:spreadsheet" '
        'xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet">',
      )
      ..writeln('<Worksheet ss:Name="${_esc(sheetName)}">')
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

    row(['$mccName [$mccCode]']);
    row([
      '${l10n.period}: ${state.fromDate ?? ''} ${l10n.toConnector} ${state.toDate ?? ''}',
    ]);
    row(['${l10n.typeLabel}: ${type.label}']);
    row(const []);

    switch (type) {
      case DcsBmcReportType.dcs:
        row([
          l10n.sno,
          l10n.date,
          l10n.shift,
          l10n.dcsCode,
          l10n.qty,
          l10n.fatPercent,
          l10n.fatKg,
          l10n.snfPercent,
          l10n.snfKg,
        ]);
        for (final r in state.dcsRows) {
          row([
            r.sno,
            r.date,
            csv.shift(r.shift),
            r.vlcCodeUploader,
            r.qty,
            r.fat,
            r.fatKg,
            r.snf,
            r.snfKg,
          ]);
        }
      case DcsBmcReportType.dispatch:
        row([
          l10n.sno,
          l10n.date,
          l10n.route,
          l10n.tankerNo,
          l10n.trip,
          l10n.sample,
          l10n.gaze,
          l10n.qty,
          l10n.temp,
        ]);
        for (final r in state.tripRows) {
          row([
            r.sno,
            r.date,
            r.routeName,
            r.vehicleNo,
            r.tripNo,
            r.sampleNo,
            r.gazeReading,
            r.qty,
            r.temp,
          ]);
        }
      case DcsBmcReportType.qcReport:
        row([
          l10n.date,
          l10n.tankerNo,
          l10n.sample,
          l10n.fat,
          l10n.snf,
          l10n.retestingFat,
          l10n.retestingSnf,
          l10n.clr,
        ]);
        for (final r in state.qcRows) {
          row([
            r.documentDate,
            r.tankerNo,
            r.sampleNo,
            r.originalFat,
            r.originalSnf,
            r.retestingFat,
            r.retestingSnf,
            r.retestingClr,
          ]);
        }
      case DcsBmcReportType.ownBmcFatSnf:
        row([l10n.date, l10n.shift, l10n.qty, l10n.fat, l10n.snf, l10n.clr]);
        for (final r in state.ownRows) {
          row([
            r.docDate,
            csv.shift(r.shift),
            r.qty,
            r.fatPer,
            r.snfPer,
            r.clr,
          ]);
        }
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
