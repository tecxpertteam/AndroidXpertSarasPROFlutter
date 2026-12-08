// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_tanker_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrackTankerLocationResponse _$TrackTankerLocationResponseFromJson(
  Map<String, dynamic> json,
) => _TrackTankerLocationResponse(
  result: const AsmxStringConverter().fromJson(json['result']),
  points: (json['GetTankerLocation'] as List<dynamic>?)
      ?.map((e) => TrackTankerLocationItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TrackTankerLocationResponseToJson(
  _TrackTankerLocationResponse instance,
) => <String, dynamic>{
  'result': const AsmxStringConverter().toJson(instance.result),
  'GetTankerLocation': instance.points,
};

_TrackTankerLocationItem _$TrackTankerLocationItemFromJson(
  Map<String, dynamic> json,
) => _TrackTankerLocationItem(
  latitude: const AsmxDoubleConverter().fromJson(json['Latitude']),
  longitude: const AsmxDoubleConverter().fromJson(json['Longitude']),
  ignition: const AsmxBoolConverter().fromJson(json['Ignition']),
  vehicleStatus: const AsmxStringConverter().fromJson(json['VehicleStatus']),
  direction: const AsmxIntConverter().fromJson(json['Direction']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$TrackTankerLocationItemToJson(
  _TrackTankerLocationItem instance,
) => <String, dynamic>{
  'Latitude': const AsmxDoubleConverter().toJson(instance.latitude),
  'Longitude': const AsmxDoubleConverter().toJson(instance.longitude),
  'Ignition': const AsmxBoolConverter().toJson(instance.ignition),
  'VehicleStatus': const AsmxStringConverter().toJson(instance.vehicleStatus),
  'Direction': const AsmxIntConverter().toJson(instance.direction),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
