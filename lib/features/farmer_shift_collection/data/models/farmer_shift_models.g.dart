// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'farmer_shift_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FatSnfResponse _$FatSnfResponseFromJson(Map<String, dynamic> json) =>
    _FatSnfResponse(
      items: (json['MPGetQtyFATSNF'] as List<dynamic>?)
          ?.map((e) => FatSnfItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$FatSnfResponseToJson(_FatSnfResponse instance) =>
    <String, dynamic>{
      'MPGetQtyFATSNF': instance.items,
      'Error': const AsmxStringConverter().toJson(instance.error),
    };

_FatSnfItem _$FatSnfItemFromJson(Map<String, dynamic> json) => _FatSnfItem(
  qty: const AsmxStringConverter().fromJson(json['qty']),
  fat: const AsmxStringConverter().fromJson(json['fat']),
  snf: const AsmxStringConverter().fromJson(json['snf']),
  uom: const AsmxStringConverter().fromJson(json['Uom_Code']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$FatSnfItemToJson(_FatSnfItem instance) =>
    <String, dynamic>{
      'qty': const AsmxStringConverter().toJson(instance.qty),
      'fat': const AsmxStringConverter().toJson(instance.fat),
      'snf': const AsmxStringConverter().toJson(instance.snf),
      'Uom_Code': const AsmxStringConverter().toJson(instance.uom),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_ShiftSummaryResponse _$ShiftSummaryResponseFromJson(
  Map<String, dynamic> json,
) => _ShiftSummaryResponse(
  rows: (json['MPShiftSummaryData'] as List<dynamic>?)
      ?.map((e) => ShiftSummaryRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$ShiftSummaryResponseToJson(
  _ShiftSummaryResponse instance,
) => <String, dynamic>{
  'MPShiftSummaryData': instance.rows,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_ShiftSummaryRow _$ShiftSummaryRowFromJson(Map<String, dynamic> json) =>
    _ShiftSummaryRow(
      mpCode: const AsmxStringConverter().fromJson(json['MP_CODE']),
      milkType: const AsmxStringConverter().fromJson(json['Milk_Type']),
      qty: const AsmxStringConverter().fromJson(json['qty']),
      uom: const AsmxStringConverter().fromJson(json['UOM']),
      fat: const AsmxStringConverter().fromJson(json['FAT']),
      snf: const AsmxStringConverter().fromJson(json['SNF']),
      rate: const AsmxStringConverter().fromJson(json['Rate']),
      amount: const AsmxStringConverter().fromJson(json['Amount']),
      incentiveRate: const AsmxStringConverter().fromJson(
        json['Incentive_Rate'],
      ),
      incentiveAmt: const AsmxStringConverter().fromJson(json['Incentive_Amt']),
      fatKg: const AsmxStringConverter().fromJson(json['FATKG']),
      snfKg: const AsmxStringConverter().fromJson(json['SNFKG']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$ShiftSummaryRowToJson(
  _ShiftSummaryRow instance,
) => <String, dynamic>{
  'MP_CODE': const AsmxStringConverter().toJson(instance.mpCode),
  'Milk_Type': const AsmxStringConverter().toJson(instance.milkType),
  'qty': const AsmxStringConverter().toJson(instance.qty),
  'UOM': const AsmxStringConverter().toJson(instance.uom),
  'FAT': const AsmxStringConverter().toJson(instance.fat),
  'SNF': const AsmxStringConverter().toJson(instance.snf),
  'Rate': const AsmxStringConverter().toJson(instance.rate),
  'Amount': const AsmxStringConverter().toJson(instance.amount),
  'Incentive_Rate': const AsmxStringConverter().toJson(instance.incentiveRate),
  'Incentive_Amt': const AsmxStringConverter().toJson(instance.incentiveAmt),
  'FATKG': const AsmxStringConverter().toJson(instance.fatKg),
  'SNFKG': const AsmxStringConverter().toJson(instance.snfKg),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_ShiftTotalResponse _$ShiftTotalResponseFromJson(Map<String, dynamic> json) =>
    _ShiftTotalResponse(
      totals: (json['MPGetShiftSummaryTotal'] as List<dynamic>?)
          ?.map((e) => ShiftTotalItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      error: const AsmxStringConverter().fromJson(json['Error']),
      errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
    );

Map<String, dynamic> _$ShiftTotalResponseToJson(_ShiftTotalResponse instance) =>
    <String, dynamic>{
      'MPGetShiftSummaryTotal': instance.totals,
      'Error': const AsmxStringConverter().toJson(instance.error),
      'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
    };

_ShiftTotalItem _$ShiftTotalItemFromJson(Map<String, dynamic> json) =>
    _ShiftTotalItem(
      samples: const AsmxStringConverter().fromJson(json['Samples']),
      qty: const AsmxStringConverter().fromJson(json['qty']),
      fat: const AsmxStringConverter().fromJson(json['FAT']),
      snf: const AsmxStringConverter().fromJson(json['SNF']),
      rate: const AsmxStringConverter().fromJson(json['Rate']),
      amount: const AsmxStringConverter().fromJson(json['Amount']),
      incentiveRate: const AsmxStringConverter().fromJson(
        json['Incentive_Rate'],
      ),
      incentiveAmt: const AsmxStringConverter().fromJson(json['Incentive_Amt']),
      fatKg: const AsmxStringConverter().fromJson(json['FATKG']),
      snfKg: const AsmxStringConverter().fromJson(json['SNFKG']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$ShiftTotalItemToJson(
  _ShiftTotalItem instance,
) => <String, dynamic>{
  'Samples': const AsmxStringConverter().toJson(instance.samples),
  'qty': const AsmxStringConverter().toJson(instance.qty),
  'FAT': const AsmxStringConverter().toJson(instance.fat),
  'SNF': const AsmxStringConverter().toJson(instance.snf),
  'Rate': const AsmxStringConverter().toJson(instance.rate),
  'Amount': const AsmxStringConverter().toJson(instance.amount),
  'Incentive_Rate': const AsmxStringConverter().toJson(instance.incentiveRate),
  'Incentive_Amt': const AsmxStringConverter().toJson(instance.incentiveAmt),
  'FATKG': const AsmxStringConverter().toJson(instance.fatKg),
  'SNFKG': const AsmxStringConverter().toJson(instance.snfKg),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_ShiftDeleteResponse _$ShiftDeleteResponseFromJson(Map<String, dynamic> json) =>
    _ShiftDeleteResponse(
      response: const AsmxStringConverter().fromJson(json['Response']),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$ShiftDeleteResponseToJson(
  _ShiftDeleteResponse instance,
) => <String, dynamic>{
  'Response': const AsmxStringConverter().toJson(instance.response),
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_ShiftBulkSaveResponse _$ShiftBulkSaveResponseFromJson(
  Map<String, dynamic> json,
) => _ShiftBulkSaveResponse(
  response: const AsmxStringConverter().fromJson(json['Response']),
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => ShiftBulkLoving.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ShiftBulkSaveResponseToJson(
  _ShiftBulkSaveResponse instance,
) => <String, dynamic>{
  'Response': const AsmxStringConverter().toJson(instance.response),
  'Loving': instance.loving,
};

_ShiftBulkLoving _$ShiftBulkLovingFromJson(Map<String, dynamic> json) =>
    _ShiftBulkLoving(
      responseCode: (json['Response_Code'] as List<dynamic>?)
          ?.map((e) => ShiftTotalItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      result: const AsmxStringConverter().fromJson(json['Result']),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$ShiftBulkLovingToJson(_ShiftBulkLoving instance) =>
    <String, dynamic>{
      'Response_Code': instance.responseCode,
      'Result': const AsmxStringConverter().toJson(instance.result),
      'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
    };
