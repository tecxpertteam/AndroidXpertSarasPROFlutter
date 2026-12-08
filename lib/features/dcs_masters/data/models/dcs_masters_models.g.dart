// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dcs_masters_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DcsMasterDetailResponse _$DcsMasterDetailResponseFromJson(
  Map<String, dynamic> json,
) => _DcsMasterDetailResponse(
  data: (json['VSPVLCMasterGetData'] as List<dynamic>?)
      ?.map((e) => DcsMasterDetail.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$DcsMasterDetailResponseToJson(
  _DcsMasterDetailResponse instance,
) => <String, dynamic>{
  'VSPVLCMasterGetData': instance.data,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_DcsMasterDetail _$DcsMasterDetailFromJson(Map<String, dynamic> json) =>
    _DcsMasterDetail(
      vlcCodeUploader: const AsmxStringConverter().fromJson(
        json['VLC_Code_VLC_Uploader'],
      ),
      vendorName: const AsmxStringConverter().fromJson(json['Vendor_Name']),
      vlcName: const AsmxStringConverter().fromJson(json['VLC_Name']),
      phone1: const AsmxStringConverter().fromJson(json['Phone1']),
      noOfFarmer: const AsmxStringConverter().fromJson(json['NoOfFarmer']),
      mcc: const AsmxStringConverter().fromJson(json['MCC']),
      mccName: const AsmxStringConverter().fromJson(json['MCC_NAME']),
      active: const AsmxStringConverter().fromJson(json['Active']),
      manualFarmerCollection: const AsmxStringConverter().fromJson(
        json['Manual_Farmer_Collection'],
      ),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$DcsMasterDetailToJson(_DcsMasterDetail instance) =>
    <String, dynamic>{
      'VLC_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.vlcCodeUploader,
      ),
      'Vendor_Name': const AsmxStringConverter().toJson(instance.vendorName),
      'VLC_Name': const AsmxStringConverter().toJson(instance.vlcName),
      'Phone1': const AsmxStringConverter().toJson(instance.phone1),
      'NoOfFarmer': const AsmxStringConverter().toJson(instance.noOfFarmer),
      'MCC': const AsmxStringConverter().toJson(instance.mcc),
      'MCC_NAME': const AsmxStringConverter().toJson(instance.mccName),
      'Active': const AsmxStringConverter().toJson(instance.active),
      'Manual_Farmer_Collection': const AsmxStringConverter().toJson(
        instance.manualFarmerCollection,
      ),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_MccListResponse _$MccListResponseFromJson(Map<String, dynamic> json) =>
    _MccListResponse(
      items: (json['MCCGetList'] as List<dynamic>?)
          ?.map((e) => MccListItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
    );

Map<String, dynamic> _$MccListResponseToJson(_MccListResponse instance) =>
    <String, dynamic>{
      'MCCGetList': instance.items,
      'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
    };

_MccListItem _$MccListItemFromJson(Map<String, dynamic> json) => _MccListItem(
  mccName: const AsmxStringConverter().fromJson(json['MCC_NAME']),
  mccCode: const AsmxStringConverter().fromJson(json['MCC_Code']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$MccListItemToJson(_MccListItem instance) =>
    <String, dynamic>{
      'MCC_NAME': const AsmxStringConverter().toJson(instance.mccName),
      'MCC_Code': const AsmxStringConverter().toJson(instance.mccCode),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_DcsMasterSaveResponse _$DcsMasterSaveResponseFromJson(
  Map<String, dynamic> json,
) => _DcsMasterSaveResponse(
  response: const AsmxStringConverter().fromJson(json['Response']),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$DcsMasterSaveResponseToJson(
  _DcsMasterSaveResponse instance,
) => <String, dynamic>{
  'Response': const AsmxStringConverter().toJson(instance.response),
  'Error': const AsmxStringConverter().toJson(instance.error),
};
