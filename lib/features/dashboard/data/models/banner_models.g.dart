// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banner_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BannerResponse _$BannerResponseFromJson(Map<String, dynamic> json) =>
    _BannerResponse(
      items: (json['GetLedgerDashboard'] as List<dynamic>?)
          ?.map((e) => LedgerDashboardItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$BannerResponseToJson(_BannerResponse instance) =>
    <String, dynamic>{
      'GetLedgerDashboard': instance.items,
      'Error': const AsmxStringConverter().toJson(instance.error),
    };

_LedgerDashboardItem _$LedgerDashboardItemFromJson(Map<String, dynamic> json) =>
    _LedgerDashboardItem(
      shift: const AsmxStringConverter().fromJson(json['Shift']),
      snfKg: const AsmxStringConverter().fromJson(json['SNFKG']),
      vlcUploaderCode: const AsmxStringConverter().fromJson(
        json['Vlc Uploader Code'],
      ),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      amount: const AsmxStringConverter().fromJson(json['Amount']),
      snf: const AsmxStringConverter().fromJson(json['SNF(%)']),
      fatKg: const AsmxStringConverter().fromJson(json['FATKG']),
      date: const AsmxStringConverter().fromJson(json['Date']),
      fat: const AsmxStringConverter().fromJson(json['FAT(%)']),
      rejectType: const AsmxStringConverter().fromJson(json['Reject_Type']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$LedgerDashboardItemToJson(
  _LedgerDashboardItem instance,
) => <String, dynamic>{
  'Shift': const AsmxStringConverter().toJson(instance.shift),
  'SNFKG': const AsmxStringConverter().toJson(instance.snfKg),
  'Vlc Uploader Code': const AsmxStringConverter().toJson(
    instance.vlcUploaderCode,
  ),
  'Qty': const AsmxStringConverter().toJson(instance.qty),
  'Amount': const AsmxStringConverter().toJson(instance.amount),
  'SNF(%)': const AsmxStringConverter().toJson(instance.snf),
  'FATKG': const AsmxStringConverter().toJson(instance.fatKg),
  'Date': const AsmxStringConverter().toJson(instance.date),
  'FAT(%)': const AsmxStringConverter().toJson(instance.fat),
  'Reject_Type': const AsmxStringConverter().toJson(instance.rejectType),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
