// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbt_admin_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NewVlcListResponse _$NewVlcListResponseFromJson(Map<String, dynamic> json) =>
    _NewVlcListResponse(
      vlcData: (json['VLCData'] as List<dynamic>?)
          ?.map((e) => VlcDataItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NewVlcListResponseToJson(_NewVlcListResponse instance) =>
    <String, dynamic>{'VLCData': instance.vlcData};

_VlcListAllResponse _$VlcListAllResponseFromJson(Map<String, dynamic> json) =>
    _VlcListAllResponse(
      vlcList: (json['GetVLCListWithALL'] as List<dynamic>?)
          ?.map((e) => VlcDataItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$VlcListAllResponseToJson(_VlcListAllResponse instance) =>
    <String, dynamic>{'GetVLCListWithALL': instance.vlcList};

_VlcDataItem _$VlcDataItemFromJson(Map<String, dynamic> json) => _VlcDataItem(
  vlcCode: const AsmxStringConverter().fromJson(json['VLC_Code']),
  vspCode: const AsmxStringConverter().fromJson(json['VSP_Code']),
  vlcCodeUploader: const AsmxStringConverter().fromJson(
    json['VLC_Code_VLC_Uploader'],
  ),
  vspName: const AsmxStringConverter().fromJson(json['VSP_Name']),
  vlcName: const AsmxStringConverter().fromJson(json['VLC_Name']),
  latitude: const AsmxStringConverter().fromJson(json['Latitude']),
  longitude: const AsmxStringConverter().fromJson(json['Longitude']),
  result: const AsmxStringConverter().fromJson(json['Result']),
  mcc: const AsmxStringConverter().fromJson(json['MCC']),
  mccName: const AsmxStringConverter().fromJson(json['MCC_NAME']),
);

Map<String, dynamic> _$VlcDataItemToJson(_VlcDataItem instance) =>
    <String, dynamic>{
      'VLC_Code': const AsmxStringConverter().toJson(instance.vlcCode),
      'VSP_Code': const AsmxStringConverter().toJson(instance.vspCode),
      'VLC_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.vlcCodeUploader,
      ),
      'VSP_Name': const AsmxStringConverter().toJson(instance.vspName),
      'VLC_Name': const AsmxStringConverter().toJson(instance.vlcName),
      'Latitude': const AsmxStringConverter().toJson(instance.latitude),
      'Longitude': const AsmxStringConverter().toJson(instance.longitude),
      'Result': const AsmxStringConverter().toJson(instance.result),
      'MCC': const AsmxStringConverter().toJson(instance.mcc),
      'MCC_NAME': const AsmxStringConverter().toJson(instance.mccName),
    };
