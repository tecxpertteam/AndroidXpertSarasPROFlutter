// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'farmer_profile_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FarmerProfileResponse _$FarmerProfileResponseFromJson(
  Map<String, dynamic> json,
) => _FarmerProfileResponse(
  rows: (json['VSPVLCMasterGetFarmerData'] as List<dynamic>?)
      ?.map((e) => FarmerProfileItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$FarmerProfileResponseToJson(
  _FarmerProfileResponse instance,
) => <String, dynamic>{
  'VSPVLCMasterGetFarmerData': instance.rows,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_FarmerProfileItem _$FarmerProfileItemFromJson(Map<String, dynamic> json) =>
    _FarmerProfileItem(
      vlcUploaderCode: const AsmxStringConverter().fromJson(
        json['VLC_Code_VLC_Uploader'],
      ),
      vlcName: const AsmxStringConverter().fromJson(json['VLC_Name']),
      mpUploaderCode: const AsmxStringConverter().fromJson(
        json['MP_Code_VLC_Uploader'],
      ),
      janAadharNo: const AsmxStringConverter().fromJson(json['Jan_Aadhar_No']),
      janAadharVerified: const AsmxStringConverter().fromJson(
        json['Jan_Aadhar_No_Verified'],
      ),
      bankBranch: const AsmxStringConverter().fromJson(json['BankBranch']),
      payeeName: const AsmxStringConverter().fromJson(json['PayeeName']),
      bankName: const AsmxStringConverter().fromJson(json['BankName']),
      accountNo: const AsmxStringConverter().fromJson(json['AccountNO']),
      ifscCode: const AsmxStringConverter().fromJson(json['IFCICode']),
      gender: const AsmxStringConverter().fromJson(json['Gender']),
      address1: const AsmxStringConverter().fromJson(json['Add1']),
      address2: const AsmxStringConverter().fromJson(json['Add2']),
      districtCode: const AsmxStringConverter().fromJson(json['DISTRICT_Code']),
      zoneCode: const AsmxStringConverter().fromJson(json['Zone_Code']),
      blockCode: const AsmxStringConverter().fromJson(json['BLOCK_CODE']),
      revenueVillageCode: const AsmxStringConverter().fromJson(
        json['REVENUE_VILLAGE_CODE'],
      ),
      gramPanchayatCode: const AsmxStringConverter().fromJson(
        json['GRAMPANCHAYAT_CODE'],
      ),
      panchayatSamitiCode: const AsmxStringConverter().fromJson(
        json['PANCHAYAT_SAMITI_CODE'],
      ),
      vidhanSabhaCode: const AsmxStringConverter().fromJson(
        json['VIDHAN_SABHA_CODE'],
      ),
      villageCode: const AsmxStringConverter().fromJson(json['Village_Code']),
      castCode: const AsmxStringConverter().fromJson(
        json['CAST_CATEGORY_CODE'],
      ),
      caste: const AsmxStringConverter().fromJson(json['JA_caste']),
      jaAadhar: const AsmxStringConverter().fromJson(json['JA_aadhar']),
      mobile: const AsmxStringConverter().fromJson(json['JA_mobile']),
      districtName: const AsmxStringConverter().fromJson(json['DISTRICT_NAME']),
      blockName: const AsmxStringConverter().fromJson(json['BLOCK_NAME']),
      gramPanchayatName: const AsmxStringConverter().fromJson(
        json['GRAMPANCHAYAT_NAME'],
      ),
      zoneName: const AsmxStringConverter().fromJson(json['Zone_Name']),
    );

Map<String, dynamic> _$FarmerProfileItemToJson(
  _FarmerProfileItem instance,
) => <String, dynamic>{
  'VLC_Code_VLC_Uploader': const AsmxStringConverter().toJson(
    instance.vlcUploaderCode,
  ),
  'VLC_Name': const AsmxStringConverter().toJson(instance.vlcName),
  'MP_Code_VLC_Uploader': const AsmxStringConverter().toJson(
    instance.mpUploaderCode,
  ),
  'Jan_Aadhar_No': const AsmxStringConverter().toJson(instance.janAadharNo),
  'Jan_Aadhar_No_Verified': const AsmxStringConverter().toJson(
    instance.janAadharVerified,
  ),
  'BankBranch': const AsmxStringConverter().toJson(instance.bankBranch),
  'PayeeName': const AsmxStringConverter().toJson(instance.payeeName),
  'BankName': const AsmxStringConverter().toJson(instance.bankName),
  'AccountNO': const AsmxStringConverter().toJson(instance.accountNo),
  'IFCICode': const AsmxStringConverter().toJson(instance.ifscCode),
  'Gender': const AsmxStringConverter().toJson(instance.gender),
  'Add1': const AsmxStringConverter().toJson(instance.address1),
  'Add2': const AsmxStringConverter().toJson(instance.address2),
  'DISTRICT_Code': const AsmxStringConverter().toJson(instance.districtCode),
  'Zone_Code': const AsmxStringConverter().toJson(instance.zoneCode),
  'BLOCK_CODE': const AsmxStringConverter().toJson(instance.blockCode),
  'REVENUE_VILLAGE_CODE': const AsmxStringConverter().toJson(
    instance.revenueVillageCode,
  ),
  'GRAMPANCHAYAT_CODE': const AsmxStringConverter().toJson(
    instance.gramPanchayatCode,
  ),
  'PANCHAYAT_SAMITI_CODE': const AsmxStringConverter().toJson(
    instance.panchayatSamitiCode,
  ),
  'VIDHAN_SABHA_CODE': const AsmxStringConverter().toJson(
    instance.vidhanSabhaCode,
  ),
  'Village_Code': const AsmxStringConverter().toJson(instance.villageCode),
  'CAST_CATEGORY_CODE': const AsmxStringConverter().toJson(instance.castCode),
  'JA_caste': const AsmxStringConverter().toJson(instance.caste),
  'JA_aadhar': const AsmxStringConverter().toJson(instance.jaAadhar),
  'JA_mobile': const AsmxStringConverter().toJson(instance.mobile),
  'DISTRICT_NAME': const AsmxStringConverter().toJson(instance.districtName),
  'BLOCK_NAME': const AsmxStringConverter().toJson(instance.blockName),
  'GRAMPANCHAYAT_NAME': const AsmxStringConverter().toJson(
    instance.gramPanchayatName,
  ),
  'Zone_Name': const AsmxStringConverter().toJson(instance.zoneName),
};
