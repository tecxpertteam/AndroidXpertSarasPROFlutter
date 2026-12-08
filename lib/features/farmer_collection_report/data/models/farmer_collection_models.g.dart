// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'farmer_collection_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FarmerCollListResponse _$FarmerCollListResponseFromJson(
  Map<String, dynamic> json,
) => _FarmerCollListResponse(
  farmers: (json['MPGetListWithALL'] as List<dynamic>?)
      ?.map((e) => FarmerCollMpItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$FarmerCollListResponseToJson(
  _FarmerCollListResponse instance,
) => <String, dynamic>{
  'MPGetListWithALL': instance.farmers,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_FarmerCollMpItem _$FarmerCollMpItemFromJson(Map<String, dynamic> json) =>
    _FarmerCollMpItem(
      mpName: const AsmxStringConverter().fromJson(json['MP_Name']),
      mpCode: const AsmxStringConverter().fromJson(json['MP_Code']),
      mpCodeVlcUploader: const AsmxStringConverter().fromJson(
        json['MP_Code_VLC_Uploader'],
      ),
      fatherName: const AsmxStringConverter().fromJson(json['Father_Name']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$FarmerCollMpItemToJson(_FarmerCollMpItem instance) =>
    <String, dynamic>{
      'MP_Name': const AsmxStringConverter().toJson(instance.mpName),
      'MP_Code': const AsmxStringConverter().toJson(instance.mpCode),
      'MP_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.mpCodeVlcUploader,
      ),
      'Father_Name': const AsmxStringConverter().toJson(instance.fatherName),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_FarmerCollLedgerResponse _$FarmerCollLedgerResponseFromJson(
  Map<String, dynamic> json,
) => _FarmerCollLedgerResponse(
  rows: (json['MPGetLedger'] as List<dynamic>?)
      ?.map((e) => FarmerCollLedgerRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$FarmerCollLedgerResponseToJson(
  _FarmerCollLedgerResponse instance,
) => <String, dynamic>{
  'MPGetLedger': instance.rows,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_FarmerCollLedgerRow _$FarmerCollLedgerRowFromJson(Map<String, dynamic> json) =>
    _FarmerCollLedgerRow(
      date: const AsmxStringConverter().fromJson(json['Date']),
      shift: const AsmxStringConverter().fromJson(json['Shift']),
      mpCode: const AsmxStringConverter().fromJson(json['MP_CODE']),
      uom: const AsmxStringConverter().fromJson(json['UOM']),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      fatPct: const AsmxStringConverter().fromJson(json['FAT(%)']),
      snfPct: const AsmxStringConverter().fromJson(json['SNF(%)']),
      amount: const AsmxStringConverter().fromJson(json['Amount']),
      incentiveRate: const AsmxStringConverter().fromJson(
        json['Incentive_Rate'],
      ),
      incentiveAmt: const AsmxStringConverter().fromJson(json['Incentive_Amt']),
      fatKg: const AsmxStringConverter().fromJson(json['FATKG']),
      snfKg: const AsmxStringConverter().fromJson(json['SNFKG']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$FarmerCollLedgerRowToJson(
  _FarmerCollLedgerRow instance,
) => <String, dynamic>{
  'Date': const AsmxStringConverter().toJson(instance.date),
  'Shift': const AsmxStringConverter().toJson(instance.shift),
  'MP_CODE': const AsmxStringConverter().toJson(instance.mpCode),
  'UOM': const AsmxStringConverter().toJson(instance.uom),
  'Qty': const AsmxStringConverter().toJson(instance.qty),
  'FAT(%)': const AsmxStringConverter().toJson(instance.fatPct),
  'SNF(%)': const AsmxStringConverter().toJson(instance.snfPct),
  'Amount': const AsmxStringConverter().toJson(instance.amount),
  'Incentive_Rate': const AsmxStringConverter().toJson(instance.incentiveRate),
  'Incentive_Amt': const AsmxStringConverter().toJson(instance.incentiveAmt),
  'FATKG': const AsmxStringConverter().toJson(instance.fatKg),
  'SNFKG': const AsmxStringConverter().toJson(instance.snfKg),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
