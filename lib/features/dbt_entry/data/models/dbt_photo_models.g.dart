// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbt_photo_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImageSuccessResponse _$ImageSuccessResponseFromJson(
  Map<String, dynamic> json,
) => _ImageSuccessResponse(
  result: const AsmxStringConverter().fromJson(json['result']),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => ImageResponseDataItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ImageSuccessResponseToJson(
  _ImageSuccessResponse instance,
) => <String, dynamic>{
  'result': const AsmxStringConverter().toJson(instance.result),
  'data': instance.data,
};

_ImageResponseDataItem _$ImageResponseDataItemFromJson(
  Map<String, dynamic> json,
) => _ImageResponseDataItem(
  message: const AsmxStringConverter().fromJson(json['Message']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$ImageResponseDataItemToJson(
  _ImageResponseDataItem instance,
) => <String, dynamic>{
  'Message': const AsmxStringConverter().toJson(instance.message),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_PostImageResponse _$PostImageResponseFromJson(Map<String, dynamic> json) =>
    _PostImageResponse(
      loving: (json['Loving'] as List<dynamic>?)
          ?.map((e) => PostImageLovingItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PostImageResponseToJson(_PostImageResponse instance) =>
    <String, dynamic>{'Loving': instance.loving};

_PostImageLovingItem _$PostImageLovingItemFromJson(Map<String, dynamic> json) =>
    _PostImageLovingItem(
      errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$PostImageLovingItemToJson(
  _PostImageLovingItem instance,
) => <String, dynamic>{
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
