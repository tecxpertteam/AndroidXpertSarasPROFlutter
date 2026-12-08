// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_entry_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShiftListResponse _$ShiftListResponseFromJson(Map<String, dynamic> json) =>
    _ShiftListResponse(
      vlcData: (json['VLCData'] as List<dynamic>?)
          ?.map((e) => ShiftVlcItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ShiftListResponseToJson(_ShiftListResponse instance) =>
    <String, dynamic>{'VLCData': instance.vlcData};

_ShiftVlcItem _$ShiftVlcItemFromJson(Map<String, dynamic> json) =>
    _ShiftVlcItem(
      vlcCode: const AsmxStringConverter().fromJson(json['VLC_Code']),
      vlcCodeUploader: const AsmxStringConverter().fromJson(
        json['VLC_Code_VLC_Uploader'],
      ),
      iShift: const AsmxStringConverter().fromJson(json['IShift']),
      vlcName: const AsmxStringConverter().fromJson(json['VLC_Name']),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      fat: const AsmxStringConverter().fromJson(json['Fat']),
      snf: const AsmxStringConverter().fromJson(json['Snf']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$ShiftVlcItemToJson(_ShiftVlcItem instance) =>
    <String, dynamic>{
      'VLC_Code': const AsmxStringConverter().toJson(instance.vlcCode),
      'VLC_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.vlcCodeUploader,
      ),
      'IShift': const AsmxStringConverter().toJson(instance.iShift),
      'VLC_Name': const AsmxStringConverter().toJson(instance.vlcName),
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'Fat': const AsmxStringConverter().toJson(instance.fat),
      'Snf': const AsmxStringConverter().toJson(instance.snf),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_VlcListOtherResponse _$VlcListOtherResponseFromJson(
  Map<String, dynamic> json,
) => _VlcListOtherResponse(
  vlcData: (json['VLCData'] as List<dynamic>?)
      ?.map((e) => VlcListOtherItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$VlcListOtherResponseToJson(
  _VlcListOtherResponse instance,
) => <String, dynamic>{'VLCData': instance.vlcData};

_VlcListOtherItem _$VlcListOtherItemFromJson(Map<String, dynamic> json) =>
    _VlcListOtherItem(
      vlcCode: const AsmxStringConverter().fromJson(json['VLC_Code']),
      vspCode: const AsmxStringConverter().fromJson(json['VSP_Code']),
      mccName: const AsmxStringConverter().fromJson(json['MCC_NAME']),
      vlcCodeUploader: const AsmxStringConverter().fromJson(
        json['VLC_Code_VLC_Uploader'],
      ),
      vspName: const AsmxStringConverter().fromJson(json['VSP_Name']),
      mcc: const AsmxStringConverter().fromJson(json['MCC']),
      vlcName: const AsmxStringConverter().fromJson(json['VLC_Name']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$VlcListOtherItemToJson(_VlcListOtherItem instance) =>
    <String, dynamic>{
      'VLC_Code': const AsmxStringConverter().toJson(instance.vlcCode),
      'VSP_Code': const AsmxStringConverter().toJson(instance.vspCode),
      'MCC_NAME': const AsmxStringConverter().toJson(instance.mccName),
      'VLC_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.vlcCodeUploader,
      ),
      'VSP_Name': const AsmxStringConverter().toJson(instance.vspName),
      'MCC': const AsmxStringConverter().toJson(instance.mcc),
      'VLC_Name': const AsmxStringConverter().toJson(instance.vlcName),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_DcsMobileGetResponse _$DcsMobileGetResponseFromJson(
  Map<String, dynamic> json,
) => _DcsMobileGetResponse(
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => DcsMobileLoving.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DcsMobileGetResponseToJson(
  _DcsMobileGetResponse instance,
) => <String, dynamic>{'Loving': instance.loving};

_DcsMobileLoving _$DcsMobileLovingFromJson(Map<String, dynamic> json) =>
    _DcsMobileLoving(
      result: const AsmxBoolConverter().fromJson(json['Result']),
      responseDcs: (json['Response_DCS'] as List<dynamic>?)
          ?.map((e) => DcsMobileRow.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$DcsMobileLovingToJson(_DcsMobileLoving instance) =>
    <String, dynamic>{
      'Result': const AsmxBoolConverter().toJson(instance.result),
      'Response_DCS': instance.responseDcs,
      'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
    };

_DcsMobileRow _$DcsMobileRowFromJson(Map<String, dynamic> json) =>
    _DcsMobileRow(
      iShift: const AsmxStringConverter().fromJson(json['IShift']),
      vlcCode: const AsmxStringConverter().fromJson(json['VLC_Code']),
      vlcCodeUploader: const AsmxStringConverter().fromJson(
        json['VLC_Code_VLC_Uploader'],
      ),
      vlcName: const AsmxStringConverter().fromJson(json['VLC_Name']),
      qty: json['Qty'],
      fat: json['FAT'],
      snf: json['SNF'],
    );

Map<String, dynamic> _$DcsMobileRowToJson(_DcsMobileRow instance) =>
    <String, dynamic>{
      'IShift': const AsmxStringConverter().toJson(instance.iShift),
      'VLC_Code': const AsmxStringConverter().toJson(instance.vlcCode),
      'VLC_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.vlcCodeUploader,
      ),
      'VLC_Name': const AsmxStringConverter().toJson(instance.vlcName),
      'Qty': instance.qty,
      'FAT': instance.fat,
      'SNF': instance.snf,
    };

_DcsMobileSaveResponse _$DcsMobileSaveResponseFromJson(
  Map<String, dynamic> json,
) => _DcsMobileSaveResponse(
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => DcsMobileSaveLoving.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DcsMobileSaveResponseToJson(
  _DcsMobileSaveResponse instance,
) => <String, dynamic>{'Loving': instance.loving};

_DcsMobileSaveLoving _$DcsMobileSaveLovingFromJson(Map<String, dynamic> json) =>
    _DcsMobileSaveLoving(
      result: const AsmxBoolConverter().fromJson(json['Result']),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$DcsMobileSaveLovingToJson(
  _DcsMobileSaveLoving instance,
) => <String, dynamic>{
  'Result': const AsmxBoolConverter().toJson(instance.result),
  'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
};

_BmcDcsFixedParamResponse _$BmcDcsFixedParamResponseFromJson(
  Map<String, dynamic> json,
) => _BmcDcsFixedParamResponse(
  items: (json['GetFixedParameterBMCDCS'] as List<dynamic>?)
      ?.map((e) => BmcDcsFixedParamItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$BmcDcsFixedParamResponseToJson(
  _BmcDcsFixedParamResponse instance,
) => <String, dynamic>{
  'GetFixedParameterBMCDCS': instance.items,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_BmcDcsFixedParamItem _$BmcDcsFixedParamItemFromJson(
  Map<String, dynamic> json,
) => _BmcDcsFixedParamItem(
  type: const AsmxStringConverter().fromJson(json['Type']),
  code: const AsmxStringConverter().fromJson(json['Code']),
  description: const AsmxStringConverter().fromJson(json['Description']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$BmcDcsFixedParamItemToJson(
  _BmcDcsFixedParamItem instance,
) => <String, dynamic>{
  'Type': const AsmxStringConverter().toJson(instance.type),
  'Code': const AsmxStringConverter().toJson(instance.code),
  'Description': const AsmxStringConverter().toJson(instance.description),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_ServerDateTimeResponse _$ServerDateTimeResponseFromJson(
  Map<String, dynamic> json,
) => _ServerDateTimeResponse(
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => ServerDateLoving.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ServerDateTimeResponseToJson(
  _ServerDateTimeResponse instance,
) => <String, dynamic>{'Loving': instance.loving};

_ServerDateLoving _$ServerDateLovingFromJson(Map<String, dynamic> json) =>
    _ServerDateLoving(
      responseDate: const AsmxStringConverter().fromJson(json['Response_Date']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$ServerDateLovingToJson(
  _ServerDateLoving instance,
) => <String, dynamic>{
  'Response_Date': const AsmxStringConverter().toJson(instance.responseDate),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_BmcBulkRouteResponse _$BmcBulkRouteResponseFromJson(
  Map<String, dynamic> json,
) => _BmcBulkRouteResponse(
  routes: (json['MilkcollectionBMCGetBulkRoute'] as List<dynamic>?)
      ?.map((e) => BmcRouteItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$BmcBulkRouteResponseToJson(
  _BmcBulkRouteResponse instance,
) => <String, dynamic>{
  'MilkcollectionBMCGetBulkRoute': instance.routes,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_BmcRouteItem _$BmcRouteItemFromJson(Map<String, dynamic> json) =>
    _BmcRouteItem(
      code: const AsmxStringConverter().fromJson(json['Code']),
      name: const AsmxStringConverter().fromJson(json['Name']),
      tankerName: const AsmxStringConverter().fromJson(json['TANKER_NAME']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$BmcRouteItemToJson(_BmcRouteItem instance) =>
    <String, dynamic>{
      'Code': const AsmxStringConverter().toJson(instance.code),
      'Name': const AsmxStringConverter().toJson(instance.name),
      'TANKER_NAME': const AsmxStringConverter().toJson(instance.tankerName),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_BmcSaveResponse _$BmcSaveResponseFromJson(Map<String, dynamic> json) =>
    _BmcSaveResponse(
      response: const AsmxStringConverter().fromJson(json['Response']),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$BmcSaveResponseToJson(_BmcSaveResponse instance) =>
    <String, dynamic>{
      'Response': const AsmxStringConverter().toJson(instance.response),
      'Error': const AsmxStringConverter().toJson(instance.error),
    };

_TankerListResponse _$TankerListResponseFromJson(Map<String, dynamic> json) =>
    _TankerListResponse(
      tankers: (json['TankerNumber'] as List<dynamic>?)
          ?.map((e) => TankerListItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TankerListResponseToJson(_TankerListResponse instance) =>
    <String, dynamic>{'TankerNumber': instance.tankers};

_TankerListItem _$TankerListItemFromJson(Map<String, dynamic> json) =>
    _TankerListItem(
      tankerNo: const AsmxStringConverter().fromJson(json['Tanker_No']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$TankerListItemToJson(_TankerListItem instance) =>
    <String, dynamic>{
      'Tanker_No': const AsmxStringConverter().toJson(instance.tankerNo),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_BmcSiloDetailResponse _$BmcSiloDetailResponseFromJson(
  Map<String, dynamic> json,
) => _BmcSiloDetailResponse(
  items: (json['GetBMCSiloDetail'] as List<dynamic>?)
      ?.map((e) => BmcSiloDetailItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BmcSiloDetailResponseToJson(
  _BmcSiloDetailResponse instance,
) => <String, dynamic>{'GetBMCSiloDetail': instance.items};

_BmcSiloDetailItem _$BmcSiloDetailItemFromJson(Map<String, dynamic> json) =>
    _BmcSiloDetailItem(
      siloArea: const AsmxStringConverter().fromJson(json['Silo_Area']),
      gazeReadingCode: const AsmxStringConverter().fromJson(
        json['Gaze_Reading_Code'],
      ),
      siloDesc: const AsmxStringConverter().fromJson(json['Silo_Desc']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$BmcSiloDetailItemToJson(_BmcSiloDetailItem instance) =>
    <String, dynamic>{
      'Silo_Area': const AsmxStringConverter().toJson(instance.siloArea),
      'Gaze_Reading_Code': const AsmxStringConverter().toJson(
        instance.gazeReadingCode,
      ),
      'Silo_Desc': const AsmxStringConverter().toJson(instance.siloDesc),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_BmcSiloQtyFromGazeResponse _$BmcSiloQtyFromGazeResponseFromJson(
  Map<String, dynamic> json,
) => _BmcSiloQtyFromGazeResponse(
  items: (json['GetBMCSiloQtyFromGaze'] as List<dynamic>?)
      ?.map((e) => BmcSiloQtyFromGazeItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BmcSiloQtyFromGazeResponseToJson(
  _BmcSiloQtyFromGazeResponse instance,
) => <String, dynamic>{'GetBMCSiloQtyFromGaze': instance.items};

_BmcSiloQtyFromGazeItem _$BmcSiloQtyFromGazeItemFromJson(
  Map<String, dynamic> json,
) => _BmcSiloQtyFromGazeItem(
  value: const AsmxStringConverter().fromJson(json['Value']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$BmcSiloQtyFromGazeItemToJson(
  _BmcSiloQtyFromGazeItem instance,
) => <String, dynamic>{
  'Value': const AsmxStringConverter().toJson(instance.value),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_BmcDcsSaveResponse _$BmcDcsSaveResponseFromJson(Map<String, dynamic> json) =>
    _BmcDcsSaveResponse(
      loving: (json['Loving'] as List<dynamic>?)
          ?.map((e) => BmcDcsSaveLoving.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BmcDcsSaveResponseToJson(_BmcDcsSaveResponse instance) =>
    <String, dynamic>{'Loving': instance.loving};

_BmcDcsSaveLoving _$BmcDcsSaveLovingFromJson(Map<String, dynamic> json) =>
    _BmcDcsSaveLoving(
      responseCode: (json['Response_Code'] as List<dynamic>?)
          ?.map((e) => BmcDcsSaveHeader.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
      result: const AsmxBoolConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$BmcDcsSaveLovingToJson(_BmcDcsSaveLoving instance) =>
    <String, dynamic>{
      'Response_Code': instance.responseCode,
      'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
      'Result': const AsmxBoolConverter().toJson(instance.result),
    };

_BmcDcsSaveHeader _$BmcDcsSaveHeaderFromJson(Map<String, dynamic> json) =>
    _BmcDcsSaveHeader(
      pkId: const AsmxStringConverter().fromJson(json['PK_ID']),
      status: const AsmxStringConverter().fromJson(json['Status']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$BmcDcsSaveHeaderToJson(_BmcDcsSaveHeader instance) =>
    <String, dynamic>{
      'PK_ID': const AsmxStringConverter().toJson(instance.pkId),
      'Status': const AsmxStringConverter().toJson(instance.status),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_BmcDcsPostResponse _$BmcDcsPostResponseFromJson(Map<String, dynamic> json) =>
    _BmcDcsPostResponse(
      loving: (json['Loving'] as List<dynamic>?)
          ?.map((e) => BmcDcsPostLoving.fromJson(e as Map<String, dynamic>))
          .toList(),
      result: const AsmxStringConverter().fromJson(json['Result']),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$BmcDcsPostResponseToJson(_BmcDcsPostResponse instance) =>
    <String, dynamic>{
      'Loving': instance.loving,
      'Result': const AsmxStringConverter().toJson(instance.result),
      'Error': const AsmxStringConverter().toJson(instance.error),
    };

_BmcDcsPostLoving _$BmcDcsPostLovingFromJson(Map<String, dynamic> json) =>
    _BmcDcsPostLoving(
      result: const AsmxStringConverter().fromJson(json['Result']),
      responseCode: const AsmxStringConverter().fromJson(json['Response_Code']),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$BmcDcsPostLovingToJson(
  _BmcDcsPostLoving instance,
) => <String, dynamic>{
  'Result': const AsmxStringConverter().toJson(instance.result),
  'Response_Code': const AsmxStringConverter().toJson(instance.responseCode),
  'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
};

_BmcGetDataResponse _$BmcGetDataResponseFromJson(Map<String, dynamic> json) =>
    _BmcGetDataResponse(
      loving: (json['Loving'] as List<dynamic>?)
          ?.map((e) => BmcGetLoving.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BmcGetDataResponseToJson(_BmcGetDataResponse instance) =>
    <String, dynamic>{'Loving': instance.loving};

_BmcGetLoving _$BmcGetLovingFromJson(Map<String, dynamic> json) =>
    _BmcGetLoving(
      responseCode: (json['Response_Code'] as List<dynamic>?)
          ?.map((e) => BmcTripRow.fromJson(e as Map<String, dynamic>))
          .toList(),
      result: const AsmxStringConverter().fromJson(json['Result']),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$BmcGetLovingToJson(_BmcGetLoving instance) =>
    <String, dynamic>{
      'Response_Code': instance.responseCode,
      'Result': const AsmxStringConverter().toJson(instance.result),
      'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
    };

_BmcTripRow _$BmcTripRowFromJson(Map<String, dynamic> json) => _BmcTripRow(
  pkId: const AsmxStringConverter().fromJson(json['PK_Id']),
  qty: const AsmxStringConverter().fromJson(json['Qty']),
  fatKg: const AsmxStringConverter().fromJson(json['FATKG']),
  snfKg: const AsmxStringConverter().fromJson(json['SNFKG']),
  fat: const AsmxStringConverter().fromJson(json['FAT']),
  snf: const AsmxStringConverter().fromJson(json['SNF']),
  temp: const AsmxStringConverter().fromJson(json['Temp']),
  vehicleNo: const AsmxStringConverter().fromJson(json['Vehicle_No']),
);

Map<String, dynamic> _$BmcTripRowToJson(_BmcTripRow instance) =>
    <String, dynamic>{
      'PK_Id': const AsmxStringConverter().toJson(instance.pkId),
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'FATKG': const AsmxStringConverter().toJson(instance.fatKg),
      'SNFKG': const AsmxStringConverter().toJson(instance.snfKg),
      'FAT': const AsmxStringConverter().toJson(instance.fat),
      'SNF': const AsmxStringConverter().toJson(instance.snf),
      'Temp': const AsmxStringConverter().toJson(instance.temp),
      'Vehicle_No': const AsmxStringConverter().toJson(instance.vehicleNo),
    };
