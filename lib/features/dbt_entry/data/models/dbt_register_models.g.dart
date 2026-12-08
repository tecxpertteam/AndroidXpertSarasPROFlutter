// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbt_register_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DbtGetSummaryResponse _$DbtGetSummaryResponseFromJson(
  Map<String, dynamic> json,
) => _DbtGetSummaryResponse(
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => DbtSummaryLovingItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DbtGetSummaryResponseToJson(
  _DbtGetSummaryResponse instance,
) => <String, dynamic>{'Loving': instance.loving};

_DbtSummaryLovingItem _$DbtSummaryLovingItemFromJson(
  Map<String, dynamic> json,
) => _DbtSummaryLovingItem(
  responseCode: (json['Response_Code'] as List<dynamic>?)
      ?.map((e) => DbtSummaryRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  result: const AsmxStringConverter().fromJson(json['Result']),
  errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
);

Map<String, dynamic> _$DbtSummaryLovingItemToJson(
  _DbtSummaryLovingItem instance,
) => <String, dynamic>{
  'Response_Code': instance.responseCode,
  'Result': const AsmxStringConverter().toJson(instance.result),
  'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
};

_DbtSummaryRow _$DbtSummaryRowFromJson(Map<String, dynamic> json) =>
    _DbtSummaryRow(
      status: const AsmxStringConverter().fromJson(json['Status']),
      mpIfscNo: const AsmxStringConverter().fromJson(json['MP_IFSC_No']),
      mpName: const AsmxStringConverter().fromJson(json['MP_Name']),
      mpBank: const AsmxStringConverter().fromJson(json['MP_Bank']),
      amount: const AsmxStringConverter().fromJson(json['Amount']),
      mpCodeVlcUploader: const AsmxStringConverter().fromJson(
        json['MP_Code_VLC_Uploader'],
      ),
      vlcName: const AsmxStringConverter().fromJson(json['VLC_Name']),
      result: const AsmxStringConverter().fromJson(json['Result']),
      vlcCode: const AsmxStringConverter().fromJson(json['VLC_Code']),
      pkId: const AsmxStringConverter().fromJson(json['PK_Id']),
      vlcCodeUploader: const AsmxStringConverter().fromJson(
        json['VLC_Code_VLC_Uploader'],
      ),
      mpAccountNo: const AsmxStringConverter().fromJson(json['MP_Account_No']),
      mpCode: const AsmxStringConverter().fromJson(json['MP_Code']),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      fatherName: const AsmxStringConverter().fromJson(json['Father_Name']),
    );

Map<String, dynamic> _$DbtSummaryRowToJson(_DbtSummaryRow instance) =>
    <String, dynamic>{
      'Status': const AsmxStringConverter().toJson(instance.status),
      'MP_IFSC_No': const AsmxStringConverter().toJson(instance.mpIfscNo),
      'MP_Name': const AsmxStringConverter().toJson(instance.mpName),
      'MP_Bank': const AsmxStringConverter().toJson(instance.mpBank),
      'Amount': const AsmxStringConverter().toJson(instance.amount),
      'MP_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.mpCodeVlcUploader,
      ),
      'VLC_Name': const AsmxStringConverter().toJson(instance.vlcName),
      'Result': const AsmxStringConverter().toJson(instance.result),
      'VLC_Code': const AsmxStringConverter().toJson(instance.vlcCode),
      'PK_Id': const AsmxStringConverter().toJson(instance.pkId),
      'VLC_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.vlcCodeUploader,
      ),
      'MP_Account_No': const AsmxStringConverter().toJson(instance.mpAccountNo),
      'MP_Code': const AsmxStringConverter().toJson(instance.mpCode),
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'Father_Name': const AsmxStringConverter().toJson(instance.fatherName),
    };

_DbtMonthlyResponse _$DbtMonthlyResponseFromJson(Map<String, dynamic> json) =>
    _DbtMonthlyResponse(
      dataList:
          (json['DbtMonthFarmerMilkPurchaseRegisterData'] as List<dynamic>?)
              ?.map((e) => DbtMonthlyItem.fromJson(e as Map<String, dynamic>))
              .toList(),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$DbtMonthlyResponseToJson(_DbtMonthlyResponse instance) =>
    <String, dynamic>{
      'DbtMonthFarmerMilkPurchaseRegisterData': instance.dataList,
      'Error': const AsmxStringConverter().toJson(instance.error),
    };

_DbtMonthlyItem _$DbtMonthlyItemFromJson(Map<String, dynamic> json) =>
    _DbtMonthlyItem(
      month: const AsmxStringConverter().fromJson(json['Month']),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      amount: const AsmxStringConverter().fromJson(json['amount']),
      status: const AsmxStringConverter().fromJson(json['Status']),
      farmerCode: const AsmxStringConverter().fromJson(json['Farmer Code']),
    );

Map<String, dynamic> _$DbtMonthlyItemToJson(_DbtMonthlyItem instance) =>
    <String, dynamic>{
      'Month': const AsmxStringConverter().toJson(instance.month),
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'amount': const AsmxStringConverter().toJson(instance.amount),
      'Status': const AsmxStringConverter().toJson(instance.status),
      'Farmer Code': const AsmxStringConverter().toJson(instance.farmerCode),
    };
