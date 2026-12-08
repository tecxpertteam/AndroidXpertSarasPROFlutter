import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'common_api_response.freezed.dart';
part 'common_api_response.g.dart';

@freezed
abstract class CommonApiResponse with _$CommonApiResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory CommonApiResponse({
    @JsonKey(name: 'GetFixedParameter')
    List<GetFixedParameterItem>? getFixedParameter,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _CommonApiResponse;

  factory CommonApiResponse.fromJson(Map<String, dynamic> json) =>
      _$CommonApiResponseFromJson(json);
}

@freezed
abstract class GetFixedParameterItem with _$GetFixedParameterItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory GetFixedParameterItem({
    @JsonKey(name: 'Description') String? description,
    @JsonKey(name: 'Specification') String? specification,
    @JsonKey(name: 'Result') String? result,
  }) = _GetFixedParameterItem;

  factory GetFixedParameterItem.fromJson(Map<String, dynamic> json) =>
      _$GetFixedParameterItemFromJson(json);
}
