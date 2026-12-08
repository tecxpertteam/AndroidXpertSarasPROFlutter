// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dcs_profile_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DcsProfileResponse _$DcsProfileResponseFromJson(Map<String, dynamic> json) =>
    _DcsProfileResponse(
      data: (json['VSPVLCMasterGetData'] as List<dynamic>?)
          ?.map((e) => DcsProfileDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$DcsProfileResponseToJson(_DcsProfileResponse instance) =>
    <String, dynamic>{
      'VSPVLCMasterGetData': instance.data,
      'Error': const AsmxStringConverter().toJson(instance.error),
    };

_DcsProfileDetail _$DcsProfileDetailFromJson(Map<String, dynamic> json) =>
    _DcsProfileDetail(
      vlcCode: const AsmxStringConverter().fromJson(json['VLC_Code']),
      vlcCodeUploader: const AsmxStringConverter().fromJson(
        json['VLC_Code_VLC_Uploader'],
      ),
      vlcName: const AsmxStringConverter().fromJson(json['VLC_Name']),
      vendorName: const AsmxStringConverter().fromJson(json['Vendor_Name']),
      mcc: const AsmxStringConverter().fromJson(json['MCC']),
      mccName: const AsmxStringConverter().fromJson(json['MCC_NAME']),
      phone1: const AsmxStringConverter().fromJson(json['Phone1']),
      gender: const AsmxStringConverter().fromJson(json['Gender']),
      zoneCode: const AsmxStringConverter().fromJson(json['Zone_Code']),
      zoneName: const AsmxStringConverter().fromJson(json['Zone_Name']),
      isOwnBmc: const AsmxStringConverter().fromJson(json['isOwnBMC']),
      bankName: const AsmxStringConverter().fromJson(json['Bank_Name']),
      branchName: const AsmxStringConverter().fromJson(json['Branch_Name']),
      accountNo: const AsmxStringConverter().fromJson(json['Account_No']),
      bankBranch2: const AsmxStringConverter().fromJson(json['BankBranch2']),
      accNo2: const AsmxStringConverter().fromJson(json['AccNo2']),
      pan: const AsmxStringConverter().fromJson(json['PAN']),
      supervisorOrRpName: const AsmxStringConverter().fromJson(
        json['SupervisorOrRPName'],
      ),
      revenueVillageName: const AsmxStringConverter().fromJson(
        json['REVENUE_VILLAGE_NAME'],
      ),
      gramPanchayatName: const AsmxStringConverter().fromJson(
        json['GRAMPANCHAYAT_Name'],
      ),
      vidhanSabhaName: const AsmxStringConverter().fromJson(
        json['VIDHAN_SABHA_NAME'],
      ),
      latitude: const AsmxStringConverter().fromJson(json['Latitude']),
      longitude: const AsmxStringConverter().fromJson(json['Longitude']),
      fileInfo: const AsmxStringConverter().fromJson(json['File_Info']),
      isAmcu: const AsmxStringConverter().fromJson(json['IsAMCU']),
      amcuBrandName: const AsmxStringConverter().fromJson(json['BrandName']),
      amcuSerialNo: const AsmxStringConverter().fromJson(json['SerailNo']),
      amcuFileInfo: const AsmxStringConverter().fromJson(
        json['AMCU_FILE_INFO'],
      ),
      amcuFileLatitude: const AsmxStringConverter().fromJson(
        json['AMCU_FILE_LATITUDE'],
      ),
      amcuFileLongitude: const AsmxStringConverter().fromJson(
        json['AMCU_FILE_LONGITUDE'],
      ),
      amcuExtra1: const AsmxStringConverter().fromJson(json['AMCU_EXTRA_1']),
      amcuExtra2: const AsmxStringConverter().fromJson(json['AMCU_EXTRA_2']),
      amcuExtra3: const AsmxStringConverter().fromJson(json['AMCU_EXTRA_3']),
      isWeighing: const AsmxStringConverter().fromJson(json['IsWeighing']),
      weighingBrandName: const AsmxStringConverter().fromJson(
        json['Weighing_BrandName'],
      ),
      weighingSerialNo: const AsmxStringConverter().fromJson(
        json['Weighing_SerailNo'],
      ),
      weighingFileInfo: const AsmxStringConverter().fromJson(
        json['Weighing_FILE_INFO'],
      ),
      weighingFileLatitude: const AsmxStringConverter().fromJson(
        json['Weighing_FILE_LATITUDE'],
      ),
      weighingFileLongitude: const AsmxStringConverter().fromJson(
        json['Weighing_FILE_LONGITUDE'],
      ),
      weighingExtra1: const AsmxStringConverter().fromJson(
        json['Weighing_EXTRA_1'],
      ),
      weighingExtra2: const AsmxStringConverter().fromJson(
        json['Weighing_EXTRA_2'],
      ),
      weighingExtra3: const AsmxStringConverter().fromJson(
        json['Weighing_EXTRA_3'],
      ),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$DcsProfileDetailToJson(
  _DcsProfileDetail instance,
) => <String, dynamic>{
  'VLC_Code': const AsmxStringConverter().toJson(instance.vlcCode),
  'VLC_Code_VLC_Uploader': const AsmxStringConverter().toJson(
    instance.vlcCodeUploader,
  ),
  'VLC_Name': const AsmxStringConverter().toJson(instance.vlcName),
  'Vendor_Name': const AsmxStringConverter().toJson(instance.vendorName),
  'MCC': const AsmxStringConverter().toJson(instance.mcc),
  'MCC_NAME': const AsmxStringConverter().toJson(instance.mccName),
  'Phone1': const AsmxStringConverter().toJson(instance.phone1),
  'Gender': const AsmxStringConverter().toJson(instance.gender),
  'Zone_Code': const AsmxStringConverter().toJson(instance.zoneCode),
  'Zone_Name': const AsmxStringConverter().toJson(instance.zoneName),
  'isOwnBMC': const AsmxStringConverter().toJson(instance.isOwnBmc),
  'Bank_Name': const AsmxStringConverter().toJson(instance.bankName),
  'Branch_Name': const AsmxStringConverter().toJson(instance.branchName),
  'Account_No': const AsmxStringConverter().toJson(instance.accountNo),
  'BankBranch2': const AsmxStringConverter().toJson(instance.bankBranch2),
  'AccNo2': const AsmxStringConverter().toJson(instance.accNo2),
  'PAN': const AsmxStringConverter().toJson(instance.pan),
  'SupervisorOrRPName': const AsmxStringConverter().toJson(
    instance.supervisorOrRpName,
  ),
  'REVENUE_VILLAGE_NAME': const AsmxStringConverter().toJson(
    instance.revenueVillageName,
  ),
  'GRAMPANCHAYAT_Name': const AsmxStringConverter().toJson(
    instance.gramPanchayatName,
  ),
  'VIDHAN_SABHA_NAME': const AsmxStringConverter().toJson(
    instance.vidhanSabhaName,
  ),
  'Latitude': const AsmxStringConverter().toJson(instance.latitude),
  'Longitude': const AsmxStringConverter().toJson(instance.longitude),
  'File_Info': const AsmxStringConverter().toJson(instance.fileInfo),
  'IsAMCU': const AsmxStringConverter().toJson(instance.isAmcu),
  'BrandName': const AsmxStringConverter().toJson(instance.amcuBrandName),
  'SerailNo': const AsmxStringConverter().toJson(instance.amcuSerialNo),
  'AMCU_FILE_INFO': const AsmxStringConverter().toJson(instance.amcuFileInfo),
  'AMCU_FILE_LATITUDE': const AsmxStringConverter().toJson(
    instance.amcuFileLatitude,
  ),
  'AMCU_FILE_LONGITUDE': const AsmxStringConverter().toJson(
    instance.amcuFileLongitude,
  ),
  'AMCU_EXTRA_1': const AsmxStringConverter().toJson(instance.amcuExtra1),
  'AMCU_EXTRA_2': const AsmxStringConverter().toJson(instance.amcuExtra2),
  'AMCU_EXTRA_3': const AsmxStringConverter().toJson(instance.amcuExtra3),
  'IsWeighing': const AsmxStringConverter().toJson(instance.isWeighing),
  'Weighing_BrandName': const AsmxStringConverter().toJson(
    instance.weighingBrandName,
  ),
  'Weighing_SerailNo': const AsmxStringConverter().toJson(
    instance.weighingSerialNo,
  ),
  'Weighing_FILE_INFO': const AsmxStringConverter().toJson(
    instance.weighingFileInfo,
  ),
  'Weighing_FILE_LATITUDE': const AsmxStringConverter().toJson(
    instance.weighingFileLatitude,
  ),
  'Weighing_FILE_LONGITUDE': const AsmxStringConverter().toJson(
    instance.weighingFileLongitude,
  ),
  'Weighing_EXTRA_1': const AsmxStringConverter().toJson(
    instance.weighingExtra1,
  ),
  'Weighing_EXTRA_2': const AsmxStringConverter().toJson(
    instance.weighingExtra2,
  ),
  'Weighing_EXTRA_3': const AsmxStringConverter().toJson(
    instance.weighingExtra3,
  ),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_AmcuBrandListResponse _$AmcuBrandListResponseFromJson(
  Map<String, dynamic> json,
) => _AmcuBrandListResponse(
  items: (json['GetAMCUList'] as List<dynamic>?)
      ?.map((e) => AmcuBrandItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AmcuBrandListResponseToJson(
  _AmcuBrandListResponse instance,
) => <String, dynamic>{'GetAMCUList': instance.items};

_WeighingBrandListResponse _$WeighingBrandListResponseFromJson(
  Map<String, dynamic> json,
) => _WeighingBrandListResponse(
  items: (json['GetWeighingBrandsList'] as List<dynamic>?)
      ?.map((e) => AmcuBrandItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$WeighingBrandListResponseToJson(
  _WeighingBrandListResponse instance,
) => <String, dynamic>{'GetWeighingBrandsList': instance.items};

_AmcuBrandItem _$AmcuBrandItemFromJson(Map<String, dynamic> json) =>
    _AmcuBrandItem(
      code: const AsmxStringConverter().fromJson(json['Code']),
      name: const AsmxStringConverter().fromJson(json['Name']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$AmcuBrandItemToJson(_AmcuBrandItem instance) =>
    <String, dynamic>{
      'Code': const AsmxStringConverter().toJson(instance.code),
      'Name': const AsmxStringConverter().toJson(instance.name),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_DcsProfileSaveResponse _$DcsProfileSaveResponseFromJson(
  Map<String, dynamic> json,
) => _DcsProfileSaveResponse(
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => DcsProfileSaveItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  rows: (json['rows'] as List<dynamic>?)
      ?.map((e) => DcsProfileSaveItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DcsProfileSaveResponseToJson(
  _DcsProfileSaveResponse instance,
) => <String, dynamic>{'Loving': instance.loving, 'rows': instance.rows};

_DcsProfileSaveItem _$DcsProfileSaveItemFromJson(Map<String, dynamic> json) =>
    _DcsProfileSaveItem(
      responseCode: const AsmxStringConverter().fromJson(json['Response_Code']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$DcsProfileSaveItemToJson(
  _DcsProfileSaveItem instance,
) => <String, dynamic>{
  'Response_Code': const AsmxStringConverter().toJson(instance.responseCode),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
