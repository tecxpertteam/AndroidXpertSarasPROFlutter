// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbt_approve_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DbtDcsRecoStatusResponse _$DbtDcsRecoStatusResponseFromJson(
  Map<String, dynamic> json,
) => _DbtDcsRecoStatusResponse(
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => DbtRecoLovingItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DbtDcsRecoStatusResponseToJson(
  _DbtDcsRecoStatusResponse instance,
) => <String, dynamic>{'Loving': instance.loving};

_DbtRecoLovingItem _$DbtRecoLovingItemFromJson(Map<String, dynamic> json) =>
    _DbtRecoLovingItem(
      result: const AsmxBoolConverter().fromJson(json['Result']),
      responseCode: (json['Response_Code'] as List<dynamic>?)
          ?.map((e) => DbtRecoQtyItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorMsg: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$DbtRecoLovingItemToJson(_DbtRecoLovingItem instance) =>
    <String, dynamic>{
      'Result': const AsmxBoolConverter().toJson(instance.result),
      'Response_Code': instance.responseCode,
      'ERROR_Code': const AsmxStringConverter().toJson(instance.errorMsg),
    };

_DbtRecoQtyItem _$DbtRecoQtyItemFromJson(Map<String, dynamic> json) =>
    _DbtRecoQtyItem(
      pkId: const AsmxIntConverter().fromJson(json['PK_Id']),
      qty: const AsmxDoubleConverter().fromJson(json['Qty']),
      mpQty: const AsmxDoubleConverter().fromJson(json['MPQty']),
      diffQty: const AsmxDoubleConverter().fromJson(json['DiffQty']),
      status: const AsmxIntConverter().fromJson(json['Status']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$DbtRecoQtyItemToJson(_DbtRecoQtyItem instance) =>
    <String, dynamic>{
      'PK_Id': const AsmxIntConverter().toJson(instance.pkId),
      'Qty': const AsmxDoubleConverter().toJson(instance.qty),
      'MPQty': const AsmxDoubleConverter().toJson(instance.mpQty),
      'DiffQty': const AsmxDoubleConverter().toJson(instance.diffQty),
      'Status': const AsmxIntConverter().toJson(instance.status),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_MessageRulesResponse _$MessageRulesResponseFromJson(
  Map<String, dynamic> json,
) => _MessageRulesResponse(
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => MessageRulesLovingItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$MessageRulesResponseToJson(
  _MessageRulesResponse instance,
) => <String, dynamic>{
  'Loving': instance.loving,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_MessageRulesLovingItem _$MessageRulesLovingItemFromJson(
  Map<String, dynamic> json,
) => _MessageRulesLovingItem(
  result: const AsmxBoolConverter().fromJson(json['Result']),
  responseCode: (json['Response_Code'] as List<dynamic>?)
      ?.map((e) => MessageRuleItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MessageRulesLovingItemToJson(
  _MessageRulesLovingItem instance,
) => <String, dynamic>{
  'Result': const AsmxBoolConverter().toJson(instance.result),
  'Response_Code': instance.responseCode,
};

_MessageRuleItem _$MessageRuleItemFromJson(Map<String, dynamic> json) =>
    _MessageRuleItem(
      code: const AsmxStringConverter().fromJson(json['Code']),
      description: const AsmxStringConverter().fromJson(json['Description']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$MessageRuleItemToJson(_MessageRuleItem instance) =>
    <String, dynamic>{
      'Code': const AsmxStringConverter().toJson(instance.code),
      'Description': const AsmxStringConverter().toJson(instance.description),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };
