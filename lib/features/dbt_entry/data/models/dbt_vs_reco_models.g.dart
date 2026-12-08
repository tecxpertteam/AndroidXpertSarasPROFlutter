// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbt_vs_reco_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MpIncentiveEntryVsRecoResponse _$MpIncentiveEntryVsRecoResponseFromJson(
  Map<String, dynamic> json,
) => _MpIncentiveEntryVsRecoResponse(
  rows: (json['MPIncentiveEntryVsReco'] as List<dynamic>?)
      ?.map((e) => DbtVsRecoRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$MpIncentiveEntryVsRecoResponseToJson(
  _MpIncentiveEntryVsRecoResponse instance,
) => <String, dynamic>{
  'MPIncentiveEntryVsReco': instance.rows,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_DbtVsRecoRow _$DbtVsRecoRowFromJson(Map<String, dynamic> json) =>
    _DbtVsRecoRow(
      zoneCode: const AsmxStringConverter().fromJson(json['Zone Code']),
      zoneName: const AsmxStringConverter().fromJson(json['Zone Name']),
      dcsCode: const AsmxStringConverter().fromJson(json['DCS Code']),
      dcsName: const AsmxStringConverter().fromJson(json['DCS Name']),
      recoQty: const AsmxStringConverter().fromJson(json['Reco Qty']),
      mpCount: const AsmxStringConverter().fromJson(json['MP Count']),
      incentiveQty: const AsmxStringConverter().fromJson(json['Incentive Qty']),
      status: const AsmxStringConverter().fromJson(json['Status']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$DbtVsRecoRowToJson(
  _DbtVsRecoRow instance,
) => <String, dynamic>{
  'Zone Code': const AsmxStringConverter().toJson(instance.zoneCode),
  'Zone Name': const AsmxStringConverter().toJson(instance.zoneName),
  'DCS Code': const AsmxStringConverter().toJson(instance.dcsCode),
  'DCS Name': const AsmxStringConverter().toJson(instance.dcsName),
  'Reco Qty': const AsmxStringConverter().toJson(instance.recoQty),
  'MP Count': const AsmxStringConverter().toJson(instance.mpCount),
  'Incentive Qty': const AsmxStringConverter().toJson(instance.incentiveQty),
  'Status': const AsmxStringConverter().toJson(instance.status),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
