// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dcs_bmc_register_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DcsRegisterResponse _$DcsRegisterResponseFromJson(Map<String, dynamic> json) =>
    _DcsRegisterResponse(
      rows: (json['MilkcollectionBMCDCSGetRegisterDCS'] as List<dynamic>?)
          ?.map((e) => DcsRegisterRow.fromJson(e as Map<String, dynamic>))
          .toList(),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$DcsRegisterResponseToJson(
  _DcsRegisterResponse instance,
) => <String, dynamic>{
  'MilkcollectionBMCDCSGetRegisterDCS': instance.rows,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_DcsRegisterRow _$DcsRegisterRowFromJson(Map<String, dynamic> json) =>
    _DcsRegisterRow(
      sno: const AsmxStringConverter().fromJson(json['SNO']),
      date: const AsmxStringConverter().fromJson(json['IDate']),
      shift: const AsmxStringConverter().fromJson(json['IShift']),
      vlcCodeUploader: const AsmxStringConverter().fromJson(
        json['VLC_Code_VLC_Uploader'],
      ),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      fat: const AsmxStringConverter().fromJson(json['FAT']),
      snf: const AsmxStringConverter().fromJson(json['SNF']),
      fatKg: const AsmxStringConverter().fromJson(json['FATKG']),
      snfKg: const AsmxStringConverter().fromJson(json['SNFKG']),
      dcsNameTankerNo: const AsmxStringConverter().fromJson(
        json['DCSName/TankerNo'],
      ),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$DcsRegisterRowToJson(_DcsRegisterRow instance) =>
    <String, dynamic>{
      'SNO': const AsmxStringConverter().toJson(instance.sno),
      'IDate': const AsmxStringConverter().toJson(instance.date),
      'IShift': const AsmxStringConverter().toJson(instance.shift),
      'VLC_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.vlcCodeUploader,
      ),
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'FAT': const AsmxStringConverter().toJson(instance.fat),
      'SNF': const AsmxStringConverter().toJson(instance.snf),
      'FATKG': const AsmxStringConverter().toJson(instance.fatKg),
      'SNFKG': const AsmxStringConverter().toJson(instance.snfKg),
      'DCSName/TankerNo': const AsmxStringConverter().toJson(
        instance.dcsNameTankerNo,
      ),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_TripRegisterResponse _$TripRegisterResponseFromJson(
  Map<String, dynamic> json,
) => _TripRegisterResponse(
  rows: (json['MilkcollectionBMCDCSGetRegisterTrip'] as List<dynamic>?)
      ?.map((e) => TripRegisterRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$TripRegisterResponseToJson(
  _TripRegisterResponse instance,
) => <String, dynamic>{
  'MilkcollectionBMCDCSGetRegisterTrip': instance.rows,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_TripRegisterRow _$TripRegisterRowFromJson(Map<String, dynamic> json) =>
    _TripRegisterRow(
      sno: const AsmxStringConverter().fromJson(json['SNO']),
      date: const AsmxStringConverter().fromJson(json['IDate']),
      routeName: const AsmxStringConverter().fromJson(json['ROUTE_NAME']),
      vehicleNo: const AsmxStringConverter().fromJson(json['Vehicle_No']),
      tripNo: const AsmxStringConverter().fromJson(json['Trip_No']),
      sampleNo: const AsmxStringConverter().fromJson(json['Sample_No']),
      gazeReading: const AsmxStringConverter().fromJson(json['Gaze_Reading']),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      temp: const AsmxStringConverter().fromJson(json['Temp']),
      fat: const AsmxStringConverter().fromJson(json['FAT']),
      snf: const AsmxStringConverter().fromJson(json['SNF']),
      fatKg: const AsmxStringConverter().fromJson(json['FATKG']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$TripRegisterRowToJson(_TripRegisterRow instance) =>
    <String, dynamic>{
      'SNO': const AsmxStringConverter().toJson(instance.sno),
      'IDate': const AsmxStringConverter().toJson(instance.date),
      'ROUTE_NAME': const AsmxStringConverter().toJson(instance.routeName),
      'Vehicle_No': const AsmxStringConverter().toJson(instance.vehicleNo),
      'Trip_No': const AsmxStringConverter().toJson(instance.tripNo),
      'Sample_No': const AsmxStringConverter().toJson(instance.sampleNo),
      'Gaze_Reading': const AsmxStringConverter().toJson(instance.gazeReading),
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'Temp': const AsmxStringConverter().toJson(instance.temp),
      'FAT': const AsmxStringConverter().toJson(instance.fat),
      'SNF': const AsmxStringConverter().toJson(instance.snf),
      'FATKG': const AsmxStringConverter().toJson(instance.fatKg),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_RetestingResponse _$RetestingResponseFromJson(Map<String, dynamic> json) =>
    _RetestingResponse(
      rows: (json['MilkcollectionBMCDCSGetRetestingReport'] as List<dynamic>?)
          ?.map((e) => RetestingRow.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RetestingResponseToJson(_RetestingResponse instance) =>
    <String, dynamic>{'MilkcollectionBMCDCSGetRetestingReport': instance.rows};

_RetestingRow _$RetestingRowFromJson(Map<String, dynamic> json) =>
    _RetestingRow(
      documentDate: const AsmxStringConverter().fromJson(json['Document_Date']),
      tankerNo: const AsmxStringConverter().fromJson(json['Tanker_No']),
      sampleNo: const AsmxStringConverter().fromJson(json['Sample_No']),
      originalFat: const AsmxStringConverter().fromJson(json['Original_FAT']),
      originalSnf: const AsmxStringConverter().fromJson(json['Original_SNF']),
      retestingFat: const AsmxStringConverter().fromJson(json['Retesting_FAT']),
      retestingSnf: const AsmxStringConverter().fromJson(json['Retesting_SNF']),
      retestingClr: const AsmxStringConverter().fromJson(json['Retesting_CLR']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$RetestingRowToJson(
  _RetestingRow instance,
) => <String, dynamic>{
  'Document_Date': const AsmxStringConverter().toJson(instance.documentDate),
  'Tanker_No': const AsmxStringConverter().toJson(instance.tankerNo),
  'Sample_No': const AsmxStringConverter().toJson(instance.sampleNo),
  'Original_FAT': const AsmxStringConverter().toJson(instance.originalFat),
  'Original_SNF': const AsmxStringConverter().toJson(instance.originalSnf),
  'Retesting_FAT': const AsmxStringConverter().toJson(instance.retestingFat),
  'Retesting_SNF': const AsmxStringConverter().toJson(instance.retestingSnf),
  'Retesting_CLR': const AsmxStringConverter().toJson(instance.retestingClr),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_OwnBmcFatSnfResponse _$OwnBmcFatSnfResponseFromJson(
  Map<String, dynamic> json,
) => _OwnBmcFatSnfResponse(
  rows: (json['MilkcollectionBMCDCSOwnBMCReport'] as List<dynamic>?)
      ?.map((e) => OwnBmcFatSnfRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$OwnBmcFatSnfResponseToJson(
  _OwnBmcFatSnfResponse instance,
) => <String, dynamic>{'MilkcollectionBMCDCSOwnBMCReport': instance.rows};

_OwnBmcFatSnfRow _$OwnBmcFatSnfRowFromJson(Map<String, dynamic> json) =>
    _OwnBmcFatSnfRow(
      docDate: const AsmxStringConverter().fromJson(json['DOC_DATE']),
      shift: const AsmxStringConverter().fromJson(json['SHIFT']),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      fatPer: const AsmxStringConverter().fromJson(json['FAT_PER']),
      snfPer: const AsmxStringConverter().fromJson(json['SNF_PER']),
      clr: const AsmxStringConverter().fromJson(json['CLR']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$OwnBmcFatSnfRowToJson(_OwnBmcFatSnfRow instance) =>
    <String, dynamic>{
      'DOC_DATE': const AsmxStringConverter().toJson(instance.docDate),
      'SHIFT': const AsmxStringConverter().toJson(instance.shift),
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'FAT_PER': const AsmxStringConverter().toJson(instance.fatPer),
      'SNF_PER': const AsmxStringConverter().toJson(instance.snfPer),
      'CLR': const AsmxStringConverter().toJson(instance.clr),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };
