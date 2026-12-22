// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dcs_demand_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemCodeListResponse _$ItemCodeListResponseFromJson(
  Map<String, dynamic> json,
) => _ItemCodeListResponse(
  items: (json['GetItemCodeList'] as List<dynamic>?)
      ?.map((e) => DemandItemCode.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$ItemCodeListResponseToJson(
  _ItemCodeListResponse instance,
) => <String, dynamic>{
  'GetItemCodeList': instance.items,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_DemandItemCode _$DemandItemCodeFromJson(Map<String, dynamic> json) =>
    _DemandItemCode(
      item: const AsmxStringConverter().fromJson(json['Item']),
      itemDesc: const AsmxStringConverter().fromJson(json['ItemDesc']),
      shortDescription: const AsmxStringConverter().fromJson(
        json['Short_Description'],
      ),
      uomCode: const AsmxStringConverter().fromJson(json['UOM_Code']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$DemandItemCodeToJson(_DemandItemCode instance) =>
    <String, dynamic>{
      'Item': const AsmxStringConverter().toJson(instance.item),
      'ItemDesc': const AsmxStringConverter().toJson(instance.itemDesc),
      'Short_Description': const AsmxStringConverter().toJson(
        instance.shortDescription,
      ),
      'UOM_Code': const AsmxStringConverter().toJson(instance.uomCode),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_ItemPriceResponse _$ItemPriceResponseFromJson(Map<String, dynamic> json) =>
    _ItemPriceResponse(
      prices: (json['GetItemPrice'] as List<dynamic>?)
          ?.map((e) => ItemPriceRow.fromJson(e as Map<String, dynamic>))
          .toList(),
      result: const AsmxStringConverter().fromJson(json['Result']),
      errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
    );

Map<String, dynamic> _$ItemPriceResponseToJson(_ItemPriceResponse instance) =>
    <String, dynamic>{
      'GetItemPrice': instance.prices,
      'Result': const AsmxStringConverter().toJson(instance.result),
      'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
    };

_ItemPriceRow _$ItemPriceRowFromJson(Map<String, dynamic> json) =>
    _ItemPriceRow(
      pkId: json['PK_Id'],
      rate: json['Rate'],
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$ItemPriceRowToJson(_ItemPriceRow instance) =>
    <String, dynamic>{
      'PK_Id': instance.pkId,
      'Rate': instance.rate,
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_DcsDemandReportResponse _$DcsDemandReportResponseFromJson(
  Map<String, dynamic> json,
) => _DcsDemandReportResponse(
  rows: (json['GetDCSDemandReport'] as List<dynamic>?)
      ?.map((e) => DcsDemandRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  result: const AsmxStringConverter().fromJson(json['Result']),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$DcsDemandReportResponseToJson(
  _DcsDemandReportResponse instance,
) => <String, dynamic>{
  'GetDCSDemandReport': instance.rows,
  'Result': const AsmxStringConverter().toJson(instance.result),
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_DcsDemandRow _$DcsDemandRowFromJson(Map<String, dynamic> json) =>
    _DcsDemandRow(
      pkId: json['PK_Id'],
      docDate: const AsmxStringConverter().fromJson(json['Doc_Date']),
      itemCode: const AsmxStringConverter().fromJson(json['Item_Code']),
      itemDescription: const AsmxStringConverter().fromJson(
        json['Item_Description'],
      ),
      qty: json['Qty'],
      approveQty: json['Approve_Qty'],
      uom: const AsmxStringConverter().fromJson(json['UOM']),
      rate: json['Rate'],
      amount: json['Amount'],
      priceCode: json['Price_code'],
      status: json['Status'],
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$DcsDemandRowToJson(_DcsDemandRow instance) =>
    <String, dynamic>{
      'PK_Id': instance.pkId,
      'Doc_Date': const AsmxStringConverter().toJson(instance.docDate),
      'Item_Code': const AsmxStringConverter().toJson(instance.itemCode),
      'Item_Description': const AsmxStringConverter().toJson(
        instance.itemDescription,
      ),
      'Qty': instance.qty,
      'Approve_Qty': instance.approveQty,
      'UOM': const AsmxStringConverter().toJson(instance.uom),
      'Rate': instance.rate,
      'Amount': instance.amount,
      'Price_code': instance.priceCode,
      'Status': instance.status,
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_DcsDemandSaveResponse _$DcsDemandSaveResponseFromJson(
  Map<String, dynamic> json,
) => _DcsDemandSaveResponse(
  result: const AsmxStringConverter().fromJson(json['Result']),
  response: const AsmxStringConverter().fromJson(json['Response']),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$DcsDemandSaveResponseToJson(
  _DcsDemandSaveResponse instance,
) => <String, dynamic>{
  'Result': const AsmxStringConverter().toJson(instance.result),
  'Response': const AsmxStringConverter().toJson(instance.response),
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_DcsApprovedDemandResponse _$DcsApprovedDemandResponseFromJson(
  Map<String, dynamic> json,
) => _DcsApprovedDemandResponse(
  rows: (json['GetDCSDemandApprovedQTYReport'] as List<dynamic>?)
      ?.map((e) => DcsApprovedDemandRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  result: const AsmxStringConverter().fromJson(json['Result']),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$DcsApprovedDemandResponseToJson(
  _DcsApprovedDemandResponse instance,
) => <String, dynamic>{
  'GetDCSDemandApprovedQTYReport': instance.rows,
  'Result': const AsmxStringConverter().toJson(instance.result),
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_DcsApprovedDemandRow _$DcsApprovedDemandRowFromJson(
  Map<String, dynamic> json,
) => _DcsApprovedDemandRow(
  pkId: json['PK_Id'],
  docDate: const AsmxStringConverter().fromJson(json['Doc_Date']),
  itemCode: const AsmxStringConverter().fromJson(json['Item_Code']),
  itemDescription: const AsmxStringConverter().fromJson(
    json['Item_Description'],
  ),
  qty: json['Qty'],
  approveQty: json['Approve_Qty'],
  uom: const AsmxStringConverter().fromJson(json['UOM']),
  rate: json['Rate'],
  amount: json['Amount'],
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$DcsApprovedDemandRowToJson(
  _DcsApprovedDemandRow instance,
) => <String, dynamic>{
  'PK_Id': instance.pkId,
  'Doc_Date': const AsmxStringConverter().toJson(instance.docDate),
  'Item_Code': const AsmxStringConverter().toJson(instance.itemCode),
  'Item_Description': const AsmxStringConverter().toJson(
    instance.itemDescription,
  ),
  'Qty': instance.qty,
  'Approve_Qty': instance.approveQty,
  'UOM': const AsmxStringConverter().toJson(instance.uom),
  'Rate': instance.rate,
  'Amount': instance.amount,
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_GetDcsAddDemandDataResponse _$GetDcsAddDemandDataResponseFromJson(
  Map<String, dynamic> json,
) => _GetDcsAddDemandDataResponse(
  result: const AsmxStringConverter().fromJson(json['Result']),
  demandDataList: (json['GetDCSAddDemandData'] as List<dynamic>?)
      ?.map((e) => DcsAddDemandDataItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$GetDcsAddDemandDataResponseToJson(
  _GetDcsAddDemandDataResponse instance,
) => <String, dynamic>{
  'Result': const AsmxStringConverter().toJson(instance.result),
  'GetDCSAddDemandData': instance.demandDataList,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_DcsAddDemandDataItem _$DcsAddDemandDataItemFromJson(
  Map<String, dynamic> json,
) => _DcsAddDemandDataItem(
  itemCode: const AsmxStringConverter().fromJson(json['ItemCode']),
  itemDesc: const AsmxStringConverter().fromJson(json['ItemDesc']),
  shortDescription: const AsmxStringConverter().fromJson(
    json['Short_Description'],
  ),
  uom: const AsmxStringConverter().fromJson(json['UOM']),
  rate: json['Rate'],
  priceCode: json['PriceCode'],
  qty: json['Qty'],
  amount: json['Amount'],
  demandPKId: json['DemandPK_Id'],
  status: json['Status'],
  approveQty: json['Approve_Qty'],
  imageUrl: const AsmxStringConverter().fromJson(json['ImageUrl']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$DcsAddDemandDataItemToJson(
  _DcsAddDemandDataItem instance,
) => <String, dynamic>{
  'ItemCode': const AsmxStringConverter().toJson(instance.itemCode),
  'ItemDesc': const AsmxStringConverter().toJson(instance.itemDesc),
  'Short_Description': const AsmxStringConverter().toJson(
    instance.shortDescription,
  ),
  'UOM': const AsmxStringConverter().toJson(instance.uom),
  'Rate': instance.rate,
  'PriceCode': instance.priceCode,
  'Qty': instance.qty,
  'Amount': instance.amount,
  'DemandPK_Id': instance.demandPKId,
  'Status': instance.status,
  'Approve_Qty': instance.approveQty,
  'ImageUrl': const AsmxStringConverter().toJson(instance.imageUrl),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_SaveDcsAddDemandResponse _$SaveDcsAddDemandResponseFromJson(
  Map<String, dynamic> json,
) => _SaveDcsAddDemandResponse(
  result: const AsmxStringConverter().fromJson(json['Result']),
  response: const AsmxStringConverter().fromJson(json['Response']),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$SaveDcsAddDemandResponseToJson(
  _SaveDcsAddDemandResponse instance,
) => <String, dynamic>{
  'Result': const AsmxStringConverter().toJson(instance.result),
  'Response': const AsmxStringConverter().toJson(instance.response),
  'Error': const AsmxStringConverter().toJson(instance.error),
};
