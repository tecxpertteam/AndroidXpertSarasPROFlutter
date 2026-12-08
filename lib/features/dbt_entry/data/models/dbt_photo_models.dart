import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'dbt_photo_models.freezed.dart';
part 'dbt_photo_models.g.dart';

@freezed
abstract class ImageSuccessResponse with _$ImageSuccessResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ImageSuccessResponse({
    @JsonKey(name: 'result') String? result,
    @JsonKey(name: 'data') List<ImageResponseDataItem>? data,
  }) = _ImageSuccessResponse;

  factory ImageSuccessResponse.fromJson(Map<String, dynamic> json) =>
      _$ImageSuccessResponseFromJson(json);
}

@freezed
abstract class ImageResponseDataItem with _$ImageResponseDataItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ImageResponseDataItem({
    @JsonKey(name: 'Message') String? message,
    @JsonKey(name: 'Result') String? result,
  }) = _ImageResponseDataItem;

  factory ImageResponseDataItem.fromJson(Map<String, dynamic> json) =>
      _$ImageResponseDataItemFromJson(json);
}

@freezed
abstract class PostImageResponse with _$PostImageResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory PostImageResponse({
    @JsonKey(name: 'Loving') List<PostImageLovingItem>? loving,
  }) = _PostImageResponse;

  factory PostImageResponse.fromJson(Map<String, dynamic> json) =>
      _$PostImageResponseFromJson(json);
}

@freezed
abstract class PostImageLovingItem with _$PostImageLovingItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory PostImageLovingItem({
    @JsonKey(name: 'Error_Msg') String? errorMsg,
    @JsonKey(name: 'Result') String? result,
  }) = _PostImageLovingItem;

  factory PostImageLovingItem.fromJson(Map<String, dynamic> json) =>
      _$PostImageLovingItemFromJson(json);
}
