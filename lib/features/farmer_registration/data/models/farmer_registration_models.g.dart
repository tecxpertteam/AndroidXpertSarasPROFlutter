// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'farmer_registration_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FarmerListResponse _$FarmerListResponseFromJson(Map<String, dynamic> json) =>
    _FarmerListResponse(
      mpData: (json['MPData'] as List<dynamic>?)
          ?.map((e) => FarmerListItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
    );

Map<String, dynamic> _$FarmerListResponseToJson(_FarmerListResponse instance) =>
    <String, dynamic>{
      'MPData': instance.mpData,
      'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
    };

_FarmerListItem _$FarmerListItemFromJson(Map<String, dynamic> json) =>
    _FarmerListItem(
      status: const AsmxStringConverter().fromJson(json['Status']),
      mpName: const AsmxStringConverter().fromJson(json['MP_Name']),
      mpCode: const AsmxStringConverter().fromJson(json['MP_Code']),
      fatherName: const AsmxStringConverter().fromJson(json['Father_Name']),
      janAadharNo: const AsmxStringConverter().fromJson(json['Jan_Aadhar_No']),
      mpCodeVlcUploader: const AsmxStringConverter().fromJson(
        json['MP_Code_VLC_Uploader'],
      ),
      gender: const AsmxStringConverter().fromJson(json['Gender']),
      telphone: const AsmxStringConverter().fromJson(json['Telphone']),
      bankName: const AsmxStringConverter().fromJson(json['BankName']),
      ifscCode: const AsmxStringConverter().fromJson(json['IFCICode']),
      accountNo: const AsmxStringConverter().fromJson(json['AccountNO']),
      jaNameEng: const AsmxStringConverter().fromJson(json['JA_nameEng']),
      jaAcc: const AsmxStringConverter().fromJson(json['JA_acc']),
      jaBankName: const AsmxStringConverter().fromJson(json['JA_bankName']),
      jaMobile: const AsmxStringConverter().fromJson(json['JA_mobile']),
      jaIfsc: const AsmxStringConverter().fromJson(json['JA_ifsc']),
      janVerified1: const AsmxStringConverter().fromJson(
        json['Jan_Aadhar_No_Verified1'],
      ),
      janVerified: const AsmxStringConverter().fromJson(
        json['Jan_Aadhar_No_Verified'],
      ),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$FarmerListItemToJson(_FarmerListItem instance) =>
    <String, dynamic>{
      'Status': const AsmxStringConverter().toJson(instance.status),
      'MP_Name': const AsmxStringConverter().toJson(instance.mpName),
      'MP_Code': const AsmxStringConverter().toJson(instance.mpCode),
      'Father_Name': const AsmxStringConverter().toJson(instance.fatherName),
      'Jan_Aadhar_No': const AsmxStringConverter().toJson(instance.janAadharNo),
      'MP_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.mpCodeVlcUploader,
      ),
      'Gender': const AsmxStringConverter().toJson(instance.gender),
      'Telphone': const AsmxStringConverter().toJson(instance.telphone),
      'BankName': const AsmxStringConverter().toJson(instance.bankName),
      'IFCICode': const AsmxStringConverter().toJson(instance.ifscCode),
      'AccountNO': const AsmxStringConverter().toJson(instance.accountNo),
      'JA_nameEng': const AsmxStringConverter().toJson(instance.jaNameEng),
      'JA_acc': const AsmxStringConverter().toJson(instance.jaAcc),
      'JA_bankName': const AsmxStringConverter().toJson(instance.jaBankName),
      'JA_mobile': const AsmxStringConverter().toJson(instance.jaMobile),
      'JA_ifsc': const AsmxStringConverter().toJson(instance.jaIfsc),
      'Jan_Aadhar_No_Verified1': const AsmxStringConverter().toJson(
        instance.janVerified1,
      ),
      'Jan_Aadhar_No_Verified': const AsmxStringConverter().toJson(
        instance.janVerified,
      ),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_FarmerDetailResponse _$FarmerDetailResponseFromJson(
  Map<String, dynamic> json,
) => _FarmerDetailResponse(
  mpData: (json['MPData'] as List<dynamic>?)
      ?.map((e) => FarmerDetailItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$FarmerDetailResponseToJson(
  _FarmerDetailResponse instance,
) => <String, dynamic>{
  'MPData': instance.mpData,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_FarmerDetailItem _$FarmerDetailItemFromJson(Map<String, dynamic> json) =>
    _FarmerDetailItem(
      bankName: const AsmxStringConverter().fromJson(json['BankName']),
      revenueVillageCode: const AsmxStringConverter().fromJson(
        json['REVENUE_VILLAGE_CODE'],
      ),
      districtName: const AsmxStringConverter().fromJson(json['District_Name']),
      blockName: const AsmxStringConverter().fromJson(json['BLOCK_NAME']),
      mpName: const AsmxStringConverter().fromJson(json['MP_NAME']),
      accountNo: const AsmxStringConverter().fromJson(json['AccountNO']),
      vidhanSabhaName: const AsmxStringConverter().fromJson(
        json['VIDHAN_SABHA_NAME'],
      ),
      panchayatSamitiCode: const AsmxStringConverter().fromJson(
        json['PANCHAYAT_SAMITI_CODE'],
      ),
      gender: const AsmxStringConverter().fromJson(json['Gender']),
      telphone: const AsmxStringConverter().fromJson(json['Telphone']),
      add1: const AsmxStringConverter().fromJson(json['Add1']),
      add2: const AsmxStringConverter().fromJson(json['Add2']),
      result: const AsmxStringConverter().fromJson(json['Result']),
      mpCodeVlcUploader: const AsmxStringConverter().fromJson(
        json['MP_CODE_VLC_UPLOADER'],
      ),
      districtCode: const AsmxStringConverter().fromJson(json['DISTRICT_Code']),
      fatherName: const AsmxStringConverter().fromJson(json['Father_Name']),
      panchayatSamitiName: const AsmxStringConverter().fromJson(
        json['PANCHAYAT_SAMITI_NAME'],
      ),
      gramPanchayatCode: const AsmxStringConverter().fromJson(
        json['GRAMPANCHAYAT_CODE'],
      ),
      inActive: const AsmxStringConverter().fromJson(json['InActive']),
      isDbtDone: const AsmxStringConverter().fromJson(json['IsDBTDone']),
      castCategoryCode: const AsmxStringConverter().fromJson(
        json['CAST_CATEGORY_CODE'],
      ),
      age: const AsmxStringConverter().fromJson(json['Age']),
      aadharNo: const AsmxStringConverter().fromJson(json['AadharNo']),
      vidhanSabhaCode: const AsmxStringConverter().fromJson(
        json['VIDHAN_SABHA_CODE'],
      ),
      gramPanchayatName: const AsmxStringConverter().fromJson(
        json['GRAMPANCHAYAT_NAME'],
      ),
      zoneName: const AsmxStringConverter().fromJson(json['Zone_Name']),
      revenueVillageName: const AsmxStringConverter().fromJson(
        json['REVENUE_VILLAGE_NAME'],
      ),
      mpNameHindi: const AsmxStringConverter().fromJson(json['MP_Name_Hindi']),
      blockCode: const AsmxStringConverter().fromJson(json['BLOCK_CODE']),
      ifscCode: const AsmxStringConverter().fromJson(json['IFCICode']),
      zoneCode: const AsmxStringConverter().fromJson(json['Zone_Code']),
      castCategoryName: const AsmxStringConverter().fromJson(
        json['CAST_CATEGORY_NAME'],
      ),
      janAadharNo: const AsmxStringConverter().fromJson(json['Jan_Aadhar_No']),
      janVerified1: const AsmxStringConverter().fromJson(
        json['Jan_Aadhar_No_Verified1'],
      ),
      janVerified: const AsmxStringConverter().fromJson(
        json['Jan_Aadhar_No_Verified'],
      ),
      jaAcc: const AsmxStringConverter().fromJson(json['JA_acc']),
      jaIfsc: const AsmxStringConverter().fromJson(json['JA_ifsc']),
      jaBankName: const AsmxStringConverter().fromJson(json['JA_bankName']),
    );

Map<String, dynamic> _$FarmerDetailItemToJson(
  _FarmerDetailItem instance,
) => <String, dynamic>{
  'BankName': const AsmxStringConverter().toJson(instance.bankName),
  'REVENUE_VILLAGE_CODE': const AsmxStringConverter().toJson(
    instance.revenueVillageCode,
  ),
  'District_Name': const AsmxStringConverter().toJson(instance.districtName),
  'BLOCK_NAME': const AsmxStringConverter().toJson(instance.blockName),
  'MP_NAME': const AsmxStringConverter().toJson(instance.mpName),
  'AccountNO': const AsmxStringConverter().toJson(instance.accountNo),
  'VIDHAN_SABHA_NAME': const AsmxStringConverter().toJson(
    instance.vidhanSabhaName,
  ),
  'PANCHAYAT_SAMITI_CODE': const AsmxStringConverter().toJson(
    instance.panchayatSamitiCode,
  ),
  'Gender': const AsmxStringConverter().toJson(instance.gender),
  'Telphone': const AsmxStringConverter().toJson(instance.telphone),
  'Add1': const AsmxStringConverter().toJson(instance.add1),
  'Add2': const AsmxStringConverter().toJson(instance.add2),
  'Result': const AsmxStringConverter().toJson(instance.result),
  'MP_CODE_VLC_UPLOADER': const AsmxStringConverter().toJson(
    instance.mpCodeVlcUploader,
  ),
  'DISTRICT_Code': const AsmxStringConverter().toJson(instance.districtCode),
  'Father_Name': const AsmxStringConverter().toJson(instance.fatherName),
  'PANCHAYAT_SAMITI_NAME': const AsmxStringConverter().toJson(
    instance.panchayatSamitiName,
  ),
  'GRAMPANCHAYAT_CODE': const AsmxStringConverter().toJson(
    instance.gramPanchayatCode,
  ),
  'InActive': const AsmxStringConverter().toJson(instance.inActive),
  'IsDBTDone': const AsmxStringConverter().toJson(instance.isDbtDone),
  'CAST_CATEGORY_CODE': const AsmxStringConverter().toJson(
    instance.castCategoryCode,
  ),
  'Age': const AsmxStringConverter().toJson(instance.age),
  'AadharNo': const AsmxStringConverter().toJson(instance.aadharNo),
  'VIDHAN_SABHA_CODE': const AsmxStringConverter().toJson(
    instance.vidhanSabhaCode,
  ),
  'GRAMPANCHAYAT_NAME': const AsmxStringConverter().toJson(
    instance.gramPanchayatName,
  ),
  'Zone_Name': const AsmxStringConverter().toJson(instance.zoneName),
  'REVENUE_VILLAGE_NAME': const AsmxStringConverter().toJson(
    instance.revenueVillageName,
  ),
  'MP_Name_Hindi': const AsmxStringConverter().toJson(instance.mpNameHindi),
  'BLOCK_CODE': const AsmxStringConverter().toJson(instance.blockCode),
  'IFCICode': const AsmxStringConverter().toJson(instance.ifscCode),
  'Zone_Code': const AsmxStringConverter().toJson(instance.zoneCode),
  'CAST_CATEGORY_NAME': const AsmxStringConverter().toJson(
    instance.castCategoryName,
  ),
  'Jan_Aadhar_No': const AsmxStringConverter().toJson(instance.janAadharNo),
  'Jan_Aadhar_No_Verified1': const AsmxStringConverter().toJson(
    instance.janVerified1,
  ),
  'Jan_Aadhar_No_Verified': const AsmxStringConverter().toJson(
    instance.janVerified,
  ),
  'JA_acc': const AsmxStringConverter().toJson(instance.jaAcc),
  'JA_ifsc': const AsmxStringConverter().toJson(instance.jaIfsc),
  'JA_bankName': const AsmxStringConverter().toJson(instance.jaBankName),
};

_MasterOption _$MasterOptionFromJson(Map<String, dynamic> json) =>
    _MasterOption(
      code: const AsmxStringConverter().fromJson(json['Code']),
      name: const AsmxStringConverter().fromJson(json['Name']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$MasterOptionToJson(_MasterOption instance) =>
    <String, dynamic>{
      'Code': const AsmxStringConverter().toJson(instance.code),
      'Name': const AsmxStringConverter().toJson(instance.name),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_FarmerSaveResponse _$FarmerSaveResponseFromJson(Map<String, dynamic> json) =>
    _FarmerSaveResponse(
      response: const AsmxStringConverter().fromJson(json['Response']),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$FarmerSaveResponseToJson(_FarmerSaveResponse instance) =>
    <String, dynamic>{
      'Response': const AsmxStringConverter().toJson(instance.response),
      'Error': const AsmxStringConverter().toJson(instance.error),
    };

_BankDetailResponse _$BankDetailResponseFromJson(Map<String, dynamic> json) =>
    _BankDetailResponse(
      loving: (json['Loving'] as List<dynamic>?)
          ?.map((e) => BankDetailItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BankDetailResponseToJson(_BankDetailResponse instance) =>
    <String, dynamic>{'Loving': instance.loving};

_BankDetailItem _$BankDetailItemFromJson(Map<String, dynamic> json) =>
    _BankDetailItem(
      bank: const AsmxStringConverter().fromJson(json['BANK']),
      branch: const AsmxStringConverter().fromJson(json['BRANCH']),
      ifsc: const AsmxStringConverter().fromJson(json['IFSC']),
      result: const AsmxStringConverter().fromJson(json['Result']),
      city: const AsmxStringConverter().fromJson(json['CITY']),
      state: const AsmxStringConverter().fromJson(json['STATE']),
      address: const AsmxStringConverter().fromJson(json['ADDRESS']),
    );

Map<String, dynamic> _$BankDetailItemToJson(_BankDetailItem instance) =>
    <String, dynamic>{
      'BANK': const AsmxStringConverter().toJson(instance.bank),
      'BRANCH': const AsmxStringConverter().toJson(instance.branch),
      'IFSC': const AsmxStringConverter().toJson(instance.ifsc),
      'Result': const AsmxStringConverter().toJson(instance.result),
      'CITY': const AsmxStringConverter().toJson(instance.city),
      'STATE': const AsmxStringConverter().toJson(instance.state),
      'ADDRESS': const AsmxStringConverter().toJson(instance.address),
    };
