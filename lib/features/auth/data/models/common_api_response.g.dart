// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'common_api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommonApiResponse _$CommonApiResponseFromJson(Map<String, dynamic> json) =>
    _CommonApiResponse(
      getFixedParameter: (json['GetFixedParameter'] as List<dynamic>?)
          ?.map(
            (e) => GetFixedParameterItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
    );

Map<String, dynamic> _$CommonApiResponseToJson(_CommonApiResponse instance) =>
    <String, dynamic>{
      'GetFixedParameter': instance.getFixedParameter,
      'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
    };

_GetFixedParameterItem _$GetFixedParameterItemFromJson(
  Map<String, dynamic> json,
) => _GetFixedParameterItem(
  description: const AsmxStringConverter().fromJson(json['Description']),
  specification: const AsmxStringConverter().fromJson(json['Specification']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$GetFixedParameterItemToJson(
  _GetFixedParameterItem instance,
) => <String, dynamic>{
  'Description': const AsmxStringConverter().toJson(instance.description),
  'Specification': const AsmxStringConverter().toJson(instance.specification),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
