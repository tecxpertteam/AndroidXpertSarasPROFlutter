// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tanker_testing_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TankerTestingResponse _$TankerTestingResponseFromJson(
  Map<String, dynamic> json,
) => _TankerTestingResponse(
  rows: (json['GetTankerDetail'] as List<dynamic>?)
      ?.map((e) => TankerTestingRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$TankerTestingResponseToJson(
  _TankerTestingResponse instance,
) => <String, dynamic>{
  'GetTankerDetail': instance.rows,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_TankerTestingRow _$TankerTestingRowFromJson(Map<String, dynamic> json) =>
    _TankerTestingRow(
      tankerNo: const AsmxStringConverter().fromJson(json['Tanker_No']),
      tripNo: const AsmxStringConverter().fromJson(json['Trip_No']),
      routeCode: const AsmxStringConverter().fromJson(json['Route_Code']),
      routeName: const AsmxStringConverter().fromJson(json['ROUTE_NAME']),
      flushing: const AsmxStringConverter().fromJson(json['Flushing']),
      fat: const AsmxStringConverter().fromJson(json['FAT%']),
      fatKg: const AsmxStringConverter().fromJson(json['P&L FAT KG']),
      snf: const AsmxStringConverter().fromJson(json['SNF%']),
      snfKg: const AsmxStringConverter().fromJson(json['P&L SNF KG']),
      temp: const AsmxStringConverter().fromJson(json['Temp']),
      retestingFat: const AsmxStringConverter().fromJson(json['RetestingFAT%']),
      retestingSnf: const AsmxStringConverter().fromJson(json['RetestingSNF%']),
      documentDate: const AsmxStringConverter().fromJson(json['DocumentDate']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$TankerTestingRowToJson(
  _TankerTestingRow instance,
) => <String, dynamic>{
  'Tanker_No': const AsmxStringConverter().toJson(instance.tankerNo),
  'Trip_No': const AsmxStringConverter().toJson(instance.tripNo),
  'Route_Code': const AsmxStringConverter().toJson(instance.routeCode),
  'ROUTE_NAME': const AsmxStringConverter().toJson(instance.routeName),
  'Flushing': const AsmxStringConverter().toJson(instance.flushing),
  'FAT%': const AsmxStringConverter().toJson(instance.fat),
  'P&L FAT KG': const AsmxStringConverter().toJson(instance.fatKg),
  'SNF%': const AsmxStringConverter().toJson(instance.snf),
  'P&L SNF KG': const AsmxStringConverter().toJson(instance.snfKg),
  'Temp': const AsmxStringConverter().toJson(instance.temp),
  'RetestingFAT%': const AsmxStringConverter().toJson(instance.retestingFat),
  'RetestingSNF%': const AsmxStringConverter().toJson(instance.retestingSnf),
  'DocumentDate': const AsmxStringConverter().toJson(instance.documentDate),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
