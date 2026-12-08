// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbt_entry_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentCycleResponse _$PaymentCycleResponseFromJson(
  Map<String, dynamic> json,
) => _PaymentCycleResponse(
  paymentCycle: (json['MPIncentiveEntryGetPaymentCycle'] as List<dynamic>?)
      ?.map((e) => PaymentCycleItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$PaymentCycleResponseToJson(
  _PaymentCycleResponse instance,
) => <String, dynamic>{
  'MPIncentiveEntryGetPaymentCycle': instance.paymentCycle,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_PaymentCycleItem _$PaymentCycleItemFromJson(Map<String, dynamic> json) =>
    _PaymentCycleItem(
      code: const AsmxStringConverter().fromJson(json['Code']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$PaymentCycleItemToJson(_PaymentCycleItem instance) =>
    <String, dynamic>{
      'Code': const AsmxStringConverter().toJson(instance.code),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_MpActiveListResponse _$MpActiveListResponseFromJson(
  Map<String, dynamic> json,
) => _MpActiveListResponse(
  mpData: (json['MPData'] as List<dynamic>?)
      ?.map((e) => MpDataItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$MpActiveListResponseToJson(
  _MpActiveListResponse instance,
) => <String, dynamic>{
  'MPData': instance.mpData,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_MpDataItem _$MpDataItemFromJson(Map<String, dynamic> json) => _MpDataItem(
  status: const AsmxStringConverter().fromJson(json['Status']),
  mpName: const AsmxStringConverter().fromJson(json['MP_Name']),
  mpCode: const AsmxStringConverter().fromJson(json['MP_Code']),
  fatherName: const AsmxStringConverter().fromJson(json['Father_Name']),
  janAadharNo: const AsmxStringConverter().fromJson(json['Jan_Aadhar_No']),
  mpCodeVlcUploader: const AsmxStringConverter().fromJson(
    json['MP_Code_VLC_Uploader'],
  ),
  gender: const AsmxStringConverter().fromJson(json['Gender']),
  telephone: const AsmxStringConverter().fromJson(json['Telphone']),
  janAadharNoVerified: const AsmxStringConverter().fromJson(
    json['Jan_Aadhar_No_Verified'],
  ),
  janAadharNoVerified1: const AsmxStringConverter().fromJson(
    json['Jan_Aadhar_No_Verified1'],
  ),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$MpDataItemToJson(_MpDataItem instance) =>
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
      'Telphone': const AsmxStringConverter().toJson(instance.telephone),
      'Jan_Aadhar_No_Verified': const AsmxStringConverter().toJson(
        instance.janAadharNoVerified,
      ),
      'Jan_Aadhar_No_Verified1': const AsmxStringConverter().toJson(
        instance.janAadharNoVerified1,
      ),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_MpIncentiveBilledResponse _$MpIncentiveBilledResponseFromJson(
  Map<String, dynamic> json,
) => _MpIncentiveBilledResponse(
  billedQty: (json['MPIncentiveEntryGetBilledQty'] as List<dynamic>?)
      ?.map((e) => BilledQtyItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$MpIncentiveBilledResponseToJson(
  _MpIncentiveBilledResponse instance,
) => <String, dynamic>{
  'MPIncentiveEntryGetBilledQty': instance.billedQty,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_BilledQtyItem _$BilledQtyItemFromJson(Map<String, dynamic> json) =>
    _BilledQtyItem(
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      pkId: const AsmxIntConverter().fromJson(json['PK_Id']),
      status: const AsmxIntConverter().fromJson(json['Reco_Staus']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$BilledQtyItemToJson(_BilledQtyItem instance) =>
    <String, dynamic>{
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'PK_Id': const AsmxIntConverter().toJson(instance.pkId),
      'Reco_Staus': const AsmxIntConverter().toJson(instance.status),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_MpIncentiveEntryResponse _$MpIncentiveEntryResponseFromJson(
  Map<String, dynamic> json,
) => _MpIncentiveEntryResponse(
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => IncentiveLovingItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MpIncentiveEntryResponseToJson(
  _MpIncentiveEntryResponse instance,
) => <String, dynamic>{'Loving': instance.loving};

_IncentiveLovingItem _$IncentiveLovingItemFromJson(Map<String, dynamic> json) =>
    _IncentiveLovingItem(
      responseCode: (json['Response_Code'] as List<dynamic>?)
          ?.map((e) => QtyResponseItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      result: const AsmxStringConverter().fromJson(json['Result']),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$IncentiveLovingItemToJson(
  _IncentiveLovingItem instance,
) => <String, dynamic>{
  'Response_Code': instance.responseCode,
  'Result': const AsmxStringConverter().toJson(instance.result),
  'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
};

_QtyResponseItem _$QtyResponseItemFromJson(Map<String, dynamic> json) =>
    _QtyResponseItem(
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      actualQty: const AsmxStringConverter().fromJson(json['ActualQty']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$QtyResponseItemToJson(_QtyResponseItem instance) =>
    <String, dynamic>{
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'ActualQty': const AsmxStringConverter().toJson(instance.actualQty),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_SubmitResponse _$SubmitResponseFromJson(Map<String, dynamic> json) =>
    _SubmitResponse(
      loving: (json['Loving'] as List<dynamic>?)
          ?.map((e) => SubmitLovingItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SubmitResponseToJson(_SubmitResponse instance) =>
    <String, dynamic>{'Loving': instance.loving};

_SubmitLovingItem _$SubmitLovingItemFromJson(Map<String, dynamic> json) =>
    _SubmitLovingItem(
      responseCode: (json['Response_Code'] as List<dynamic>?)
          ?.map((e) => SummaryCodeItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      result: const AsmxStringConverter().fromJson(json['Result']),
      errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
    );

Map<String, dynamic> _$SubmitLovingItemToJson(_SubmitLovingItem instance) =>
    <String, dynamic>{
      'Response_Code': instance.responseCode,
      'Result': const AsmxStringConverter().toJson(instance.result),
      'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
    };

_DbtDeleteResponse _$DbtDeleteResponseFromJson(Map<String, dynamic> json) =>
    _DbtDeleteResponse(
      loving: (json['Loving'] as List<dynamic>?)
          ?.map((e) => SubmitLovingItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DbtDeleteResponseToJson(_DbtDeleteResponse instance) =>
    <String, dynamic>{'Loving': instance.loving};

_SummaryResponse _$SummaryResponseFromJson(Map<String, dynamic> json) =>
    _SummaryResponse(
      loving: (json['Loving'] as List<dynamic>?)
          ?.map((e) => SummaryLovingItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SummaryResponseToJson(_SummaryResponse instance) =>
    <String, dynamic>{'Loving': instance.loving};

_SummaryLovingItem _$SummaryLovingItemFromJson(Map<String, dynamic> json) =>
    _SummaryLovingItem(
      responseCode: (json['Response_Code'] as List<dynamic>?)
          ?.map((e) => SummaryCodeItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      result: const AsmxStringConverter().fromJson(json['Result']),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$SummaryLovingItemToJson(_SummaryLovingItem instance) =>
    <String, dynamic>{
      'Response_Code': instance.responseCode,
      'Result': const AsmxStringConverter().toJson(instance.result),
      'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
    };

_SummaryCodeItem _$SummaryCodeItemFromJson(Map<String, dynamic> json) =>
    _SummaryCodeItem(
      samples: const AsmxStringConverter().fromJson(json['Samples']),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      amount: const AsmxStringConverter().fromJson(json['Amount']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$SummaryCodeItemToJson(_SummaryCodeItem instance) =>
    <String, dynamic>{
      'Samples': const AsmxStringConverter().toJson(instance.samples),
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'Amount': const AsmxStringConverter().toJson(instance.amount),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };
