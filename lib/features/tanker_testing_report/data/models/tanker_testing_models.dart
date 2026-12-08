import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'tanker_testing_models.freezed.dart';
part 'tanker_testing_models.g.dart';

@freezed
abstract class TankerTestingResponse with _$TankerTestingResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TankerTestingResponse({
    @JsonKey(name: 'GetTankerDetail') List<TankerTestingRow>? rows,
    @JsonKey(name: 'Error') String? error,
  }) = _TankerTestingResponse;

  factory TankerTestingResponse.fromJson(Map<String, dynamic> json) =>
      _$TankerTestingResponseFromJson(json);
}

@freezed
abstract class TankerTestingRow with _$TankerTestingRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TankerTestingRow({
    @JsonKey(name: 'Tanker_No') String? tankerNo,
    @JsonKey(name: 'Trip_No') String? tripNo,
    @JsonKey(name: 'Route_Code') String? routeCode,
    @JsonKey(name: 'ROUTE_NAME') String? routeName,
    @JsonKey(name: 'Flushing') String? flushing,
    @JsonKey(name: 'FAT%') String? fat,
    @JsonKey(name: 'P&L FAT KG') String? fatKg,
    @JsonKey(name: 'SNF%') String? snf,
    @JsonKey(name: 'P&L SNF KG') String? snfKg,
    @JsonKey(name: 'Temp') String? temp,
    @JsonKey(name: 'RetestingFAT%') String? retestingFat,
    @JsonKey(name: 'RetestingSNF%') String? retestingSnf,
    @JsonKey(name: 'DocumentDate') String? documentDate,
    @JsonKey(name: 'Result') String? result,
  }) = _TankerTestingRow;

  factory TankerTestingRow.fromJson(Map<String, dynamic> json) =>
      _$TankerTestingRowFromJson(json);
}
