import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'dcs_bmc_register_models.freezed.dart';
part 'dcs_bmc_register_models.g.dart';

enum DcsBmcReportType { dcs, dispatch, qcReport, ownBmcFatSnf }

extension DcsBmcReportTypeX on DcsBmcReportType {
  String get label => switch (this) {
    DcsBmcReportType.dcs => 'DCS',
    DcsBmcReportType.dispatch => 'DISPATCH',
    DcsBmcReportType.qcReport => 'QC Report',
    DcsBmcReportType.ownBmcFatSnf => 'Own BMC FAT/SNF',
  };
}

@freezed
abstract class DcsRegisterResponse with _$DcsRegisterResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsRegisterResponse({
    @JsonKey(name: 'MilkcollectionBMCDCSGetRegisterDCS')
    List<DcsRegisterRow>? rows,
    @JsonKey(name: 'Error') String? error,
  }) = _DcsRegisterResponse;

  factory DcsRegisterResponse.fromJson(Map<String, dynamic> json) =>
      _$DcsRegisterResponseFromJson(json);
}

@freezed
abstract class DcsRegisterRow with _$DcsRegisterRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DcsRegisterRow({
    @JsonKey(name: 'SNO') String? sno,
    @JsonKey(name: 'IDate') String? date,
    @JsonKey(name: 'IShift') String? shift,
    @JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'FAT') String? fat,
    @JsonKey(name: 'SNF') String? snf,
    @JsonKey(name: 'FATKG') String? fatKg,
    @JsonKey(name: 'SNFKG') String? snfKg,
    @JsonKey(name: 'DCSName/TankerNo') String? dcsNameTankerNo,
    @JsonKey(name: 'Result') String? result,
  }) = _DcsRegisterRow;

  factory DcsRegisterRow.fromJson(Map<String, dynamic> json) =>
      _$DcsRegisterRowFromJson(json);
}

@freezed
abstract class TripRegisterResponse with _$TripRegisterResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TripRegisterResponse({
    @JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip')
    List<TripRegisterRow>? rows,
    @JsonKey(name: 'Error') String? error,
  }) = _TripRegisterResponse;

  factory TripRegisterResponse.fromJson(Map<String, dynamic> json) =>
      _$TripRegisterResponseFromJson(json);
}

@freezed
abstract class TripRegisterRow with _$TripRegisterRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory TripRegisterRow({
    @JsonKey(name: 'SNO') String? sno,
    @JsonKey(name: 'IDate') String? date,
    @JsonKey(name: 'ROUTE_NAME') String? routeName,
    @JsonKey(name: 'Vehicle_No') String? vehicleNo,
    @JsonKey(name: 'Trip_No') String? tripNo,
    @JsonKey(name: 'Sample_No') String? sampleNo,
    @JsonKey(name: 'Gaze_Reading') String? gazeReading,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'Temp') String? temp,
    @JsonKey(name: 'FAT') String? fat,
    @JsonKey(name: 'SNF') String? snf,
    @JsonKey(name: 'FATKG') String? fatKg,
    @JsonKey(name: 'Result') String? result,
  }) = _TripRegisterRow;

  factory TripRegisterRow.fromJson(Map<String, dynamic> json) =>
      _$TripRegisterRowFromJson(json);
}

@freezed
abstract class RetestingResponse with _$RetestingResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory RetestingResponse({
    @JsonKey(name: 'MilkcollectionBMCDCSGetRetestingReport')
    List<RetestingRow>? rows,
  }) = _RetestingResponse;

  factory RetestingResponse.fromJson(Map<String, dynamic> json) =>
      _$RetestingResponseFromJson(json);
}

@freezed
abstract class RetestingRow with _$RetestingRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory RetestingRow({
    @JsonKey(name: 'Document_Date') String? documentDate,
    @JsonKey(name: 'Tanker_No') String? tankerNo,
    @JsonKey(name: 'Sample_No') String? sampleNo,
    @JsonKey(name: 'Original_FAT') String? originalFat,
    @JsonKey(name: 'Original_SNF') String? originalSnf,
    @JsonKey(name: 'Retesting_FAT') String? retestingFat,
    @JsonKey(name: 'Retesting_SNF') String? retestingSnf,
    @JsonKey(name: 'Retesting_CLR') String? retestingClr,
    @JsonKey(name: 'Result') String? result,
  }) = _RetestingRow;

  factory RetestingRow.fromJson(Map<String, dynamic> json) =>
      _$RetestingRowFromJson(json);
}

@freezed
abstract class OwnBmcFatSnfResponse with _$OwnBmcFatSnfResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory OwnBmcFatSnfResponse({
    @JsonKey(name: 'MilkcollectionBMCDCSOwnBMCReport')
    List<OwnBmcFatSnfRow>? rows,
  }) = _OwnBmcFatSnfResponse;

  factory OwnBmcFatSnfResponse.fromJson(Map<String, dynamic> json) =>
      _$OwnBmcFatSnfResponseFromJson(json);
}

@freezed
abstract class OwnBmcFatSnfRow with _$OwnBmcFatSnfRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory OwnBmcFatSnfRow({
    @JsonKey(name: 'DOC_DATE') String? docDate,
    @JsonKey(name: 'SHIFT') String? shift,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'FAT_PER') String? fatPer,
    @JsonKey(name: 'SNF_PER') String? snfPer,
    @JsonKey(name: 'CLR') String? clr,
    @JsonKey(name: 'Result') String? result,
  }) = _OwnBmcFatSnfRow;

  factory OwnBmcFatSnfRow.fromJson(Map<String, dynamic> json) =>
      _$OwnBmcFatSnfRowFromJson(json);
}
