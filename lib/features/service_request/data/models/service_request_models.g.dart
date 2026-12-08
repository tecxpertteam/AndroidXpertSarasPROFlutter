// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_request_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServiceRequestListResponse _$ServiceRequestListResponseFromJson(
  Map<String, dynamic> json,
) => _ServiceRequestListResponse(
  rows: (json['ServiceRequestGetRegister'] as List<dynamic>?)
      ?.map((e) => ServiceRequestRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$ServiceRequestListResponseToJson(
  _ServiceRequestListResponse instance,
) => <String, dynamic>{
  'ServiceRequestGetRegister': instance.rows,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_ServiceRequestRow _$ServiceRequestRowFromJson(Map<String, dynamic> json) =>
    _ServiceRequestRow(
      docCode: const AsmxStringConverter().fromJson(json['Doc_Code']),
      docDate: const AsmxStringConverter().fromJson(json['Doc_Date']),
      mpName: const AsmxStringConverter().fromJson(json['MP_Name']),
      mpCode: const AsmxStringConverter().fromJson(json['MP_Code']),
      mpCodeVlcUploader: const AsmxStringConverter().fromJson(
        json['MP_Code_VLC_Uploader'],
      ),
      vlcName: const AsmxStringConverter().fromJson(json['VLC_Name']),
      type: const AsmxStringConverter().fromJson(json['Type']),
      remarks: const AsmxStringConverter().fromJson(json['Remarks']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$ServiceRequestRowToJson(_ServiceRequestRow instance) =>
    <String, dynamic>{
      'Doc_Code': const AsmxStringConverter().toJson(instance.docCode),
      'Doc_Date': const AsmxStringConverter().toJson(instance.docDate),
      'MP_Name': const AsmxStringConverter().toJson(instance.mpName),
      'MP_Code': const AsmxStringConverter().toJson(instance.mpCode),
      'MP_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.mpCodeVlcUploader,
      ),
      'VLC_Name': const AsmxStringConverter().toJson(instance.vlcName),
      'Type': const AsmxStringConverter().toJson(instance.type),
      'Remarks': const AsmxStringConverter().toJson(instance.remarks),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_ServiceRequestDetailResponse _$ServiceRequestDetailResponseFromJson(
  Map<String, dynamic> json,
) => _ServiceRequestDetailResponse(
  data: (json['ServiceRequestGetData'] as List<dynamic>?)
      ?.map((e) => ServiceRequestDetail.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$ServiceRequestDetailResponseToJson(
  _ServiceRequestDetailResponse instance,
) => <String, dynamic>{
  'ServiceRequestGetData': instance.data,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_ServiceRequestDetail _$ServiceRequestDetailFromJson(
  Map<String, dynamic> json,
) => _ServiceRequestDetail(
  docCode: const AsmxStringConverter().fromJson(json['Doc_Code']),
  docDate: const AsmxStringConverter().fromJson(json['Doc_Date']),
  mpName: const AsmxStringConverter().fromJson(json['MP_Name']),
  mpCode: const AsmxStringConverter().fromJson(json['MP_Code']),
  mpCodeVlcUploader: const AsmxStringConverter().fromJson(
    json['MP_Code_VLC_Uploader'],
  ),
  type: const AsmxStringConverter().fromJson(json['Type']),
  remarks: const AsmxStringConverter().fromJson(json['Remarks']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$ServiceRequestDetailToJson(
  _ServiceRequestDetail instance,
) => <String, dynamic>{
  'Doc_Code': const AsmxStringConverter().toJson(instance.docCode),
  'Doc_Date': const AsmxStringConverter().toJson(instance.docDate),
  'MP_Name': const AsmxStringConverter().toJson(instance.mpName),
  'MP_Code': const AsmxStringConverter().toJson(instance.mpCode),
  'MP_Code_VLC_Uploader': const AsmxStringConverter().toJson(
    instance.mpCodeVlcUploader,
  ),
  'Type': const AsmxStringConverter().toJson(instance.type),
  'Remarks': const AsmxStringConverter().toJson(instance.remarks),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_ServiceRequestSaveResponse _$ServiceRequestSaveResponseFromJson(
  Map<String, dynamic> json,
) => _ServiceRequestSaveResponse(
  response: const AsmxStringConverter().fromJson(json['Response']),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$ServiceRequestSaveResponseToJson(
  _ServiceRequestSaveResponse instance,
) => <String, dynamic>{
  'Response': const AsmxStringConverter().toJson(instance.response),
  'Error': const AsmxStringConverter().toJson(instance.error),
};
