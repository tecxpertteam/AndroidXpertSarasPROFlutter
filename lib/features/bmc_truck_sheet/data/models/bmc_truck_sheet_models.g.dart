// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bmc_truck_sheet_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BmcTruckSheetResponse _$BmcTruckSheetResponseFromJson(
  Map<String, dynamic> json,
) => _BmcTruckSheetResponse(
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => BmcTruckSheetLoving.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BmcTruckSheetResponseToJson(
  _BmcTruckSheetResponse instance,
) => <String, dynamic>{'Loving': instance.loving};

_BmcTruckSheetLoving _$BmcTruckSheetLovingFromJson(Map<String, dynamic> json) =>
    _BmcTruckSheetLoving(
      responseCode: (json['Response_Code'] as List<dynamic>?)
          ?.map((e) => BmcTruckHeader.fromJson(e as Map<String, dynamic>))
          .toList(),
      responseTrip: (json['Response_Trip'] as List<dynamic>?)
          ?.map((e) => BmcTruckTrip.fromJson(e as Map<String, dynamic>))
          .toList(),
      responseDcs: (json['Response_DCS'] as List<dynamic>?)
          ?.map((e) => BmcTruckDcs.fromJson(e as Map<String, dynamic>))
          .toList(),
      result: const AsmxStringConverter().fromJson(json['Result']),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$BmcTruckSheetLovingToJson(
  _BmcTruckSheetLoving instance,
) => <String, dynamic>{
  'Response_Code': instance.responseCode,
  'Response_Trip': instance.responseTrip,
  'Response_DCS': instance.responseDcs,
  'Result': const AsmxStringConverter().toJson(instance.result),
  'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
};

_BmcTruckHeader _$BmcTruckHeaderFromJson(
  Map<String, dynamic> json,
) => _BmcTruckHeader(
  arriveTime: const AsmxStringConverter().fromJson(json['Arrive_Time']),
  dispatchTime: const AsmxStringConverter().fromJson(json['Dispatch_Time']),
  truckSheetSNo: const AsmxStringConverter().fromJson(json['Truck_Sheet_SNo']),
  mccCode: const AsmxStringConverter().fromJson(json['MCC_Code']),
  pkId: const AsmxStringConverter().fromJson(json['PK_ID']),
  lastBmcSealNo: const AsmxStringConverter().fromJson(json['Last_BMC_Seal_No']),
  lastBmc: const AsmxStringConverter().fromJson(json['Last_BMC']),
  partialDispatch: const AsmxStringConverter().fromJson(
    json['Partial_Dispatch'],
  ),
  milkNotPicked: const AsmxStringConverter().fromJson(json['Milk_Not_Picked']),
  noClusterDcs: const AsmxStringConverter().fromJson(json['No_Cluster_DCS']),
  status: const AsmxStringConverter().fromJson(json['Status']),
  driverName: const AsmxStringConverter().fromJson(json['DriverName']),
  ownBmcQty: const AsmxStringConverter().fromJson(json['Own_BMC_Qty']),
  ownBmcFat: const AsmxStringConverter().fromJson(json['Own_BMC_FAT']),
  ownBmcSnf: const AsmxStringConverter().fromJson(json['Own_BMC_SNF']),
  ownBmcLooseSaleQty: const AsmxStringConverter().fromJson(
    json['Own_BMC_Loose_Sale_Qty'],
  ),
  ownBmcLooseSaleFat: const AsmxStringConverter().fromJson(
    json['Own_BMC_Loose_Sale_FAT'],
  ),
  ownBmcLooseSaleSnf: const AsmxStringConverter().fromJson(
    json['Own_BMC_Loose_Sale_SNF'],
  ),
  ownBmcQtyE: const AsmxStringConverter().fromJson(json['Own_BMC_Qty_E']),
  ownBmcFatE: const AsmxStringConverter().fromJson(json['Own_BMC_FAT_E']),
  ownBmcSnfE: const AsmxStringConverter().fromJson(json['Own_BMC_SNF_E']),
  ownBmcLooseSaleQtyE: const AsmxStringConverter().fromJson(
    json['Own_BMC_Loose_Sale_Qty_E'],
  ),
  ownBmcLooseSaleFatE: const AsmxStringConverter().fromJson(
    json['Own_BMC_Loose_Sale_FAT_E'],
  ),
  ownBmcLooseSaleSnfE: const AsmxStringConverter().fromJson(
    json['Own_BMC_Loose_Sale_SNF_E'],
  ),
  remarks: const AsmxStringConverter().fromJson(json['Remarks']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$BmcTruckHeaderToJson(
  _BmcTruckHeader instance,
) => <String, dynamic>{
  'Arrive_Time': const AsmxStringConverter().toJson(instance.arriveTime),
  'Dispatch_Time': const AsmxStringConverter().toJson(instance.dispatchTime),
  'Truck_Sheet_SNo': const AsmxStringConverter().toJson(instance.truckSheetSNo),
  'MCC_Code': const AsmxStringConverter().toJson(instance.mccCode),
  'PK_ID': const AsmxStringConverter().toJson(instance.pkId),
  'Last_BMC_Seal_No': const AsmxStringConverter().toJson(
    instance.lastBmcSealNo,
  ),
  'Last_BMC': const AsmxStringConverter().toJson(instance.lastBmc),
  'Partial_Dispatch': const AsmxStringConverter().toJson(
    instance.partialDispatch,
  ),
  'Milk_Not_Picked': const AsmxStringConverter().toJson(instance.milkNotPicked),
  'No_Cluster_DCS': const AsmxStringConverter().toJson(instance.noClusterDcs),
  'Status': const AsmxStringConverter().toJson(instance.status),
  'DriverName': const AsmxStringConverter().toJson(instance.driverName),
  'Own_BMC_Qty': const AsmxStringConverter().toJson(instance.ownBmcQty),
  'Own_BMC_FAT': const AsmxStringConverter().toJson(instance.ownBmcFat),
  'Own_BMC_SNF': const AsmxStringConverter().toJson(instance.ownBmcSnf),
  'Own_BMC_Loose_Sale_Qty': const AsmxStringConverter().toJson(
    instance.ownBmcLooseSaleQty,
  ),
  'Own_BMC_Loose_Sale_FAT': const AsmxStringConverter().toJson(
    instance.ownBmcLooseSaleFat,
  ),
  'Own_BMC_Loose_Sale_SNF': const AsmxStringConverter().toJson(
    instance.ownBmcLooseSaleSnf,
  ),
  'Own_BMC_Qty_E': const AsmxStringConverter().toJson(instance.ownBmcQtyE),
  'Own_BMC_FAT_E': const AsmxStringConverter().toJson(instance.ownBmcFatE),
  'Own_BMC_SNF_E': const AsmxStringConverter().toJson(instance.ownBmcSnfE),
  'Own_BMC_Loose_Sale_Qty_E': const AsmxStringConverter().toJson(
    instance.ownBmcLooseSaleQtyE,
  ),
  'Own_BMC_Loose_Sale_FAT_E': const AsmxStringConverter().toJson(
    instance.ownBmcLooseSaleFatE,
  ),
  'Own_BMC_Loose_Sale_SNF_E': const AsmxStringConverter().toJson(
    instance.ownBmcLooseSaleSnfE,
  ),
  'Remarks': const AsmxStringConverter().toJson(instance.remarks),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_BmcTruckTrip _$BmcTruckTripFromJson(Map<String, dynamic> json) =>
    _BmcTruckTrip(
      vehicleNo: const AsmxStringConverter().fromJson(json['Vehicle_No']),
      routeCode: const AsmxStringConverter().fromJson(json['Route_Code']),
      sampleNo: const AsmxStringConverter().fromJson(json['Sample_No']),
      sampleReceiveNo: const AsmxStringConverter().fromJson(
        json['SampleReceiveNo'],
      ),
      temp: const AsmxStringConverter().fromJson(json['Temp']),
      tripNo: const AsmxStringConverter().fromJson(json['Trip_No']),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      fat: const AsmxStringConverter().fromJson(json['FAT']),
      snf: const AsmxStringConverter().fromJson(json['SNF']),
      gazeReading: const AsmxStringConverter().fromJson(json['Gaze_Reading']),
      gazeReadingCode: const AsmxStringConverter().fromJson(
        json['Gaze_Reading_Code'],
      ),
      siloCapacity: const AsmxStringConverter().fromJson(json['Silo_Capacity']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$BmcTruckTripToJson(
  _BmcTruckTrip instance,
) => <String, dynamic>{
  'Vehicle_No': const AsmxStringConverter().toJson(instance.vehicleNo),
  'Route_Code': const AsmxStringConverter().toJson(instance.routeCode),
  'Sample_No': const AsmxStringConverter().toJson(instance.sampleNo),
  'SampleReceiveNo': const AsmxStringConverter().toJson(
    instance.sampleReceiveNo,
  ),
  'Temp': const AsmxStringConverter().toJson(instance.temp),
  'Trip_No': const AsmxStringConverter().toJson(instance.tripNo),
  'Qty': const AsmxStringConverter().toJson(instance.qty),
  'FAT': const AsmxStringConverter().toJson(instance.fat),
  'SNF': const AsmxStringConverter().toJson(instance.snf),
  'Gaze_Reading': const AsmxStringConverter().toJson(instance.gazeReading),
  'Gaze_Reading_Code': const AsmxStringConverter().toJson(
    instance.gazeReadingCode,
  ),
  'Silo_Capacity': const AsmxStringConverter().toJson(instance.siloCapacity),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_BmcTruckDcs _$BmcTruckDcsFromJson(Map<String, dynamic> json) => _BmcTruckDcs(
  vlcCode: const AsmxStringConverter().fromJson(json['VLC_Code']),
  vlcCodeUploader: const AsmxStringConverter().fromJson(
    json['VLC_Code_VLC_Uploader'],
  ),
  vlcName: const AsmxStringConverter().fromJson(json['VLC_Name']),
  qty: const AsmxStringConverter().fromJson(json['Qty']),
  fat: const AsmxStringConverter().fromJson(json['FAT']),
  snf: const AsmxStringConverter().fromJson(json['SNF']),
  shift: const AsmxStringConverter().fromJson(json['IShift']),
  againstDcsMobilePkId: const AsmxStringConverter().fromJson(
    json['Against_DCS_Mobile_PK_ID'],
  ),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$BmcTruckDcsToJson(_BmcTruckDcs instance) =>
    <String, dynamic>{
      'VLC_Code': const AsmxStringConverter().toJson(instance.vlcCode),
      'VLC_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.vlcCodeUploader,
      ),
      'VLC_Name': const AsmxStringConverter().toJson(instance.vlcName),
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'FAT': const AsmxStringConverter().toJson(instance.fat),
      'SNF': const AsmxStringConverter().toJson(instance.snf),
      'IShift': const AsmxStringConverter().toJson(instance.shift),
      'Against_DCS_Mobile_PK_ID': const AsmxStringConverter().toJson(
        instance.againstDcsMobilePkId,
      ),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };
