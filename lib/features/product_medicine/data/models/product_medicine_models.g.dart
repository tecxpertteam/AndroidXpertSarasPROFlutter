// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_medicine_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductMedicineListResponse _$ProductMedicineListResponseFromJson(
  Map<String, dynamic> json,
) => _ProductMedicineListResponse(
  rows: (json['MCCSaleRequestGetRegister'] as List<dynamic>?)
      ?.map((e) => ProductMedicineRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$ProductMedicineListResponseToJson(
  _ProductMedicineListResponse instance,
) => <String, dynamic>{
  'MCCSaleRequestGetRegister': instance.rows,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_ProductMedicineRow _$ProductMedicineRowFromJson(Map<String, dynamic> json) =>
    _ProductMedicineRow(
      docCode: const AsmxStringConverter().fromJson(json['Doc_Code']),
      docDate: const AsmxStringConverter().fromJson(json['Doc_Date']),
      itemCode: const AsmxStringConverter().fromJson(json['Item_Code']),
      itemDesc: const AsmxStringConverter().fromJson(json['Item_Desc']),
      shortDescription: const AsmxStringConverter().fromJson(
        json['Short_Description'],
      ),
      qty: const AsmxStringConverter().fromJson(json['Qty']),
      uom: const AsmxStringConverter().fromJson(json['UOM']),
      mpName: const AsmxStringConverter().fromJson(json['MP_Name']),
      mpCode: const AsmxStringConverter().fromJson(json['MP_Code']),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$ProductMedicineRowToJson(_ProductMedicineRow instance) =>
    <String, dynamic>{
      'Doc_Code': const AsmxStringConverter().toJson(instance.docCode),
      'Doc_Date': const AsmxStringConverter().toJson(instance.docDate),
      'Item_Code': const AsmxStringConverter().toJson(instance.itemCode),
      'Item_Desc': const AsmxStringConverter().toJson(instance.itemDesc),
      'Short_Description': const AsmxStringConverter().toJson(
        instance.shortDescription,
      ),
      'Qty': const AsmxStringConverter().toJson(instance.qty),
      'UOM': const AsmxStringConverter().toJson(instance.uom),
      'MP_Name': const AsmxStringConverter().toJson(instance.mpName),
      'MP_Code': const AsmxStringConverter().toJson(instance.mpCode),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_ProductMedicineCatalogResponse _$ProductMedicineCatalogResponseFromJson(
  Map<String, dynamic> json,
) => _ProductMedicineCatalogResponse(
  loving: (json['Loving'] as List<dynamic>?)
      ?.map((e) => ProductMedicineLoving.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorMsg: const AsmxStringConverter().fromJson(json['Error_Msg']),
);

Map<String, dynamic> _$ProductMedicineCatalogResponseToJson(
  _ProductMedicineCatalogResponse instance,
) => <String, dynamic>{
  'Loving': instance.loving,
  'Error_Msg': const AsmxStringConverter().toJson(instance.errorMsg),
};

_ProductMedicineLoving _$ProductMedicineLovingFromJson(
  Map<String, dynamic> json,
) => _ProductMedicineLoving(
  farmers: (json['Response_MP'] as List<dynamic>?)
      ?.map((e) => ProductMedicineMp.fromJson(e as Map<String, dynamic>))
      .toList(),
  items: (json['Response_Item'] as List<dynamic>?)
      ?.map((e) => ProductMedicineItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  result: const AsmxBoolConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$ProductMedicineLovingToJson(
  _ProductMedicineLoving instance,
) => <String, dynamic>{
  'Response_MP': instance.farmers,
  'Response_Item': instance.items,
  'Result': const AsmxBoolConverter().toJson(instance.result),
};

_ProductMedicineMp _$ProductMedicineMpFromJson(Map<String, dynamic> json) =>
    _ProductMedicineMp(
      mpName: const AsmxStringConverter().fromJson(json['MP_Name']),
      mpCode: const AsmxStringConverter().fromJson(json['MP_Code']),
      mpCodeVlcUploader: const AsmxStringConverter().fromJson(
        json['MP_Code_VLC_Uploader'],
      ),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$ProductMedicineMpToJson(_ProductMedicineMp instance) =>
    <String, dynamic>{
      'MP_Name': const AsmxStringConverter().toJson(instance.mpName),
      'MP_Code': const AsmxStringConverter().toJson(instance.mpCode),
      'MP_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.mpCodeVlcUploader,
      ),
      'Result': const AsmxStringConverter().toJson(instance.result),
    };

_ProductMedicineItem _$ProductMedicineItemFromJson(Map<String, dynamic> json) =>
    _ProductMedicineItem(
      itemDesc: const AsmxStringConverter().fromJson(json['Item_Desc']),
      itemCode: const AsmxStringConverter().fromJson(json['Item_Code']),
      uomCode: const AsmxStringConverter().fromJson(json['UOM_Code']),
      shortDescription: const AsmxStringConverter().fromJson(
        json['Short_Description'],
      ),
      result: const AsmxStringConverter().fromJson(json['Result']),
    );

Map<String, dynamic> _$ProductMedicineItemToJson(
  _ProductMedicineItem instance,
) => <String, dynamic>{
  'Item_Desc': const AsmxStringConverter().toJson(instance.itemDesc),
  'Item_Code': const AsmxStringConverter().toJson(instance.itemCode),
  'UOM_Code': const AsmxStringConverter().toJson(instance.uomCode),
  'Short_Description': const AsmxStringConverter().toJson(
    instance.shortDescription,
  ),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_ProductMedicineDetailResponse _$ProductMedicineDetailResponseFromJson(
  Map<String, dynamic> json,
) => _ProductMedicineDetailResponse(
  data: (json['MCCSaleRequestGetData'] as List<dynamic>?)
      ?.map((e) => ProductMedicineDetail.fromJson(e as Map<String, dynamic>))
      .toList(),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$ProductMedicineDetailResponseToJson(
  _ProductMedicineDetailResponse instance,
) => <String, dynamic>{
  'MCCSaleRequestGetData': instance.data,
  'Error': const AsmxStringConverter().toJson(instance.error),
};

_ProductMedicineDetail _$ProductMedicineDetailFromJson(
  Map<String, dynamic> json,
) => _ProductMedicineDetail(
  docCode: const AsmxStringConverter().fromJson(json['Doc_Code']),
  docDate: const AsmxStringConverter().fromJson(json['Doc_Date']),
  mpName: const AsmxStringConverter().fromJson(json['MP_Name']),
  mpCode: const AsmxStringConverter().fromJson(json['MP_Code']),
  mpCodeVlcUploader: const AsmxStringConverter().fromJson(
    json['MP_Code_VLC_Uploader'],
  ),
  itemDesc: const AsmxStringConverter().fromJson(json['Item_Desc']),
  itemCode: const AsmxStringConverter().fromJson(json['Item_Code']),
  uom: const AsmxStringConverter().fromJson(json['UOM']),
  qty: const AsmxStringConverter().fromJson(json['Qty']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$ProductMedicineDetailToJson(
  _ProductMedicineDetail instance,
) => <String, dynamic>{
  'Doc_Code': const AsmxStringConverter().toJson(instance.docCode),
  'Doc_Date': const AsmxStringConverter().toJson(instance.docDate),
  'MP_Name': const AsmxStringConverter().toJson(instance.mpName),
  'MP_Code': const AsmxStringConverter().toJson(instance.mpCode),
  'MP_Code_VLC_Uploader': const AsmxStringConverter().toJson(
    instance.mpCodeVlcUploader,
  ),
  'Item_Desc': const AsmxStringConverter().toJson(instance.itemDesc),
  'Item_Code': const AsmxStringConverter().toJson(instance.itemCode),
  'UOM': const AsmxStringConverter().toJson(instance.uom),
  'Qty': const AsmxStringConverter().toJson(instance.qty),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_ProductMedicineSaveResponse _$ProductMedicineSaveResponseFromJson(
  Map<String, dynamic> json,
) => _ProductMedicineSaveResponse(
  response: const AsmxStringConverter().fromJson(json['Response']),
  error: const AsmxStringConverter().fromJson(json['Error']),
);

Map<String, dynamic> _$ProductMedicineSaveResponseToJson(
  _ProductMedicineSaveResponse instance,
) => <String, dynamic>{
  'Response': const AsmxStringConverter().toJson(instance.response),
  'Error': const AsmxStringConverter().toJson(instance.error),
};
