import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'location_response.freezed.dart';
part 'location_response.g.dart';

@freezed
abstract class LocationResponseData with _$LocationResponseData {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory LocationResponseData({
    @JsonKey(name: 'Loving') @Default([]) List<LovingItem> loving,
  }) = _LocationResponseData;

  factory LocationResponseData.fromJson(Map<String, dynamic> json) =>
      _$LocationResponseDataFromJson(json);
}

@freezed
abstract class LovingItem with _$LovingItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory LovingItem({
    @JsonKey(name: 'Location_Name') String? locationName,
    @JsonKey(name: 'code') String? code,
    @JsonKey(name: 'Result') String? result,
  }) = _LovingItem;

  factory LovingItem.fromJson(Map<String, dynamic> json) =>
      _$LovingItemFromJson(json);
}
