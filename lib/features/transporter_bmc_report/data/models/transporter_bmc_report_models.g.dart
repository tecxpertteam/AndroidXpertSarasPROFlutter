// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transporter_bmc_report_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransporterRouteResponse _$TransporterRouteResponseFromJson(
  Map<String, dynamic> json,
) => _TransporterRouteResponse(
  routes: (json['MilkcollectionBMCGetBulkRoute'] as List<dynamic>?)
      ?.map((e) => TransporterRouteItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TransporterRouteResponseToJson(
  _TransporterRouteResponse instance,
) => <String, dynamic>{'MilkcollectionBMCGetBulkRoute': instance.routes};

_TransporterRouteItem _$TransporterRouteItemFromJson(
  Map<String, dynamic> json,
) => _TransporterRouteItem(
  code: const AsmxStringConverter().fromJson(json['Code']),
  name: const AsmxStringConverter().fromJson(json['Name']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$TransporterRouteItemToJson(
  _TransporterRouteItem instance,
) => <String, dynamic>{
  'Code': const AsmxStringConverter().toJson(instance.code),
  'Name': const AsmxStringConverter().toJson(instance.name),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_TransporterTripResponse _$TransporterTripResponseFromJson(
  Map<String, dynamic> json,
) => _TransporterTripResponse(
  rows: (json['MilkcollectionBMCDCSGetRegisterTrip'] as List<dynamic>?)
      ?.map((e) => TransporterTripRow.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TransporterTripResponseToJson(
  _TransporterTripResponse instance,
) => <String, dynamic>{'MilkcollectionBMCDCSGetRegisterTrip': instance.rows};

_TransporterTripRow _$TransporterTripRowFromJson(Map<String, dynamic> json) =>
    _TransporterTripRow(
      routeCode: const AsmxStringConverter().fromJson(json['Route_Code']),
      arriveTime: const AsmxStringConverter().fromJson(json['Arrive_Time']),
      gazeReading: const AsmxStringConverter().fromJson(json['Gaze_Reading']),
      mccCodeUploader: const AsmxStringConverter().fromJson(
        json['Mcc_Code_VLC_Uploader'],
      ),
      result: const AsmxStringConverter().fromJson(json['Result']),
      routeName: const AsmxStringConverter().fromJson(json['ROUTE_NAME']),
      dispatchTime: const AsmxStringConverter().fromJson(json['Dispatch_Time']),
      vehicleNo: const AsmxStringConverter().fromJson(json['Vehicle_No']),
      date: const AsmxStringConverter().fromJson(json['IDate']),
      mccName: const AsmxStringConverter().fromJson(json['MCC_NAME']),
      temp: const AsmxStringConverter().fromJson(json['Temp']),
      tripNo: const AsmxStringConverter().fromJson(json['Trip_No']),
      mccCode: const AsmxStringConverter().fromJson(json['MCC_Code']),
      sno: const AsmxStringConverter().fromJson(json['SNO']),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      sampleNo: const AsmxStringConverter().fromJson(json['Sample_No']),
      lastBmcSealNo: const AsmxStringConverter().fromJson(
        json['Last_BMC_Seal_No'],
      ),
    );

Map<String, dynamic> _$TransporterTripRowToJson(
  _TransporterTripRow instance,
) => <String, dynamic>{
  'Route_Code': const AsmxStringConverter().toJson(instance.routeCode),
  'Arrive_Time': const AsmxStringConverter().toJson(instance.arriveTime),
  'Gaze_Reading': const AsmxStringConverter().toJson(instance.gazeReading),
  'Mcc_Code_VLC_Uploader': const AsmxStringConverter().toJson(
    instance.mccCodeUploader,
  ),
  'Result': const AsmxStringConverter().toJson(instance.result),
  'ROUTE_NAME': const AsmxStringConverter().toJson(instance.routeName),
  'Dispatch_Time': const AsmxStringConverter().toJson(instance.dispatchTime),
  'Vehicle_No': const AsmxStringConverter().toJson(instance.vehicleNo),
  'IDate': const AsmxStringConverter().toJson(instance.date),
  'MCC_NAME': const AsmxStringConverter().toJson(instance.mccName),
  'Temp': const AsmxStringConverter().toJson(instance.temp),
  'Trip_No': const AsmxStringConverter().toJson(instance.tripNo),
  'MCC_Code': const AsmxStringConverter().toJson(instance.mccCode),
  'SNO': const AsmxStringConverter().toJson(instance.sno),
  'Qty': const AsmxStringConverter().toJson(instance.qty),
  'Sample_No': const AsmxStringConverter().toJson(instance.sampleNo),
  'Last_BMC_Seal_No': const AsmxStringConverter().toJson(
    instance.lastBmcSealNo,
  ),
};
