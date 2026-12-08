// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approved_dbt_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApproveBulkResponse _$ApproveBulkResponseFromJson(Map<String, dynamic> json) =>
    _ApproveBulkResponse(
      farmers: (json['MPIncentiveEntryGetDataBulk'] as List<dynamic>?)
          ?.map((e) => BulkFarmerItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
    );

Map<String, dynamic> _$ApproveBulkResponseToJson(
  _ApproveBulkResponse instance,
) => <String, dynamic>{
  'MPIncentiveEntryGetDataBulk': instance.farmers,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_BulkFarmerItem _$BulkFarmerItemFromJson(Map<String, dynamic> json) =>
    _BulkFarmerItem(
      status: const AsmxStringConverter().fromJson(json['Status']),
      mpName: const AsmxStringConverter().fromJson(json['MP_Name']),
      mpCode: const AsmxStringConverter().fromJson(json['MP_Code']),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      actualQty: const AsmxStringConverter().fromJson(json['ActualQty']),
      fatherName: const AsmxStringConverter().fromJson(json['Father_Name']),
      janAadharNo: const AsmxStringConverter().fromJson(json['Jan_Aadhar_No']),
      mpCodeVlcUploader: const AsmxStringConverter().fromJson(
        json['MP_Code_VLC_Uploader'],
      ),
      gender: const AsmxStringConverter().fromJson(json['Gender']),
      telephone: const AsmxStringConverter().fromJson(json['Telphone']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$BulkFarmerItemToJson(_BulkFarmerItem instance) =>
    <String, dynamic>{
      'Status': const AsmxStringConverter().toJson(instance.status),
      'MP_Name': const AsmxStringConverter().toJson(instance.mpName),
      'MP_Code': const AsmxStringConverter().toJson(instance.mpCode),
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'ActualQty': const AsmxStringConverter().toJson(instance.actualQty),
      'Father_Name': const AsmxStringConverter().toJson(instance.fatherName),
      'Jan_Aadhar_No': const AsmxStringConverter().toJson(instance.janAadharNo),
      'MP_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.mpCodeVlcUploader,
      ),
      'Gender': const AsmxStringConverter().toJson(instance.gender),
      'Telphone': const AsmxStringConverter().toJson(instance.telephone),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_BulkSaveResponse _$BulkSaveResponseFromJson(Map<String, dynamic> json) =>
    _BulkSaveResponse(
      response: const AsmxStringConverter().fromJson(json['Response']),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$BulkSaveResponseToJson(_BulkSaveResponse instance) =>
    <String, dynamic>{
      'Response': const AsmxStringConverter().toJson(instance.response),
      'Error': const AsmxStringConverter().toJson(instance.error),
    };

_DayWiseApproveResponse _$DayWiseApproveResponseFromJson(
  Map<String, dynamic> json,
) => _DayWiseApproveResponse(
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => DayWiseApproveItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$DayWiseApproveResponseToJson(
  _DayWiseApproveResponse instance,
) => <String, dynamic>{
  'Loving': instance.loving,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_DayWiseApproveItem _$DayWiseApproveItemFromJson(Map<String, dynamic> json) =>
    _DayWiseApproveItem(
      result: const AsmxBoolConverter().fromJson(json['Result']),
      responseCode: const AsmxStringConverter().fromJson(json['Response_Code']),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$DayWiseApproveItemToJson(
  _DayWiseApproveItem instance,
) => <String, dynamic>{
  'Result': const AsmxBoolConverter().toJson(instance.result),
  'Response_Code': const AsmxStringConverter().toJson(instance.responseCode),
  'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
};
