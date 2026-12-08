import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/farmer_registration/data/models/farmer_registration_models.dart';
import 'package:saras_pro/features/farmer_registration/presentation/utils/farmer_list_excel.dart';
import 'package:saras_pro/l10n/app_localizations_en.dart';

void main() {
  test('FarmerListExcel builds SpreadsheetML with farmer list columns', () {
    final l10n = AppLocalizationsEn();
    final xml = FarmerListExcel.buildXml(
      l10n: l10n,
      societyName: 'Society A',
      vlcCode: 'V001',
      rows: const [
        FarmerListItem(
          mpCodeVlcUploader: 'F001',
          mpName: 'Ram',
          gender: 'M',
          fatherName: 'Shyam',
          telphone: '9999999999',
          janAadharNo: 'JA123',
          status: 'Active',
          accountNo: '123456',
          bankName: 'SBI',
          ifscCode: 'SBIN0001',
          jaNameEng: 'Ram JA',
          jaMobile: '8888888888',
          jaAcc: '654321',
          jaIfsc: 'SBIN0002',
          jaBankName: 'SBI JA',
          janVerified: 'Y',
        ),
      ],
    );
    expect(xml, contains('Excel.Sheet'));
    expect(xml, contains('Society A'));
    expect(xml, contains('Ram'));
    expect(xml, contains('F001'));
    expect(xml, contains(l10n.janAadhaar));
  });
}
