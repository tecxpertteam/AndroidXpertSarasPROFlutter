// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_care_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerCareResponse _$CustomerCareResponseFromJson(
  Map<String, dynamic> json,
) => _CustomerCareResponse(
  items: (json['MPData'] as List<dynamic>?)
      ?.map((e) => CustomerCareItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CustomerCareResponseToJson(
  _CustomerCareResponse instance,
) => <String, dynamic>{'MPData': instance.items};

_CustomerCareItem _$CustomerCareItemFromJson(
  Map<String, dynamic> json,
) => _CustomerCareItem(
  number1: const AsmxStringConverter().fromJson(json['CustomerCareNo1']),
  number2: const AsmxStringConverter().fromJson(json['CustomerCareNo2']),
  person1: const AsmxStringConverter().fromJson(json['CustomerCarePerson1']),
  person2: const AsmxStringConverter().fromJson(json['CustomerCarePerson2']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$CustomerCareItemToJson(
  _CustomerCareItem instance,
) => <String, dynamic>{
  'CustomerCareNo1': const AsmxStringConverter().toJson(instance.number1),
  'CustomerCareNo2': const AsmxStringConverter().toJson(instance.number2),
  'CustomerCarePerson1': const AsmxStringConverter().toJson(instance.person1),
  'CustomerCarePerson2': const AsmxStringConverter().toJson(instance.person2),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
