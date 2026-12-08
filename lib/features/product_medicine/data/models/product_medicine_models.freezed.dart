// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_medicine_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductMedicineListResponse {

@JsonKey(name: 'MCCSaleRequestGetRegister') List<ProductMedicineRow>? get rows;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of ProductMedicineListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductMedicineListResponseCopyWith<ProductMedicineListResponse> get copyWith => _$ProductMedicineListResponseCopyWithImpl<ProductMedicineListResponse>(this as ProductMedicineListResponse, _$identity);

  /// Serializes this ProductMedicineListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductMedicineListResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),errorMsg);

@override
String toString() {
  return 'ProductMedicineListResponse(rows: $rows, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $ProductMedicineListResponseCopyWith<$Res>  {
  factory $ProductMedicineListResponseCopyWith(ProductMedicineListResponse value, $Res Function(ProductMedicineListResponse) _then) = _$ProductMedicineListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MCCSaleRequestGetRegister') List<ProductMedicineRow>? rows,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$ProductMedicineListResponseCopyWithImpl<$Res>
    implements $ProductMedicineListResponseCopyWith<$Res> {
  _$ProductMedicineListResponseCopyWithImpl(this._self, this._then);

  final ProductMedicineListResponse _self;
  final $Res Function(ProductMedicineListResponse) _then;

/// Create a copy of ProductMedicineListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<ProductMedicineRow>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductMedicineListResponse].
extension ProductMedicineListResponsePatterns on ProductMedicineListResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductMedicineListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductMedicineListResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductMedicineListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineListResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductMedicineListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineListResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCCSaleRequestGetRegister')  List<ProductMedicineRow>? rows, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductMedicineListResponse() when $default != null:
return $default(_that.rows,_that.errorMsg);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCCSaleRequestGetRegister')  List<ProductMedicineRow>? rows, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineListResponse():
return $default(_that.rows,_that.errorMsg);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MCCSaleRequestGetRegister')  List<ProductMedicineRow>? rows, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineListResponse() when $default != null:
return $default(_that.rows,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ProductMedicineListResponse implements ProductMedicineListResponse {
  const _ProductMedicineListResponse({@JsonKey(name: 'MCCSaleRequestGetRegister') final  List<ProductMedicineRow>? rows, @JsonKey(name: 'Error_Msg') this.errorMsg}): _rows = rows;
  factory _ProductMedicineListResponse.fromJson(Map<String, dynamic> json) => _$ProductMedicineListResponseFromJson(json);

 final  List<ProductMedicineRow>? _rows;
@override@JsonKey(name: 'MCCSaleRequestGetRegister') List<ProductMedicineRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of ProductMedicineListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductMedicineListResponseCopyWith<_ProductMedicineListResponse> get copyWith => __$ProductMedicineListResponseCopyWithImpl<_ProductMedicineListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductMedicineListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductMedicineListResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),errorMsg);

@override
String toString() {
  return 'ProductMedicineListResponse(rows: $rows, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$ProductMedicineListResponseCopyWith<$Res> implements $ProductMedicineListResponseCopyWith<$Res> {
  factory _$ProductMedicineListResponseCopyWith(_ProductMedicineListResponse value, $Res Function(_ProductMedicineListResponse) _then) = __$ProductMedicineListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MCCSaleRequestGetRegister') List<ProductMedicineRow>? rows,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$ProductMedicineListResponseCopyWithImpl<$Res>
    implements _$ProductMedicineListResponseCopyWith<$Res> {
  __$ProductMedicineListResponseCopyWithImpl(this._self, this._then);

  final _ProductMedicineListResponse _self;
  final $Res Function(_ProductMedicineListResponse) _then;

/// Create a copy of ProductMedicineListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? errorMsg = freezed,}) {
  return _then(_ProductMedicineListResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<ProductMedicineRow>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductMedicineRow {

@JsonKey(name: 'Doc_Code') String? get docCode;@JsonKey(name: 'Doc_Date') String? get docDate;@JsonKey(name: 'Item_Code') String? get itemCode;@JsonKey(name: 'Item_Desc') String? get itemDesc;@JsonKey(name: 'Short_Description') String? get shortDescription;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'UOM') String? get uom;@JsonKey(name: 'MP_Name') String? get mpName;@JsonKey(name: 'MP_Code') String? get mpCode;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ProductMedicineRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductMedicineRowCopyWith<ProductMedicineRow> get copyWith => _$ProductMedicineRowCopyWithImpl<ProductMedicineRow>(this as ProductMedicineRow, _$identity);

  /// Serializes this ProductMedicineRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductMedicineRow&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.uom, uom) || other.uom == uom)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,docDate,itemCode,itemDesc,shortDescription,qty,uom,mpName,mpCode,result);

@override
String toString() {
  return 'ProductMedicineRow(docCode: $docCode, docDate: $docDate, itemCode: $itemCode, itemDesc: $itemDesc, shortDescription: $shortDescription, qty: $qty, uom: $uom, mpName: $mpName, mpCode: $mpCode, result: $result)';
}


}

/// @nodoc
abstract mixin class $ProductMedicineRowCopyWith<$Res>  {
  factory $ProductMedicineRowCopyWith(ProductMedicineRow value, $Res Function(ProductMedicineRow) _then) = _$ProductMedicineRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Doc_Code') String? docCode,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'Item_Desc') String? itemDesc,@JsonKey(name: 'Short_Description') String? shortDescription,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ProductMedicineRowCopyWithImpl<$Res>
    implements $ProductMedicineRowCopyWith<$Res> {
  _$ProductMedicineRowCopyWithImpl(this._self, this._then);

  final ProductMedicineRow _self;
  final $Res Function(ProductMedicineRow) _then;

/// Create a copy of ProductMedicineRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? docCode = freezed,Object? docDate = freezed,Object? itemCode = freezed,Object? itemDesc = freezed,Object? shortDescription = freezed,Object? qty = freezed,Object? uom = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
docCode: freezed == docCode ? _self.docCode : docCode // ignore: cast_nullable_to_non_nullable
as String?,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductMedicineRow].
extension ProductMedicineRowPatterns on ProductMedicineRow {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductMedicineRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductMedicineRow() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductMedicineRow value)  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineRow():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductMedicineRow value)?  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineRow() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductMedicineRow() when $default != null:
return $default(_that.docCode,_that.docDate,_that.itemCode,_that.itemDesc,_that.shortDescription,_that.qty,_that.uom,_that.mpName,_that.mpCode,_that.result);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineRow():
return $default(_that.docCode,_that.docDate,_that.itemCode,_that.itemDesc,_that.shortDescription,_that.qty,_that.uom,_that.mpName,_that.mpCode,_that.result);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineRow() when $default != null:
return $default(_that.docCode,_that.docDate,_that.itemCode,_that.itemDesc,_that.shortDescription,_that.qty,_that.uom,_that.mpName,_that.mpCode,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ProductMedicineRow implements ProductMedicineRow {
  const _ProductMedicineRow({@JsonKey(name: 'Doc_Code') this.docCode, @JsonKey(name: 'Doc_Date') this.docDate, @JsonKey(name: 'Item_Code') this.itemCode, @JsonKey(name: 'Item_Desc') this.itemDesc, @JsonKey(name: 'Short_Description') this.shortDescription, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'UOM') this.uom, @JsonKey(name: 'MP_Name') this.mpName, @JsonKey(name: 'MP_Code') this.mpCode, @JsonKey(name: 'Result') this.result});
  factory _ProductMedicineRow.fromJson(Map<String, dynamic> json) => _$ProductMedicineRowFromJson(json);

@override@JsonKey(name: 'Doc_Code') final  String? docCode;
@override@JsonKey(name: 'Doc_Date') final  String? docDate;
@override@JsonKey(name: 'Item_Code') final  String? itemCode;
@override@JsonKey(name: 'Item_Desc') final  String? itemDesc;
@override@JsonKey(name: 'Short_Description') final  String? shortDescription;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'UOM') final  String? uom;
@override@JsonKey(name: 'MP_Name') final  String? mpName;
@override@JsonKey(name: 'MP_Code') final  String? mpCode;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ProductMedicineRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductMedicineRowCopyWith<_ProductMedicineRow> get copyWith => __$ProductMedicineRowCopyWithImpl<_ProductMedicineRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductMedicineRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductMedicineRow&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.uom, uom) || other.uom == uom)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,docDate,itemCode,itemDesc,shortDescription,qty,uom,mpName,mpCode,result);

@override
String toString() {
  return 'ProductMedicineRow(docCode: $docCode, docDate: $docDate, itemCode: $itemCode, itemDesc: $itemDesc, shortDescription: $shortDescription, qty: $qty, uom: $uom, mpName: $mpName, mpCode: $mpCode, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ProductMedicineRowCopyWith<$Res> implements $ProductMedicineRowCopyWith<$Res> {
  factory _$ProductMedicineRowCopyWith(_ProductMedicineRow value, $Res Function(_ProductMedicineRow) _then) = __$ProductMedicineRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Doc_Code') String? docCode,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'Item_Desc') String? itemDesc,@JsonKey(name: 'Short_Description') String? shortDescription,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ProductMedicineRowCopyWithImpl<$Res>
    implements _$ProductMedicineRowCopyWith<$Res> {
  __$ProductMedicineRowCopyWithImpl(this._self, this._then);

  final _ProductMedicineRow _self;
  final $Res Function(_ProductMedicineRow) _then;

/// Create a copy of ProductMedicineRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? docCode = freezed,Object? docDate = freezed,Object? itemCode = freezed,Object? itemDesc = freezed,Object? shortDescription = freezed,Object? qty = freezed,Object? uom = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? result = freezed,}) {
  return _then(_ProductMedicineRow(
docCode: freezed == docCode ? _self.docCode : docCode // ignore: cast_nullable_to_non_nullable
as String?,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductMedicineCatalogResponse {

@JsonKey(name: 'Loving') List<ProductMedicineLoving>? get loving;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of ProductMedicineCatalogResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductMedicineCatalogResponseCopyWith<ProductMedicineCatalogResponse> get copyWith => _$ProductMedicineCatalogResponseCopyWithImpl<ProductMedicineCatalogResponse>(this as ProductMedicineCatalogResponse, _$identity);

  /// Serializes this ProductMedicineCatalogResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductMedicineCatalogResponse&&const DeepCollectionEquality().equals(other.loving, loving)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving),errorMsg);

@override
String toString() {
  return 'ProductMedicineCatalogResponse(loving: $loving, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $ProductMedicineCatalogResponseCopyWith<$Res>  {
  factory $ProductMedicineCatalogResponseCopyWith(ProductMedicineCatalogResponse value, $Res Function(ProductMedicineCatalogResponse) _then) = _$ProductMedicineCatalogResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<ProductMedicineLoving>? loving,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$ProductMedicineCatalogResponseCopyWithImpl<$Res>
    implements $ProductMedicineCatalogResponseCopyWith<$Res> {
  _$ProductMedicineCatalogResponseCopyWithImpl(this._self, this._then);

  final ProductMedicineCatalogResponse _self;
  final $Res Function(ProductMedicineCatalogResponse) _then;

/// Create a copy of ProductMedicineCatalogResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<ProductMedicineLoving>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductMedicineCatalogResponse].
extension ProductMedicineCatalogResponsePatterns on ProductMedicineCatalogResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductMedicineCatalogResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductMedicineCatalogResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductMedicineCatalogResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineCatalogResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductMedicineCatalogResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineCatalogResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<ProductMedicineLoving>? loving, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductMedicineCatalogResponse() when $default != null:
return $default(_that.loving,_that.errorMsg);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<ProductMedicineLoving>? loving, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineCatalogResponse():
return $default(_that.loving,_that.errorMsg);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<ProductMedicineLoving>? loving, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineCatalogResponse() when $default != null:
return $default(_that.loving,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ProductMedicineCatalogResponse implements ProductMedicineCatalogResponse {
  const _ProductMedicineCatalogResponse({@JsonKey(name: 'Loving') final  List<ProductMedicineLoving>? loving, @JsonKey(name: 'Error_Msg') this.errorMsg}): _loving = loving;
  factory _ProductMedicineCatalogResponse.fromJson(Map<String, dynamic> json) => _$ProductMedicineCatalogResponseFromJson(json);

 final  List<ProductMedicineLoving>? _loving;
@override@JsonKey(name: 'Loving') List<ProductMedicineLoving>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of ProductMedicineCatalogResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductMedicineCatalogResponseCopyWith<_ProductMedicineCatalogResponse> get copyWith => __$ProductMedicineCatalogResponseCopyWithImpl<_ProductMedicineCatalogResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductMedicineCatalogResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductMedicineCatalogResponse&&const DeepCollectionEquality().equals(other._loving, _loving)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving),errorMsg);

@override
String toString() {
  return 'ProductMedicineCatalogResponse(loving: $loving, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$ProductMedicineCatalogResponseCopyWith<$Res> implements $ProductMedicineCatalogResponseCopyWith<$Res> {
  factory _$ProductMedicineCatalogResponseCopyWith(_ProductMedicineCatalogResponse value, $Res Function(_ProductMedicineCatalogResponse) _then) = __$ProductMedicineCatalogResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<ProductMedicineLoving>? loving,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$ProductMedicineCatalogResponseCopyWithImpl<$Res>
    implements _$ProductMedicineCatalogResponseCopyWith<$Res> {
  __$ProductMedicineCatalogResponseCopyWithImpl(this._self, this._then);

  final _ProductMedicineCatalogResponse _self;
  final $Res Function(_ProductMedicineCatalogResponse) _then;

/// Create a copy of ProductMedicineCatalogResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,Object? errorMsg = freezed,}) {
  return _then(_ProductMedicineCatalogResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<ProductMedicineLoving>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductMedicineLoving {

@JsonKey(name: 'Response_MP') List<ProductMedicineMp>? get farmers;@JsonKey(name: 'Response_Item') List<ProductMedicineItem>? get items;@JsonKey(name: 'Result') bool? get result;
/// Create a copy of ProductMedicineLoving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductMedicineLovingCopyWith<ProductMedicineLoving> get copyWith => _$ProductMedicineLovingCopyWithImpl<ProductMedicineLoving>(this as ProductMedicineLoving, _$identity);

  /// Serializes this ProductMedicineLoving to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductMedicineLoving&&const DeepCollectionEquality().equals(other.farmers, farmers)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(farmers),const DeepCollectionEquality().hash(items),result);

@override
String toString() {
  return 'ProductMedicineLoving(farmers: $farmers, items: $items, result: $result)';
}


}

/// @nodoc
abstract mixin class $ProductMedicineLovingCopyWith<$Res>  {
  factory $ProductMedicineLovingCopyWith(ProductMedicineLoving value, $Res Function(ProductMedicineLoving) _then) = _$ProductMedicineLovingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response_MP') List<ProductMedicineMp>? farmers,@JsonKey(name: 'Response_Item') List<ProductMedicineItem>? items,@JsonKey(name: 'Result') bool? result
});




}
/// @nodoc
class _$ProductMedicineLovingCopyWithImpl<$Res>
    implements $ProductMedicineLovingCopyWith<$Res> {
  _$ProductMedicineLovingCopyWithImpl(this._self, this._then);

  final ProductMedicineLoving _self;
  final $Res Function(ProductMedicineLoving) _then;

/// Create a copy of ProductMedicineLoving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? farmers = freezed,Object? items = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
farmers: freezed == farmers ? _self.farmers : farmers // ignore: cast_nullable_to_non_nullable
as List<ProductMedicineMp>?,items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ProductMedicineItem>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductMedicineLoving].
extension ProductMedicineLovingPatterns on ProductMedicineLoving {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductMedicineLoving value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductMedicineLoving() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductMedicineLoving value)  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineLoving():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductMedicineLoving value)?  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineLoving() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_MP')  List<ProductMedicineMp>? farmers, @JsonKey(name: 'Response_Item')  List<ProductMedicineItem>? items, @JsonKey(name: 'Result')  bool? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductMedicineLoving() when $default != null:
return $default(_that.farmers,_that.items,_that.result);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_MP')  List<ProductMedicineMp>? farmers, @JsonKey(name: 'Response_Item')  List<ProductMedicineItem>? items, @JsonKey(name: 'Result')  bool? result)  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineLoving():
return $default(_that.farmers,_that.items,_that.result);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response_MP')  List<ProductMedicineMp>? farmers, @JsonKey(name: 'Response_Item')  List<ProductMedicineItem>? items, @JsonKey(name: 'Result')  bool? result)?  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineLoving() when $default != null:
return $default(_that.farmers,_that.items,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ProductMedicineLoving implements ProductMedicineLoving {
  const _ProductMedicineLoving({@JsonKey(name: 'Response_MP') final  List<ProductMedicineMp>? farmers, @JsonKey(name: 'Response_Item') final  List<ProductMedicineItem>? items, @JsonKey(name: 'Result') this.result}): _farmers = farmers,_items = items;
  factory _ProductMedicineLoving.fromJson(Map<String, dynamic> json) => _$ProductMedicineLovingFromJson(json);

 final  List<ProductMedicineMp>? _farmers;
@override@JsonKey(name: 'Response_MP') List<ProductMedicineMp>? get farmers {
  final value = _farmers;
  if (value == null) return null;
  if (_farmers is EqualUnmodifiableListView) return _farmers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<ProductMedicineItem>? _items;
@override@JsonKey(name: 'Response_Item') List<ProductMedicineItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  bool? result;

/// Create a copy of ProductMedicineLoving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductMedicineLovingCopyWith<_ProductMedicineLoving> get copyWith => __$ProductMedicineLovingCopyWithImpl<_ProductMedicineLoving>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductMedicineLovingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductMedicineLoving&&const DeepCollectionEquality().equals(other._farmers, _farmers)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_farmers),const DeepCollectionEquality().hash(_items),result);

@override
String toString() {
  return 'ProductMedicineLoving(farmers: $farmers, items: $items, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ProductMedicineLovingCopyWith<$Res> implements $ProductMedicineLovingCopyWith<$Res> {
  factory _$ProductMedicineLovingCopyWith(_ProductMedicineLoving value, $Res Function(_ProductMedicineLoving) _then) = __$ProductMedicineLovingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response_MP') List<ProductMedicineMp>? farmers,@JsonKey(name: 'Response_Item') List<ProductMedicineItem>? items,@JsonKey(name: 'Result') bool? result
});




}
/// @nodoc
class __$ProductMedicineLovingCopyWithImpl<$Res>
    implements _$ProductMedicineLovingCopyWith<$Res> {
  __$ProductMedicineLovingCopyWithImpl(this._self, this._then);

  final _ProductMedicineLoving _self;
  final $Res Function(_ProductMedicineLoving) _then;

/// Create a copy of ProductMedicineLoving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? farmers = freezed,Object? items = freezed,Object? result = freezed,}) {
  return _then(_ProductMedicineLoving(
farmers: freezed == farmers ? _self._farmers : farmers // ignore: cast_nullable_to_non_nullable
as List<ProductMedicineMp>?,items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ProductMedicineItem>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$ProductMedicineMp {

@JsonKey(name: 'MP_Name') String? get mpName;@JsonKey(name: 'MP_Code') String? get mpCode;@JsonKey(name: 'MP_Code_VLC_Uploader') String? get mpCodeVlcUploader;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ProductMedicineMp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductMedicineMpCopyWith<ProductMedicineMp> get copyWith => _$ProductMedicineMpCopyWithImpl<ProductMedicineMp>(this as ProductMedicineMp, _$identity);

  /// Serializes this ProductMedicineMp to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductMedicineMp&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mpName,mpCode,mpCodeVlcUploader,result);

@override
String toString() {
  return 'ProductMedicineMp(mpName: $mpName, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, result: $result)';
}


}

/// @nodoc
abstract mixin class $ProductMedicineMpCopyWith<$Res>  {
  factory $ProductMedicineMpCopyWith(ProductMedicineMp value, $Res Function(ProductMedicineMp) _then) = _$ProductMedicineMpCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ProductMedicineMpCopyWithImpl<$Res>
    implements $ProductMedicineMpCopyWith<$Res> {
  _$ProductMedicineMpCopyWithImpl(this._self, this._then);

  final ProductMedicineMp _self;
  final $Res Function(ProductMedicineMp) _then;

/// Create a copy of ProductMedicineMp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mpName = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductMedicineMp].
extension ProductMedicineMpPatterns on ProductMedicineMp {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductMedicineMp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductMedicineMp() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductMedicineMp value)  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineMp():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductMedicineMp value)?  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineMp() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductMedicineMp() when $default != null:
return $default(_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.result);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineMp():
return $default(_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.result);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineMp() when $default != null:
return $default(_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ProductMedicineMp implements ProductMedicineMp {
  const _ProductMedicineMp({@JsonKey(name: 'MP_Name') this.mpName, @JsonKey(name: 'MP_Code') this.mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader') this.mpCodeVlcUploader, @JsonKey(name: 'Result') this.result});
  factory _ProductMedicineMp.fromJson(Map<String, dynamic> json) => _$ProductMedicineMpFromJson(json);

@override@JsonKey(name: 'MP_Name') final  String? mpName;
@override@JsonKey(name: 'MP_Code') final  String? mpCode;
@override@JsonKey(name: 'MP_Code_VLC_Uploader') final  String? mpCodeVlcUploader;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ProductMedicineMp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductMedicineMpCopyWith<_ProductMedicineMp> get copyWith => __$ProductMedicineMpCopyWithImpl<_ProductMedicineMp>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductMedicineMpToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductMedicineMp&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mpName,mpCode,mpCodeVlcUploader,result);

@override
String toString() {
  return 'ProductMedicineMp(mpName: $mpName, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ProductMedicineMpCopyWith<$Res> implements $ProductMedicineMpCopyWith<$Res> {
  factory _$ProductMedicineMpCopyWith(_ProductMedicineMp value, $Res Function(_ProductMedicineMp) _then) = __$ProductMedicineMpCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ProductMedicineMpCopyWithImpl<$Res>
    implements _$ProductMedicineMpCopyWith<$Res> {
  __$ProductMedicineMpCopyWithImpl(this._self, this._then);

  final _ProductMedicineMp _self;
  final $Res Function(_ProductMedicineMp) _then;

/// Create a copy of ProductMedicineMp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mpName = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? result = freezed,}) {
  return _then(_ProductMedicineMp(
mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductMedicineItem {

@JsonKey(name: 'Item_Desc') String? get itemDesc;@JsonKey(name: 'Item_Code') String? get itemCode;@JsonKey(name: 'UOM_Code') String? get uomCode;@JsonKey(name: 'Short_Description') String? get shortDescription;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ProductMedicineItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductMedicineItemCopyWith<ProductMedicineItem> get copyWith => _$ProductMedicineItemCopyWithImpl<ProductMedicineItem>(this as ProductMedicineItem, _$identity);

  /// Serializes this ProductMedicineItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductMedicineItem&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.uomCode, uomCode) || other.uomCode == uomCode)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemDesc,itemCode,uomCode,shortDescription,result);

@override
String toString() {
  return 'ProductMedicineItem(itemDesc: $itemDesc, itemCode: $itemCode, uomCode: $uomCode, shortDescription: $shortDescription, result: $result)';
}


}

/// @nodoc
abstract mixin class $ProductMedicineItemCopyWith<$Res>  {
  factory $ProductMedicineItemCopyWith(ProductMedicineItem value, $Res Function(ProductMedicineItem) _then) = _$ProductMedicineItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Item_Desc') String? itemDesc,@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'UOM_Code') String? uomCode,@JsonKey(name: 'Short_Description') String? shortDescription,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ProductMedicineItemCopyWithImpl<$Res>
    implements $ProductMedicineItemCopyWith<$Res> {
  _$ProductMedicineItemCopyWithImpl(this._self, this._then);

  final ProductMedicineItem _self;
  final $Res Function(ProductMedicineItem) _then;

/// Create a copy of ProductMedicineItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemDesc = freezed,Object? itemCode = freezed,Object? uomCode = freezed,Object? shortDescription = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,uomCode: freezed == uomCode ? _self.uomCode : uomCode // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductMedicineItem].
extension ProductMedicineItemPatterns on ProductMedicineItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductMedicineItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductMedicineItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductMedicineItem value)  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductMedicineItem value)?  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductMedicineItem() when $default != null:
return $default(_that.itemDesc,_that.itemCode,_that.uomCode,_that.shortDescription,_that.result);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineItem():
return $default(_that.itemDesc,_that.itemCode,_that.uomCode,_that.shortDescription,_that.result);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineItem() when $default != null:
return $default(_that.itemDesc,_that.itemCode,_that.uomCode,_that.shortDescription,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ProductMedicineItem implements ProductMedicineItem {
  const _ProductMedicineItem({@JsonKey(name: 'Item_Desc') this.itemDesc, @JsonKey(name: 'Item_Code') this.itemCode, @JsonKey(name: 'UOM_Code') this.uomCode, @JsonKey(name: 'Short_Description') this.shortDescription, @JsonKey(name: 'Result') this.result});
  factory _ProductMedicineItem.fromJson(Map<String, dynamic> json) => _$ProductMedicineItemFromJson(json);

@override@JsonKey(name: 'Item_Desc') final  String? itemDesc;
@override@JsonKey(name: 'Item_Code') final  String? itemCode;
@override@JsonKey(name: 'UOM_Code') final  String? uomCode;
@override@JsonKey(name: 'Short_Description') final  String? shortDescription;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ProductMedicineItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductMedicineItemCopyWith<_ProductMedicineItem> get copyWith => __$ProductMedicineItemCopyWithImpl<_ProductMedicineItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductMedicineItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductMedicineItem&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.uomCode, uomCode) || other.uomCode == uomCode)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemDesc,itemCode,uomCode,shortDescription,result);

@override
String toString() {
  return 'ProductMedicineItem(itemDesc: $itemDesc, itemCode: $itemCode, uomCode: $uomCode, shortDescription: $shortDescription, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ProductMedicineItemCopyWith<$Res> implements $ProductMedicineItemCopyWith<$Res> {
  factory _$ProductMedicineItemCopyWith(_ProductMedicineItem value, $Res Function(_ProductMedicineItem) _then) = __$ProductMedicineItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Item_Desc') String? itemDesc,@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'UOM_Code') String? uomCode,@JsonKey(name: 'Short_Description') String? shortDescription,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ProductMedicineItemCopyWithImpl<$Res>
    implements _$ProductMedicineItemCopyWith<$Res> {
  __$ProductMedicineItemCopyWithImpl(this._self, this._then);

  final _ProductMedicineItem _self;
  final $Res Function(_ProductMedicineItem) _then;

/// Create a copy of ProductMedicineItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemDesc = freezed,Object? itemCode = freezed,Object? uomCode = freezed,Object? shortDescription = freezed,Object? result = freezed,}) {
  return _then(_ProductMedicineItem(
itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,uomCode: freezed == uomCode ? _self.uomCode : uomCode // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductMedicineDetailResponse {

@JsonKey(name: 'MCCSaleRequestGetData') List<ProductMedicineDetail>? get data;@JsonKey(name: 'Error') String? get error;
/// Create a copy of ProductMedicineDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductMedicineDetailResponseCopyWith<ProductMedicineDetailResponse> get copyWith => _$ProductMedicineDetailResponseCopyWithImpl<ProductMedicineDetailResponse>(this as ProductMedicineDetailResponse, _$identity);

  /// Serializes this ProductMedicineDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductMedicineDetailResponse&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),error);

@override
String toString() {
  return 'ProductMedicineDetailResponse(data: $data, error: $error)';
}


}

/// @nodoc
abstract mixin class $ProductMedicineDetailResponseCopyWith<$Res>  {
  factory $ProductMedicineDetailResponseCopyWith(ProductMedicineDetailResponse value, $Res Function(ProductMedicineDetailResponse) _then) = _$ProductMedicineDetailResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MCCSaleRequestGetData') List<ProductMedicineDetail>? data,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$ProductMedicineDetailResponseCopyWithImpl<$Res>
    implements $ProductMedicineDetailResponseCopyWith<$Res> {
  _$ProductMedicineDetailResponseCopyWithImpl(this._self, this._then);

  final ProductMedicineDetailResponse _self;
  final $Res Function(ProductMedicineDetailResponse) _then;

/// Create a copy of ProductMedicineDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<ProductMedicineDetail>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductMedicineDetailResponse].
extension ProductMedicineDetailResponsePatterns on ProductMedicineDetailResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductMedicineDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductMedicineDetailResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductMedicineDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineDetailResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductMedicineDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineDetailResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCCSaleRequestGetData')  List<ProductMedicineDetail>? data, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductMedicineDetailResponse() when $default != null:
return $default(_that.data,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCCSaleRequestGetData')  List<ProductMedicineDetail>? data, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineDetailResponse():
return $default(_that.data,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MCCSaleRequestGetData')  List<ProductMedicineDetail>? data, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineDetailResponse() when $default != null:
return $default(_that.data,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ProductMedicineDetailResponse implements ProductMedicineDetailResponse {
  const _ProductMedicineDetailResponse({@JsonKey(name: 'MCCSaleRequestGetData') final  List<ProductMedicineDetail>? data, @JsonKey(name: 'Error') this.error}): _data = data;
  factory _ProductMedicineDetailResponse.fromJson(Map<String, dynamic> json) => _$ProductMedicineDetailResponseFromJson(json);

 final  List<ProductMedicineDetail>? _data;
@override@JsonKey(name: 'MCCSaleRequestGetData') List<ProductMedicineDetail>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of ProductMedicineDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductMedicineDetailResponseCopyWith<_ProductMedicineDetailResponse> get copyWith => __$ProductMedicineDetailResponseCopyWithImpl<_ProductMedicineDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductMedicineDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductMedicineDetailResponse&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),error);

@override
String toString() {
  return 'ProductMedicineDetailResponse(data: $data, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ProductMedicineDetailResponseCopyWith<$Res> implements $ProductMedicineDetailResponseCopyWith<$Res> {
  factory _$ProductMedicineDetailResponseCopyWith(_ProductMedicineDetailResponse value, $Res Function(_ProductMedicineDetailResponse) _then) = __$ProductMedicineDetailResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MCCSaleRequestGetData') List<ProductMedicineDetail>? data,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$ProductMedicineDetailResponseCopyWithImpl<$Res>
    implements _$ProductMedicineDetailResponseCopyWith<$Res> {
  __$ProductMedicineDetailResponseCopyWithImpl(this._self, this._then);

  final _ProductMedicineDetailResponse _self;
  final $Res Function(_ProductMedicineDetailResponse) _then;

/// Create a copy of ProductMedicineDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? error = freezed,}) {
  return _then(_ProductMedicineDetailResponse(
data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<ProductMedicineDetail>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductMedicineDetail {

@JsonKey(name: 'Doc_Code') String? get docCode;@JsonKey(name: 'Doc_Date') String? get docDate;@JsonKey(name: 'MP_Name') String? get mpName;@JsonKey(name: 'MP_Code') String? get mpCode;@JsonKey(name: 'MP_Code_VLC_Uploader') String? get mpCodeVlcUploader;@JsonKey(name: 'Item_Desc') String? get itemDesc;@JsonKey(name: 'Item_Code') String? get itemCode;@JsonKey(name: 'UOM') String? get uom;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ProductMedicineDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductMedicineDetailCopyWith<ProductMedicineDetail> get copyWith => _$ProductMedicineDetailCopyWithImpl<ProductMedicineDetail>(this as ProductMedicineDetail, _$identity);

  /// Serializes this ProductMedicineDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductMedicineDetail&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.uom, uom) || other.uom == uom)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,docDate,mpName,mpCode,mpCodeVlcUploader,itemDesc,itemCode,uom,qty,result);

@override
String toString() {
  return 'ProductMedicineDetail(docCode: $docCode, docDate: $docDate, mpName: $mpName, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, itemDesc: $itemDesc, itemCode: $itemCode, uom: $uom, qty: $qty, result: $result)';
}


}

/// @nodoc
abstract mixin class $ProductMedicineDetailCopyWith<$Res>  {
  factory $ProductMedicineDetailCopyWith(ProductMedicineDetail value, $Res Function(ProductMedicineDetail) _then) = _$ProductMedicineDetailCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Doc_Code') String? docCode,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Item_Desc') String? itemDesc,@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ProductMedicineDetailCopyWithImpl<$Res>
    implements $ProductMedicineDetailCopyWith<$Res> {
  _$ProductMedicineDetailCopyWithImpl(this._self, this._then);

  final ProductMedicineDetail _self;
  final $Res Function(ProductMedicineDetail) _then;

/// Create a copy of ProductMedicineDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? docCode = freezed,Object? docDate = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? itemDesc = freezed,Object? itemCode = freezed,Object? uom = freezed,Object? qty = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
docCode: freezed == docCode ? _self.docCode : docCode // ignore: cast_nullable_to_non_nullable
as String?,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductMedicineDetail].
extension ProductMedicineDetailPatterns on ProductMedicineDetail {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductMedicineDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductMedicineDetail() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductMedicineDetail value)  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineDetail():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductMedicineDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineDetail() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductMedicineDetail() when $default != null:
return $default(_that.docCode,_that.docDate,_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.itemDesc,_that.itemCode,_that.uom,_that.qty,_that.result);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineDetail():
return $default(_that.docCode,_that.docDate,_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.itemDesc,_that.itemCode,_that.uom,_that.qty,_that.result);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineDetail() when $default != null:
return $default(_that.docCode,_that.docDate,_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.itemDesc,_that.itemCode,_that.uom,_that.qty,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ProductMedicineDetail implements ProductMedicineDetail {
  const _ProductMedicineDetail({@JsonKey(name: 'Doc_Code') this.docCode, @JsonKey(name: 'Doc_Date') this.docDate, @JsonKey(name: 'MP_Name') this.mpName, @JsonKey(name: 'MP_Code') this.mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader') this.mpCodeVlcUploader, @JsonKey(name: 'Item_Desc') this.itemDesc, @JsonKey(name: 'Item_Code') this.itemCode, @JsonKey(name: 'UOM') this.uom, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'Result') this.result});
  factory _ProductMedicineDetail.fromJson(Map<String, dynamic> json) => _$ProductMedicineDetailFromJson(json);

@override@JsonKey(name: 'Doc_Code') final  String? docCode;
@override@JsonKey(name: 'Doc_Date') final  String? docDate;
@override@JsonKey(name: 'MP_Name') final  String? mpName;
@override@JsonKey(name: 'MP_Code') final  String? mpCode;
@override@JsonKey(name: 'MP_Code_VLC_Uploader') final  String? mpCodeVlcUploader;
@override@JsonKey(name: 'Item_Desc') final  String? itemDesc;
@override@JsonKey(name: 'Item_Code') final  String? itemCode;
@override@JsonKey(name: 'UOM') final  String? uom;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ProductMedicineDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductMedicineDetailCopyWith<_ProductMedicineDetail> get copyWith => __$ProductMedicineDetailCopyWithImpl<_ProductMedicineDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductMedicineDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductMedicineDetail&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.uom, uom) || other.uom == uom)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,docDate,mpName,mpCode,mpCodeVlcUploader,itemDesc,itemCode,uom,qty,result);

@override
String toString() {
  return 'ProductMedicineDetail(docCode: $docCode, docDate: $docDate, mpName: $mpName, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, itemDesc: $itemDesc, itemCode: $itemCode, uom: $uom, qty: $qty, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ProductMedicineDetailCopyWith<$Res> implements $ProductMedicineDetailCopyWith<$Res> {
  factory _$ProductMedicineDetailCopyWith(_ProductMedicineDetail value, $Res Function(_ProductMedicineDetail) _then) = __$ProductMedicineDetailCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Doc_Code') String? docCode,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Item_Desc') String? itemDesc,@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ProductMedicineDetailCopyWithImpl<$Res>
    implements _$ProductMedicineDetailCopyWith<$Res> {
  __$ProductMedicineDetailCopyWithImpl(this._self, this._then);

  final _ProductMedicineDetail _self;
  final $Res Function(_ProductMedicineDetail) _then;

/// Create a copy of ProductMedicineDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? docCode = freezed,Object? docDate = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? itemDesc = freezed,Object? itemCode = freezed,Object? uom = freezed,Object? qty = freezed,Object? result = freezed,}) {
  return _then(_ProductMedicineDetail(
docCode: freezed == docCode ? _self.docCode : docCode // ignore: cast_nullable_to_non_nullable
as String?,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductMedicineSaveResponse {

@JsonKey(name: 'Response') String? get response;@JsonKey(name: 'Error') String? get error;
/// Create a copy of ProductMedicineSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductMedicineSaveResponseCopyWith<ProductMedicineSaveResponse> get copyWith => _$ProductMedicineSaveResponseCopyWithImpl<ProductMedicineSaveResponse>(this as ProductMedicineSaveResponse, _$identity);

  /// Serializes this ProductMedicineSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductMedicineSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'ProductMedicineSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $ProductMedicineSaveResponseCopyWith<$Res>  {
  factory $ProductMedicineSaveResponseCopyWith(ProductMedicineSaveResponse value, $Res Function(ProductMedicineSaveResponse) _then) = _$ProductMedicineSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$ProductMedicineSaveResponseCopyWithImpl<$Res>
    implements $ProductMedicineSaveResponseCopyWith<$Res> {
  _$ProductMedicineSaveResponseCopyWithImpl(this._self, this._then);

  final ProductMedicineSaveResponse _self;
  final $Res Function(ProductMedicineSaveResponse) _then;

/// Create a copy of ProductMedicineSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductMedicineSaveResponse].
extension ProductMedicineSaveResponsePatterns on ProductMedicineSaveResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductMedicineSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductMedicineSaveResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductMedicineSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineSaveResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductMedicineSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductMedicineSaveResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductMedicineSaveResponse() when $default != null:
return $default(_that.response,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineSaveResponse():
return $default(_that.response,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ProductMedicineSaveResponse() when $default != null:
return $default(_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ProductMedicineSaveResponse implements ProductMedicineSaveResponse {
  const _ProductMedicineSaveResponse({@JsonKey(name: 'Response') this.response, @JsonKey(name: 'Error') this.error});
  factory _ProductMedicineSaveResponse.fromJson(Map<String, dynamic> json) => _$ProductMedicineSaveResponseFromJson(json);

@override@JsonKey(name: 'Response') final  String? response;
@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of ProductMedicineSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductMedicineSaveResponseCopyWith<_ProductMedicineSaveResponse> get copyWith => __$ProductMedicineSaveResponseCopyWithImpl<_ProductMedicineSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductMedicineSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductMedicineSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'ProductMedicineSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ProductMedicineSaveResponseCopyWith<$Res> implements $ProductMedicineSaveResponseCopyWith<$Res> {
  factory _$ProductMedicineSaveResponseCopyWith(_ProductMedicineSaveResponse value, $Res Function(_ProductMedicineSaveResponse) _then) = __$ProductMedicineSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$ProductMedicineSaveResponseCopyWithImpl<$Res>
    implements _$ProductMedicineSaveResponseCopyWith<$Res> {
  __$ProductMedicineSaveResponseCopyWithImpl(this._self, this._then);

  final _ProductMedicineSaveResponse _self;
  final $Res Function(_ProductMedicineSaveResponse) _then;

/// Create a copy of ProductMedicineSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_ProductMedicineSaveResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
