import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'product_medicine_models.freezed.dart';
part 'product_medicine_models.g.dart';

@freezed
abstract class ProductMedicineListResponse with _$ProductMedicineListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ProductMedicineListResponse({
    @JsonKey(name: 'MCCSaleRequestGetRegister') List<ProductMedicineRow>? rows,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _ProductMedicineListResponse;

  factory ProductMedicineListResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductMedicineListResponseFromJson(json);
}

@freezed
abstract class ProductMedicineRow with _$ProductMedicineRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ProductMedicineRow({
    @JsonKey(name: 'Doc_Code') String? docCode,
    @JsonKey(name: 'Doc_Date') String? docDate,
    @JsonKey(name: 'Item_Code') String? itemCode,
    @JsonKey(name: 'Item_Desc') String? itemDesc,
    @JsonKey(name: 'Short_Description') String? shortDescription,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'UOM') String? uom,
    @JsonKey(name: 'MP_Name') String? mpName,
    @JsonKey(name: 'MP_Code') String? mpCode,
    @JsonKey(name: 'Result') String? result,
  }) = _ProductMedicineRow;

  factory ProductMedicineRow.fromJson(Map<String, dynamic> json) =>
      _$ProductMedicineRowFromJson(json);
}

@freezed
abstract class ProductMedicineCatalogResponse
    with _$ProductMedicineCatalogResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ProductMedicineCatalogResponse({
    @JsonKey(name: 'Loving') List<ProductMedicineLoving>? loving,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _ProductMedicineCatalogResponse;

  factory ProductMedicineCatalogResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductMedicineCatalogResponseFromJson(json);
}

@freezed
abstract class ProductMedicineLoving with _$ProductMedicineLoving {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ProductMedicineLoving({
    @JsonKey(name: 'Response_MP') List<ProductMedicineMp>? farmers,
    @JsonKey(name: 'Response_Item') List<ProductMedicineItem>? items,
    @JsonKey(name: 'Result') bool? result,
  }) = _ProductMedicineLoving;

  factory ProductMedicineLoving.fromJson(Map<String, dynamic> json) =>
      _$ProductMedicineLovingFromJson(json);
}

@freezed
abstract class ProductMedicineMp with _$ProductMedicineMp {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ProductMedicineMp({
    @JsonKey(name: 'MP_Name') String? mpName,
    @JsonKey(name: 'MP_Code') String? mpCode,
    @JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,
    @JsonKey(name: 'Result') String? result,
  }) = _ProductMedicineMp;

  factory ProductMedicineMp.fromJson(Map<String, dynamic> json) =>
      _$ProductMedicineMpFromJson(json);
}

@freezed
abstract class ProductMedicineItem with _$ProductMedicineItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ProductMedicineItem({
    @JsonKey(name: 'Item_Desc') String? itemDesc,
    @JsonKey(name: 'Item_Code') String? itemCode,
    @JsonKey(name: 'UOM_Code') String? uomCode,
    @JsonKey(name: 'Short_Description') String? shortDescription,
    @JsonKey(name: 'Result') String? result,
  }) = _ProductMedicineItem;

  factory ProductMedicineItem.fromJson(Map<String, dynamic> json) =>
      _$ProductMedicineItemFromJson(json);
}

@freezed
abstract class ProductMedicineDetailResponse
    with _$ProductMedicineDetailResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ProductMedicineDetailResponse({
    @JsonKey(name: 'MCCSaleRequestGetData') List<ProductMedicineDetail>? data,
    @JsonKey(name: 'Error') String? error,
  }) = _ProductMedicineDetailResponse;

  factory ProductMedicineDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductMedicineDetailResponseFromJson(json);
}

@freezed
abstract class ProductMedicineDetail with _$ProductMedicineDetail {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ProductMedicineDetail({
    @JsonKey(name: 'Doc_Code') String? docCode,
    @JsonKey(name: 'Doc_Date') String? docDate,
    @JsonKey(name: 'MP_Name') String? mpName,
    @JsonKey(name: 'MP_Code') String? mpCode,
    @JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,
    @JsonKey(name: 'Item_Desc') String? itemDesc,
    @JsonKey(name: 'Item_Code') String? itemCode,
    @JsonKey(name: 'UOM') String? uom,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'Result') String? result,
  }) = _ProductMedicineDetail;

  factory ProductMedicineDetail.fromJson(Map<String, dynamic> json) =>
      _$ProductMedicineDetailFromJson(json);
}

@freezed
abstract class ProductMedicineSaveResponse with _$ProductMedicineSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ProductMedicineSaveResponse({
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Error') String? error,
  }) = _ProductMedicineSaveResponse;

  factory ProductMedicineSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductMedicineSaveResponseFromJson(json);
}
