import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'transporter_bmc_report_models.freezed.dart';
part 'transporter_bmc_report_models.g.dart';

@freezed
abstract class TransporterRouteResponse with _$TransporterRouteResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TransporterRouteResponse({
    @JsonKey(name: 'MilkcollectionBMCGetBulkRoute')
    List<TransporterRouteItem>? routes,
  }) = _TransporterRouteResponse;

  factory TransporterRouteResponse.fromJson(Map<String, dynamic> json) =>
      _$TransporterRouteResponseFromJson(json);
}

@freezed
abstract class TransporterRouteItem with _$TransporterRouteItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TransporterRouteItem({
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'Result') String? result,
  }) = _TransporterRouteItem;

  factory TransporterRouteItem.fromJson(Map<String, dynamic> json) =>
      _$TransporterRouteItemFromJson(json);
}

@freezed
abstract class TransporterTripResponse with _$TransporterTripResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TransporterTripResponse({
    @JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip')
    List<TransporterTripRow>? rows,
  }) = _TransporterTripResponse;

  factory TransporterTripResponse.fromJson(Map<String, dynamic> json) =>
      _$TransporterTripResponseFromJson(json);
}

@freezed
abstract class TransporterTripRow with _$TransporterTripRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TransporterTripRow({
    @JsonKey(name: 'Route_Code') String? routeCode,
    @JsonKey(name: 'Arrive_Time') String? arriveTime,
    @JsonKey(name: 'Gaze_Reading') String? gazeReading,
    @JsonKey(name: 'Mcc_Code_VLC_Uploader') String? mccCodeUploader,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'ROUTE_NAME') String? routeName,
    @JsonKey(name: 'Dispatch_Time') String? dispatchTime,
    @JsonKey(name: 'Vehicle_No') String? vehicleNo,
    @JsonKey(name: 'IDate') String? date,
    @JsonKey(name: 'MCC_NAME') String? mccName,
    @JsonKey(name: 'Temp') String? temp,
    @JsonKey(name: 'Trip_No') String? tripNo,
    @JsonKey(name: 'MCC_Code') String? mccCode,
    @JsonKey(name: 'SNO') String? sno,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'Sample_No') String? sampleNo,
    @JsonKey(name: 'Last_BMC_Seal_No') String? lastBmcSealNo,
  }) = _TransporterTripRow;

  factory TransporterTripRow.fromJson(Map<String, dynamic> json) =>
      _$TransporterTripRowFromJson(json);
}
