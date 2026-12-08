// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'success_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SuccessResponse _$SuccessResponseFromJson(Map<String, dynamic> json) =>
    _SuccessResponse(
      response: const AsmxStringConverter().fromJson(json['Response']),
      error: const AsmxStringConverter().fromJson(json['Error']),
      loving: (json['Loving'] as List<dynamic>?)
          ?.map((e) => SuccessLovingItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SuccessResponseToJson(_SuccessResponse instance) =>
    <String, dynamic>{
      'Response': const AsmxStringConverter().toJson(instance.response),
      'Error': const AsmxStringConverter().toJson(instance.error),
      'Loving': instance.loving,
    };

_SuccessLovingItem _$SuccessLovingItemFromJson(Map<String, dynamic> json) =>
    _SuccessLovingItem(
      responseCode: const AsmxStringConverter().fromJson(json['Response_Code']),
      result: const AsmxStringConverter().fromJson(json['Result']),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$SuccessLovingItemToJson(
  _SuccessLovingItem instance,
) => <String, dynamic>{
  'Response_Code': const AsmxStringConverter().toJson(instance.responseCode),
  'Result': const AsmxStringConverter().toJson(instance.result),
  'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
};
