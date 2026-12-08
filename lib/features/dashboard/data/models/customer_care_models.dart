import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'customer_care_models.freezed.dart';
part 'customer_care_models.g.dart';

@freezed
abstract class CustomerCareResponse with _$CustomerCareResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory CustomerCareResponse({
    @JsonKey(name: 'MPData') List<CustomerCareItem>? items,
  }) = _CustomerCareResponse;

  factory CustomerCareResponse.fromJson(Map<String, dynamic> json) =>
      _$CustomerCareResponseFromJson(json);
}

@freezed
abstract class CustomerCareItem with _$CustomerCareItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory CustomerCareItem({
    @JsonKey(name: 'CustomerCareNo1') String? number1,
    @JsonKey(name: 'CustomerCareNo2') String? number2,
    @JsonKey(name: 'CustomerCarePerson1') String? person1,
    @JsonKey(name: 'CustomerCarePerson2') String? person2,
    @JsonKey(name: 'Result') String? result,
  }) = _CustomerCareItem;

  factory CustomerCareItem.fromJson(Map<String, dynamic> json) =>
      _$CustomerCareItemFromJson(json);
}
