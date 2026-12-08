import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'bmc_truck_sheet_models.freezed.dart';
part 'bmc_truck_sheet_models.g.dart';

@freezed
abstract class BmcTruckSheetResponse with _$BmcTruckSheetResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcTruckSheetResponse({
    @JsonKey(name: 'Loving') List<BmcTruckSheetLoving>? loving,
  }) = _BmcTruckSheetResponse;

  factory BmcTruckSheetResponse.fromJson(Map<String, dynamic> json) =>
      _$BmcTruckSheetResponseFromJson(json);
}

@freezed
abstract class BmcTruckSheetLoving with _$BmcTruckSheetLoving {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcTruckSheetLoving({
    @JsonKey(name: 'Response_Code') List<BmcTruckHeader>? responseCode,
    @JsonKey(name: 'Response_Trip') List<BmcTruckTrip>? responseTrip,
    @JsonKey(name: 'Response_DCS') List<BmcTruckDcs>? responseDcs,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _BmcTruckSheetLoving;

  factory BmcTruckSheetLoving.fromJson(Map<String, dynamic> json) =>
      _$BmcTruckSheetLovingFromJson(json);
}

@freezed
abstract class BmcTruckHeader with _$BmcTruckHeader {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcTruckHeader({
    @JsonKey(name: 'Arrive_Time') String? arriveTime,
    @JsonKey(name: 'Dispatch_Time') String? dispatchTime,
    @JsonKey(name: 'Truck_Sheet_SNo') String? truckSheetSNo,
    @JsonKey(name: 'MCC_Code') String? mccCode,
    @JsonKey(name: 'PK_ID') String? pkId,
    @JsonKey(name: 'Last_BMC_Seal_No') String? lastBmcSealNo,
    @JsonKey(name: 'Last_BMC') String? lastBmc,
    @JsonKey(name: 'Partial_Dispatch') String? partialDispatch,
    @JsonKey(name: 'Milk_Not_Picked') String? milkNotPicked,
    @JsonKey(name: 'No_Cluster_DCS') String? noClusterDcs,
    @JsonKey(name: 'Status') String? status,
    @JsonKey(name: 'DriverName') String? driverName,
    @JsonKey(name: 'Own_BMC_Qty') String? ownBmcQty,
    @JsonKey(name: 'Own_BMC_FAT') String? ownBmcFat,
    @JsonKey(name: 'Own_BMC_SNF') String? ownBmcSnf,
    @JsonKey(name: 'Own_BMC_Loose_Sale_Qty') String? ownBmcLooseSaleQty,
    @JsonKey(name: 'Own_BMC_Loose_Sale_FAT') String? ownBmcLooseSaleFat,
    @JsonKey(name: 'Own_BMC_Loose_Sale_SNF') String? ownBmcLooseSaleSnf,
    @JsonKey(name: 'Own_BMC_Qty_E') String? ownBmcQtyE,
    @JsonKey(name: 'Own_BMC_FAT_E') String? ownBmcFatE,
    @JsonKey(name: 'Own_BMC_SNF_E') String? ownBmcSnfE,
    @JsonKey(name: 'Own_BMC_Loose_Sale_Qty_E') String? ownBmcLooseSaleQtyE,
    @JsonKey(name: 'Own_BMC_Loose_Sale_FAT_E') String? ownBmcLooseSaleFatE,
    @JsonKey(name: 'Own_BMC_Loose_Sale_SNF_E') String? ownBmcLooseSaleSnfE,
    @JsonKey(name: 'Remarks') String? remarks,
    @JsonKey(name: 'Result') String? result,
  }) = _BmcTruckHeader;

  factory BmcTruckHeader.fromJson(Map<String, dynamic> json) =>
      _$BmcTruckHeaderFromJson(json);
}

@freezed
abstract class BmcTruckTrip with _$BmcTruckTrip {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcTruckTrip({
    @JsonKey(name: 'Vehicle_No') String? vehicleNo,
    @JsonKey(name: 'Route_Code') String? routeCode,
    @JsonKey(name: 'Sample_No') String? sampleNo,
    @JsonKey(name: 'SampleReceiveNo') String? sampleReceiveNo,
    @JsonKey(name: 'Temp') String? temp,
    @JsonKey(name: 'Trip_No') String? tripNo,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'FAT') String? fat,
    @JsonKey(name: 'SNF') String? snf,
    @JsonKey(name: 'Gaze_Reading') String? gazeReading,
    @JsonKey(name: 'Gaze_Reading_Code') String? gazeReadingCode,
    @JsonKey(name: 'Silo_Capacity') String? siloCapacity,
    @JsonKey(name: 'Result') String? result,
  }) = _BmcTruckTrip;

  factory BmcTruckTrip.fromJson(Map<String, dynamic> json) =>
      _$BmcTruckTripFromJson(json);
}

@freezed
abstract class BmcTruckDcs with _$BmcTruckDcs {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcTruckDcs({
    @JsonKey(name: 'VLC_Code') String? vlcCode,
    @JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,
    @JsonKey(name: 'VLC_Name') String? vlcName,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'FAT') String? fat,
    @JsonKey(name: 'SNF') String? snf,
    @JsonKey(name: 'IShift') String? shift,
    @JsonKey(name: 'Against_DCS_Mobile_PK_ID') String? againstDcsMobilePkId,
    @JsonKey(name: 'Result') String? result,
  }) = _BmcTruckDcs;

  factory BmcTruckDcs.fromJson(Map<String, dynamic> json) =>
      _$BmcTruckDcsFromJson(json);
}

/// Parsed report payload for UI/export.
class BmcTruckSheetData {
  const BmcTruckSheetData({
    this.header,
    this.trips = const [],
    this.dcsRows = const [],
  });

  final BmcTruckHeader? header;
  final List<BmcTruckTrip> trips;
  final List<BmcTruckDcs> dcsRows;

  bool get isEmpty => header == null && trips.isEmpty && dcsRows.isEmpty;
}
