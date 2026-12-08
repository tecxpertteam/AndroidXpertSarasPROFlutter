import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'success_response.freezed.dart';
part 'success_response.g.dart';

@freezed
abstract class SuccessResponse with _$SuccessResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory SuccessResponse({
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Error') String? error,
    @JsonKey(name: 'Loving') List<SuccessLovingItem>? loving,
  }) = _SuccessResponse;

  factory SuccessResponse.fromJson(Map<String, dynamic> json) =>
      _$SuccessResponseFromJson(json);
}

@freezed
abstract class SuccessLovingItem with _$SuccessLovingItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory SuccessLovingItem({
    @JsonKey(name: 'Response_Code') String? responseCode,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _SuccessLovingItem;

  factory SuccessLovingItem.fromJson(Map<String, dynamic> json) =>
      _$SuccessLovingItemFromJson(json);
}
