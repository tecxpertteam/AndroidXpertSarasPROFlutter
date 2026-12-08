import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'dbt_vs_reco_models.freezed.dart';
part 'dbt_vs_reco_models.g.dart';

@freezed
abstract class MpIncentiveEntryVsRecoResponse
    with _$MpIncentiveEntryVsRecoResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory MpIncentiveEntryVsRecoResponse({
    @JsonKey(name: 'MPIncentiveEntryVsReco') List<DbtVsRecoRow>? rows,
    @JsonKey(name: 'Error') String? error,
  }) = _MpIncentiveEntryVsRecoResponse;

  factory MpIncentiveEntryVsRecoResponse.fromJson(Map<String, dynamic> json) =>
      _$MpIncentiveEntryVsRecoResponseFromJson(json);
}

@freezed
abstract class DbtVsRecoRow with _$DbtVsRecoRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory DbtVsRecoRow({
    @JsonKey(name: 'Zone Code') String? zoneCode,
    @JsonKey(name: 'Zone Name') String? zoneName,
    @JsonKey(name: 'DCS Code') String? dcsCode,
    @JsonKey(name: 'DCS Name') String? dcsName,
    @JsonKey(name: 'Reco Qty') String? recoQty,
    @JsonKey(name: 'MP Count') String? mpCount,
    @JsonKey(name: 'Incentive Qty') String? incentiveQty,
    @JsonKey(name: 'Status') String? status,
    @JsonKey(name: 'Result') String? result,
  }) = _DbtVsRecoRow;

  factory DbtVsRecoRow.fromJson(Map<String, dynamic> json) =>
      _$DbtVsRecoRowFromJson(json);
}
