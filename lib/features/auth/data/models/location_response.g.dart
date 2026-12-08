// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LocationResponseData _$LocationResponseDataFromJson(
  Map<String, dynamic> json,
) => _LocationResponseData(
  loving:
      (json['Loving'] as List<dynamic>?)
          ?.map((e) => LovingItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$LocationResponseDataToJson(
  _LocationResponseData instance,
) => <String, dynamic>{'Loving': instance.loving};

_LovingItem _$LovingItemFromJson(Map<String, dynamic> json) => _LovingItem(
  locationName: const AsmxStringConverter().fromJson(json['Location_Name']),
  code: const AsmxStringConverter().fromJson(json['code']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$LovingItemToJson(
  _LovingItem instance,
) => <String, dynamic>{
  'Location_Name': const AsmxStringConverter().toJson(instance.locationName),
  'code': const AsmxStringConverter().toJson(instance.code),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
