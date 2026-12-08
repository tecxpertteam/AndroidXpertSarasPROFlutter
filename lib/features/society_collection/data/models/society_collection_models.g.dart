// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'society_collection_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SocietyCollectionResponse _$SocietyCollectionResponseFromJson(
  Map<String, dynamic> json,
) => _SocietyCollectionResponse(
  rows: (json['GetLedger'] as List<dynamic>?)
      ?.map((e) => SocietyCollectionRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SocietyCollectionResponseToJson(
  _SocietyCollectionResponse instance,
) => <String, dynamic>{'GetLedger': instance.rows};

_SocietyCollectionRow _$SocietyCollectionRowFromJson(
  Map<String, dynamic> json,
) => _SocietyCollectionRow(
  date: const AsmxStringConverter().fromJson(json['Date']),
  shift: const AsmxStringConverter().fromJson(json['Shift']),
  vlcUploaderCode: const AsmxStringConverter().fromJson(
    json['Vlc Uploader Code'],
  ),
  qty: const AsmxStringConverter().fromJson(json['Qty']),
  fat: const AsmxStringConverter().fromJson(json['FAT(%)']),
  snf: const AsmxStringConverter().fromJson(json['SNF(%)']),
  fatKg: const AsmxStringConverter().fromJson(json['FATKG']),
  snfKg: const AsmxStringConverter().fromJson(json['SNFKG']),
  amount: const AsmxStringConverter().fromJson(json['Amount']),
  rejectType: const AsmxStringConverter().fromJson(json['Reject_Type']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$SocietyCollectionRowToJson(
  _SocietyCollectionRow instance,
) => <String, dynamic>{
  'Date': const AsmxStringConverter().toJson(instance.date),
  'Shift': const AsmxStringConverter().toJson(instance.shift),
  'Vlc Uploader Code': const AsmxStringConverter().toJson(
    instance.vlcUploaderCode,
  ),
  'Qty': const AsmxStringConverter().toJson(instance.qty),
  'FAT(%)': const AsmxStringConverter().toJson(instance.fat),
  'SNF(%)': const AsmxStringConverter().toJson(instance.snf),
  'FATKG': const AsmxStringConverter().toJson(instance.fatKg),
  'SNFKG': const AsmxStringConverter().toJson(instance.snfKg),
  'Amount': const AsmxStringConverter().toJson(instance.amount),
  'Reject_Type': const AsmxStringConverter().toJson(instance.rejectType),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
