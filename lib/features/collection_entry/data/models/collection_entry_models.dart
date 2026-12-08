import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'collection_entry_models.freezed.dart';
part 'collection_entry_models.g.dart';

@freezed
abstract class ShiftListResponse with _$ShiftListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ShiftListResponse({
    @JsonKey(name: 'VLCData') List<ShiftVlcItem>? vlcData,
  }) = _ShiftListResponse;

  factory ShiftListResponse.fromJson(Map<String, dynamic> json) =>
      _$ShiftListResponseFromJson(json);
}

@freezed
abstract class ShiftVlcItem with _$ShiftVlcItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ShiftVlcItem({
    @JsonKey(name: 'VLC_Code') String? vlcCode,
    @JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,
    @JsonKey(name: 'IShift') String? iShift,
    @JsonKey(name: 'VLC_Name') String? vlcName,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'Fat') String? fat,
    @JsonKey(name: 'Snf') String? snf,
    @JsonKey(name: 'Result') String? result,
  }) = _ShiftVlcItem;

  factory ShiftVlcItem.fromJson(Map<String, dynamic> json) =>
      _$ShiftVlcItemFromJson(json);
}

/// Native `VlcListOtherResponse` / `GetVLCListOfOthersBMC`.
@freezed
abstract class VlcListOtherResponse with _$VlcListOtherResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory VlcListOtherResponse({
    @JsonKey(name: 'VLCData') List<VlcListOtherItem>? vlcData,
  }) = _VlcListOtherResponse;

  factory VlcListOtherResponse.fromJson(Map<String, dynamic> json) =>
      _$VlcListOtherResponseFromJson(json);
}

@freezed
abstract class VlcListOtherItem with _$VlcListOtherItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory VlcListOtherItem({
    @JsonKey(name: 'VLC_Code') String? vlcCode,
    @JsonKey(name: 'VSP_Code') String? vspCode,
    @JsonKey(name: 'MCC_NAME') String? mccName,
    @JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,
    @JsonKey(name: 'VSP_Name') String? vspName,
    @JsonKey(name: 'MCC') String? mcc,
    @JsonKey(name: 'VLC_Name') String? vlcName,
    @JsonKey(name: 'Result') String? result,
  }) = _VlcListOtherItem;

  factory VlcListOtherItem.fromJson(Map<String, dynamic> json) =>
      _$VlcListOtherItemFromJson(json);
}

/// Result from DCS other-list picker (`DCSListActivity`).
class DcsOtherPickResult {
  const DcsOtherPickResult({
    required this.vlcCode,
    required this.vlcCodeUploader,
    required this.vlcName,
  });

  final String vlcCode;
  final String vlcCodeUploader;
  final String vlcName;
}

@freezed
abstract class DcsMobileGetResponse with _$DcsMobileGetResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsMobileGetResponse({
    @JsonKey(name: 'Loving') List<DcsMobileLoving>? loving,
  }) = _DcsMobileGetResponse;

  factory DcsMobileGetResponse.fromJson(Map<String, dynamic> json) =>
      _$DcsMobileGetResponseFromJson(json);
}

@freezed
abstract class DcsMobileLoving with _$DcsMobileLoving {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsMobileLoving({
    @JsonKey(name: 'Result') bool? result,
    @JsonKey(name: 'Response_DCS') List<DcsMobileRow>? responseDcs,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _DcsMobileLoving;

  factory DcsMobileLoving.fromJson(Map<String, dynamic> json) =>
      _$DcsMobileLovingFromJson(json);
}

@freezed
abstract class DcsMobileRow with _$DcsMobileRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsMobileRow({
    @JsonKey(name: 'IShift') String? iShift,
    @JsonKey(name: 'VLC_Code') String? vlcCode,
    @JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,
    @JsonKey(name: 'VLC_Name') String? vlcName,
    @JsonKey(name: 'Qty') dynamic qty,
    @JsonKey(name: 'FAT') dynamic fat,
    @JsonKey(name: 'SNF') dynamic snf,
  }) = _DcsMobileRow;

  factory DcsMobileRow.fromJson(Map<String, dynamic> json) =>
      _$DcsMobileRowFromJson(json);
}

@freezed
abstract class DcsMobileSaveResponse with _$DcsMobileSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsMobileSaveResponse({
    @JsonKey(name: 'Loving') List<DcsMobileSaveLoving>? loving,
  }) = _DcsMobileSaveResponse;

  factory DcsMobileSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$DcsMobileSaveResponseFromJson(json);
}

@freezed
abstract class DcsMobileSaveLoving with _$DcsMobileSaveLoving {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsMobileSaveLoving({
    @JsonKey(name: 'Result') bool? result,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _DcsMobileSaveLoving;

  factory DcsMobileSaveLoving.fromJson(Map<String, dynamic> json) =>
      _$DcsMobileSaveLovingFromJson(json);
}

@freezed
abstract class BmcDcsFixedParamResponse with _$BmcDcsFixedParamResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcDcsFixedParamResponse({
    @JsonKey(name: 'GetFixedParameterBMCDCS') List<BmcDcsFixedParamItem>? items,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _BmcDcsFixedParamResponse;

  factory BmcDcsFixedParamResponse.fromJson(Map<String, dynamic> json) =>
      _$BmcDcsFixedParamResponseFromJson(json);
}

@freezed
abstract class BmcDcsFixedParamItem with _$BmcDcsFixedParamItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcDcsFixedParamItem({
    @JsonKey(name: 'Type') String? type,
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Description') String? description,
    @JsonKey(name: 'Result') String? result,
  }) = _BmcDcsFixedParamItem;

  factory BmcDcsFixedParamItem.fromJson(Map<String, dynamic> json) =>
      _$BmcDcsFixedParamItemFromJson(json);
}

@freezed
abstract class ServerDateTimeResponse with _$ServerDateTimeResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ServerDateTimeResponse({
    @JsonKey(name: 'Loving') List<ServerDateLoving>? loving,
  }) = _ServerDateTimeResponse;

  factory ServerDateTimeResponse.fromJson(Map<String, dynamic> json) =>
      _$ServerDateTimeResponseFromJson(json);
}

@freezed
abstract class ServerDateLoving with _$ServerDateLoving {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ServerDateLoving({
    @JsonKey(name: 'Response_Date') String? responseDate,
    @JsonKey(name: 'Result') String? result,
  }) = _ServerDateLoving;

  factory ServerDateLoving.fromJson(Map<String, dynamic> json) =>
      _$ServerDateLovingFromJson(json);
}

@freezed
abstract class BmcBulkRouteResponse with _$BmcBulkRouteResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcBulkRouteResponse({
    @JsonKey(name: 'MilkcollectionBMCGetBulkRoute') List<BmcRouteItem>? routes,
    @JsonKey(name: 'Error') String? error,
  }) = _BmcBulkRouteResponse;

  factory BmcBulkRouteResponse.fromJson(Map<String, dynamic> json) =>
      _$BmcBulkRouteResponseFromJson(json);
}

@freezed
abstract class BmcRouteItem with _$BmcRouteItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcRouteItem({
    @JsonKey(name: 'Code') String? code,
    @JsonKey(name: 'Name') String? name,
    @JsonKey(name: 'TANKER_NAME') String? tankerName,
    @JsonKey(name: 'Result') String? result,
  }) = _BmcRouteItem;

  factory BmcRouteItem.fromJson(Map<String, dynamic> json) =>
      _$BmcRouteItemFromJson(json);
}

@freezed
abstract class BmcSaveResponse with _$BmcSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcSaveResponse({
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Error') String? error,
  }) = _BmcSaveResponse;

  factory BmcSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$BmcSaveResponseFromJson(json);
}

/// Native `TankerDetailResponse` / `GetAllTankerList`.
@freezed
abstract class TankerListResponse with _$TankerListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TankerListResponse({
    @JsonKey(name: 'TankerNumber') List<TankerListItem>? tankers,
  }) = _TankerListResponse;

  factory TankerListResponse.fromJson(Map<String, dynamic> json) =>
      _$TankerListResponseFromJson(json);
}

@freezed
abstract class TankerListItem with _$TankerListItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TankerListItem({
    @JsonKey(name: 'Tanker_No') String? tankerNo,
    @JsonKey(name: 'Result') String? result,
  }) = _TankerListItem;

  factory TankerListItem.fromJson(Map<String, dynamic> json) =>
      _$TankerListItemFromJson(json);
}

@freezed
abstract class BmcSiloDetailResponse with _$BmcSiloDetailResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcSiloDetailResponse({
    @JsonKey(name: 'GetBMCSiloDetail') List<BmcSiloDetailItem>? items,
  }) = _BmcSiloDetailResponse;

  factory BmcSiloDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$BmcSiloDetailResponseFromJson(json);
}

@freezed
abstract class BmcSiloDetailItem with _$BmcSiloDetailItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcSiloDetailItem({
    @JsonKey(name: 'Silo_Area') String? siloArea,
    @JsonKey(name: 'Gaze_Reading_Code') String? gazeReadingCode,
    @JsonKey(name: 'Silo_Desc') String? siloDesc,
    @JsonKey(name: 'Result') String? result,
  }) = _BmcSiloDetailItem;

  factory BmcSiloDetailItem.fromJson(Map<String, dynamic> json) =>
      _$BmcSiloDetailItemFromJson(json);
}

/// UI helper for silo spinner (label + codes).
class BmcSiloOption {
  const BmcSiloOption({
    required this.label,
    required this.siloCapacity,
    required this.gazeReadingCode,
  });

  final String label;
  final String siloCapacity;
  final String gazeReadingCode;
}

@freezed
abstract class BmcSiloQtyFromGazeResponse with _$BmcSiloQtyFromGazeResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcSiloQtyFromGazeResponse({
    @JsonKey(name: 'GetBMCSiloQtyFromGaze') List<BmcSiloQtyFromGazeItem>? items,
  }) = _BmcSiloQtyFromGazeResponse;

  factory BmcSiloQtyFromGazeResponse.fromJson(Map<String, dynamic> json) =>
      _$BmcSiloQtyFromGazeResponseFromJson(json);
}

@freezed
abstract class BmcSiloQtyFromGazeItem with _$BmcSiloQtyFromGazeItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcSiloQtyFromGazeItem({
    @JsonKey(name: 'Value') String? value,
    @JsonKey(name: 'Result') String? result,
  }) = _BmcSiloQtyFromGazeItem;

  factory BmcSiloQtyFromGazeItem.fromJson(Map<String, dynamic> json) =>
      _$BmcSiloQtyFromGazeItemFromJson(json);
}

@freezed
abstract class BmcDcsSaveResponse with _$BmcDcsSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcDcsSaveResponse({
    @JsonKey(name: 'Loving') List<BmcDcsSaveLoving>? loving,
  }) = _BmcDcsSaveResponse;

  factory BmcDcsSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$BmcDcsSaveResponseFromJson(json);
}

@freezed
abstract class BmcDcsSaveLoving with _$BmcDcsSaveLoving {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcDcsSaveLoving({
    @JsonKey(name: 'Response_Code') List<BmcDcsSaveHeader>? responseCode,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
    @JsonKey(name: 'Result') bool? result,
  }) = _BmcDcsSaveLoving;

  factory BmcDcsSaveLoving.fromJson(Map<String, dynamic> json) =>
      _$BmcDcsSaveLovingFromJson(json);
}

@freezed
abstract class BmcDcsSaveHeader with _$BmcDcsSaveHeader {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcDcsSaveHeader({
    @JsonKey(name: 'PK_ID') String? pkId,
    @JsonKey(name: 'Status') String? status,
    @JsonKey(name: 'Result') String? result,
  }) = _BmcDcsSaveHeader;

  factory BmcDcsSaveHeader.fromJson(Map<String, dynamic> json) =>
      _$BmcDcsSaveHeaderFromJson(json);
}

@freezed
abstract class BmcDcsPostResponse with _$BmcDcsPostResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcDcsPostResponse({
    @JsonKey(name: 'Loving') List<BmcDcsPostLoving>? loving,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'Error') String? error,
  }) = _BmcDcsPostResponse;

  factory BmcDcsPostResponse.fromJson(Map<String, dynamic> json) =>
      _$BmcDcsPostResponseFromJson(json);
}

@freezed
abstract class BmcDcsPostLoving with _$BmcDcsPostLoving {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcDcsPostLoving({
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'Response_Code') String? responseCode,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _BmcDcsPostLoving;

  factory BmcDcsPostLoving.fromJson(Map<String, dynamic> json) =>
      _$BmcDcsPostLovingFromJson(json);
}

@freezed
abstract class BmcGetDataResponse with _$BmcGetDataResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcGetDataResponse({
    @JsonKey(name: 'Loving') List<BmcGetLoving>? loving,
  }) = _BmcGetDataResponse;

  factory BmcGetDataResponse.fromJson(Map<String, dynamic> json) =>
      _$BmcGetDataResponseFromJson(json);
}

@freezed
abstract class BmcGetLoving with _$BmcGetLoving {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcGetLoving({
    @JsonKey(name: 'Response_Code') List<BmcTripRow>? responseCode,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _BmcGetLoving;

  factory BmcGetLoving.fromJson(Map<String, dynamic> json) =>
      _$BmcGetLovingFromJson(json);
}

@freezed
abstract class BmcTripRow with _$BmcTripRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BmcTripRow({
    @JsonKey(name: 'PK_Id') String? pkId,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'FATKG') String? fatKg,
    @JsonKey(name: 'SNFKG') String? snfKg,
    @JsonKey(name: 'FAT') String? fat,
    @JsonKey(name: 'SNF') String? snf,
    @JsonKey(name: 'Temp') String? temp,
    @JsonKey(name: 'Vehicle_No') String? vehicleNo,
  }) = _BmcTripRow;

  factory BmcTripRow.fromJson(Map<String, dynamic> json) =>
      _$BmcTripRowFromJson(json);
}

/// Editable row for DCS collection list (mutable UI state).
class DcsEntryRow {
  DcsEntryRow({
    required this.vlcCode,
    required this.vlcCodeUploader,
    required this.iShift,
    required this.vlcName,
    this.qty = '',
    this.fat = '',
    this.snf = '',
  });

  final String vlcCode;
  final String vlcCodeUploader;
  final String iShift;
  final String vlcName;
  String qty;
  String fat;
  String snf;

  String get shiftLabel {
    final s = iShift.toUpperCase();
    if (s == 'M') return 'Morning';
    if (s == 'E') return 'Evening';
    return iShift;
  }
}
