import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'track_tanker_models.freezed.dart';
part 'track_tanker_models.g.dart';

@freezed
abstract class TrackTankerLocationResponse with _$TrackTankerLocationResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TrackTankerLocationResponse({
    @JsonKey(name: 'result') String? result,
    @JsonKey(name: 'GetTankerLocation') List<TrackTankerLocationItem>? points,
  }) = _TrackTankerLocationResponse;

  factory TrackTankerLocationResponse.fromJson(Map<String, dynamic> json) =>
      _$TrackTankerLocationResponseFromJson(json);
}

@freezed
abstract class TrackTankerLocationItem with _$TrackTankerLocationItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TrackTankerLocationItem({
    @JsonKey(name: 'Latitude') double? latitude,
    @JsonKey(name: 'Longitude') double? longitude,
    @JsonKey(name: 'Ignition') bool? ignition,
    @JsonKey(name: 'VehicleStatus') String? vehicleStatus,
    @JsonKey(name: 'Direction') int? direction,
    @JsonKey(name: 'Result') String? result,
  }) = _TrackTankerLocationItem;

  factory TrackTankerLocationItem.fromJson(Map<String, dynamic> json) =>
      _$TrackTankerLocationItemFromJson(json);
}
