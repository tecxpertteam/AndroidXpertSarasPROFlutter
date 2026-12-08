import '../../data/models/dcs_profile_models.dart';

/// Args for native `ActivityAddAMCU` launched from DCS Profile.
class AmcuFormArgs {
  const AmcuFormArgs({
    required this.customerName,
    required this.vlcCode,
    this.isAmcu = '',
    this.amcuBrand = '',
    this.amcuSerial = '',
    this.amcuFileInfo = '',
    this.amcuExtra1 = '',
    this.amcuExtra2 = '',
    this.amcuExtra3 = '',
    this.isWeighing = '',
    this.weighingBrand = '',
    this.weighingSerial = '',
    this.weighingFileInfo = '',
    this.weighingExtra1 = '',
    this.weighingExtra2 = '',
    this.weighingExtra3 = '',
  });

  factory AmcuFormArgs.fromProfile(DcsProfileDetail profile) {
    String clean(String? v) {
      final s = (v ?? '').trim();
      if (s.isEmpty || s.toLowerCase() == 'null') return '';
      return s;
    }

    return AmcuFormArgs(
      customerName: clean(profile.vlcName),
      vlcCode: clean(profile.vlcCodeUploader ?? profile.vlcCode),
      isAmcu: clean(profile.isAmcu),
      amcuBrand: clean(profile.amcuBrandName),
      amcuSerial: clean(profile.amcuSerialNo),
      amcuFileInfo: clean(profile.amcuFileInfo),
      amcuExtra1: clean(profile.amcuExtra1),
      amcuExtra2: clean(profile.amcuExtra2),
      amcuExtra3: clean(profile.amcuExtra3),
      isWeighing: clean(profile.isWeighing),
      weighingBrand: clean(profile.weighingBrandName),
      weighingSerial: clean(profile.weighingSerialNo),
      weighingFileInfo: clean(profile.weighingFileInfo),
      weighingExtra1: clean(profile.weighingExtra1),
      weighingExtra2: clean(profile.weighingExtra2),
      weighingExtra3: clean(profile.weighingExtra3),
    );
  }

  final String customerName;
  final String vlcCode;
  final String isAmcu;
  final String amcuBrand;
  final String amcuSerial;
  final String amcuFileInfo;
  final String amcuExtra1;
  final String amcuExtra2;
  final String amcuExtra3;
  final String isWeighing;
  final String weighingBrand;
  final String weighingSerial;
  final String weighingFileInfo;
  final String weighingExtra1;
  final String weighingExtra2;
  final String weighingExtra3;
}
