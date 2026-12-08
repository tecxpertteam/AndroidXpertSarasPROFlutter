// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_status_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductStatusResponse {

@JsonKey(name: 'MCCSaleRequestProductStatus') List<ProductStatusRow>? get rows;
/// Create a copy of ProductStatusResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductStatusResponseCopyWith<ProductStatusResponse> get copyWith => _$ProductStatusResponseCopyWithImpl<ProductStatusResponse>(this as ProductStatusResponse, _$identity);

  /// Serializes this ProductStatusResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductStatusResponse&&const DeepCollectionEquality().equals(other.rows, rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows));

@override
String toString() {
  return 'ProductStatusResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class $ProductStatusResponseCopyWith<$Res>  {
  factory $ProductStatusResponseCopyWith(ProductStatusResponse value, $Res Function(ProductStatusResponse) _then) = _$ProductStatusResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MCCSaleRequestProductStatus') List<ProductStatusRow>? rows
});




}
/// @nodoc
class _$ProductStatusResponseCopyWithImpl<$Res>
    implements $ProductStatusResponseCopyWith<$Res> {
  _$ProductStatusResponseCopyWithImpl(this._self, this._then);

  final ProductStatusResponse _self;
  final $Res Function(ProductStatusResponse) _then;

/// Create a copy of ProductStatusResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<ProductStatusRow>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductStatusResponse].
extension ProductStatusResponsePatterns on ProductStatusResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductStatusResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductStatusResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductStatusResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductStatusResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductStatusResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductStatusResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCCSaleRequestProductStatus')  List<ProductStatusRow>? rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductStatusResponse() when $default != null:
return $default(_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCCSaleRequestProductStatus')  List<ProductStatusRow>? rows)  $default,) {final _that = this;
switch (_that) {
case _ProductStatusResponse():
return $default(_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MCCSaleRequestProductStatus')  List<ProductStatusRow>? rows)?  $default,) {final _that = this;
switch (_that) {
case _ProductStatusResponse() when $default != null:
return $default(_that.rows);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ProductStatusResponse implements ProductStatusResponse {
  const _ProductStatusResponse({@JsonKey(name: 'MCCSaleRequestProductStatus') final  List<ProductStatusRow>? rows}): _rows = rows;
  factory _ProductStatusResponse.fromJson(Map<String, dynamic> json) => _$ProductStatusResponseFromJson(json);

 final  List<ProductStatusRow>? _rows;
@override@JsonKey(name: 'MCCSaleRequestProductStatus') List<ProductStatusRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ProductStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductStatusResponseCopyWith<_ProductStatusResponse> get copyWith => __$ProductStatusResponseCopyWithImpl<_ProductStatusResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductStatusResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductStatusResponse&&const DeepCollectionEquality().equals(other._rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'ProductStatusResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$ProductStatusResponseCopyWith<$Res> implements $ProductStatusResponseCopyWith<$Res> {
  factory _$ProductStatusResponseCopyWith(_ProductStatusResponse value, $Res Function(_ProductStatusResponse) _then) = __$ProductStatusResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MCCSaleRequestProductStatus') List<ProductStatusRow>? rows
});




}
/// @nodoc
class __$ProductStatusResponseCopyWithImpl<$Res>
    implements _$ProductStatusResponseCopyWith<$Res> {
  __$ProductStatusResponseCopyWithImpl(this._self, this._then);

  final _ProductStatusResponse _self;
  final $Res Function(_ProductStatusResponse) _then;

/// Create a copy of ProductStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,}) {
  return _then(_ProductStatusResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<ProductStatusRow>?,
  ));
}


}


/// @nodoc
mixin _$ProductStatusRow {

@JsonKey(name: 'Item_Code') String? get itemCode;@JsonKey(name: 'Item_Desc') String? get itemDesc;@JsonKey(name: 'UOM_Code') String? get uomCode;@JsonKey(name: 'SaleQty') String? get saleQty;@JsonKey(name: 'RequestQty') String? get requestQty;@JsonKey(name: 'BalanceQty') String? get balanceQty;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ProductStatusRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductStatusRowCopyWith<ProductStatusRow> get copyWith => _$ProductStatusRowCopyWithImpl<ProductStatusRow>(this as ProductStatusRow, _$identity);

  /// Serializes this ProductStatusRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductStatusRow&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.uomCode, uomCode) || other.uomCode == uomCode)&&(identical(other.saleQty, saleQty) || other.saleQty == saleQty)&&(identical(other.requestQty, requestQty) || other.requestQty == requestQty)&&(identical(other.balanceQty, balanceQty) || other.balanceQty == balanceQty)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemCode,itemDesc,uomCode,saleQty,requestQty,balanceQty,result);

@override
String toString() {
  return 'ProductStatusRow(itemCode: $itemCode, itemDesc: $itemDesc, uomCode: $uomCode, saleQty: $saleQty, requestQty: $requestQty, balanceQty: $balanceQty, result: $result)';
}


}

/// @nodoc
abstract mixin class $ProductStatusRowCopyWith<$Res>  {
  factory $ProductStatusRowCopyWith(ProductStatusRow value, $Res Function(ProductStatusRow) _then) = _$ProductStatusRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'Item_Desc') String? itemDesc,@JsonKey(name: 'UOM_Code') String? uomCode,@JsonKey(name: 'SaleQty') String? saleQty,@JsonKey(name: 'RequestQty') String? requestQty,@JsonKey(name: 'BalanceQty') String? balanceQty,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ProductStatusRowCopyWithImpl<$Res>
    implements $ProductStatusRowCopyWith<$Res> {
  _$ProductStatusRowCopyWithImpl(this._self, this._then);

  final ProductStatusRow _self;
  final $Res Function(ProductStatusRow) _then;

/// Create a copy of ProductStatusRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemCode = freezed,Object? itemDesc = freezed,Object? uomCode = freezed,Object? saleQty = freezed,Object? requestQty = freezed,Object? balanceQty = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,uomCode: freezed == uomCode ? _self.uomCode : uomCode // ignore: cast_nullable_to_non_nullable
as String?,saleQty: freezed == saleQty ? _self.saleQty : saleQty // ignore: cast_nullable_to_non_nullable
as String?,requestQty: freezed == requestQty ? _self.requestQty : requestQty // ignore: cast_nullable_to_non_nullable
as String?,balanceQty: freezed == balanceQty ? _self.balanceQty : balanceQty // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductStatusRow].
extension ProductStatusRowPatterns on ProductStatusRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductStatusRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductStatusRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductStatusRow value)  $default,){
final _that = this;
switch (_that) {
case _ProductStatusRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductStatusRow value)?  $default,){
final _that = this;
switch (_that) {
case _ProductStatusRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'SaleQty')  String? saleQty, @JsonKey(name: 'RequestQty')  String? requestQty, @JsonKey(name: 'BalanceQty')  String? balanceQty, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductStatusRow() when $default != null:
return $default(_that.itemCode,_that.itemDesc,_that.uomCode,_that.saleQty,_that.requestQty,_that.balanceQty,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'SaleQty')  String? saleQty, @JsonKey(name: 'RequestQty')  String? requestQty, @JsonKey(name: 'BalanceQty')  String? balanceQty, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ProductStatusRow():
return $default(_that.itemCode,_that.itemDesc,_that.uomCode,_that.saleQty,_that.requestQty,_that.balanceQty,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'SaleQty')  String? saleQty, @JsonKey(name: 'RequestQty')  String? requestQty, @JsonKey(name: 'BalanceQty')  String? balanceQty, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ProductStatusRow() when $default != null:
return $default(_that.itemCode,_that.itemDesc,_that.uomCode,_that.saleQty,_that.requestQty,_that.balanceQty,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ProductStatusRow implements ProductStatusRow {
  const _ProductStatusRow({@JsonKey(name: 'Item_Code') this.itemCode, @JsonKey(name: 'Item_Desc') this.itemDesc, @JsonKey(name: 'UOM_Code') this.uomCode, @JsonKey(name: 'SaleQty') this.saleQty, @JsonKey(name: 'RequestQty') this.requestQty, @JsonKey(name: 'BalanceQty') this.balanceQty, @JsonKey(name: 'Result') this.result});
  factory _ProductStatusRow.fromJson(Map<String, dynamic> json) => _$ProductStatusRowFromJson(json);

@override@JsonKey(name: 'Item_Code') final  String? itemCode;
@override@JsonKey(name: 'Item_Desc') final  String? itemDesc;
@override@JsonKey(name: 'UOM_Code') final  String? uomCode;
@override@JsonKey(name: 'SaleQty') final  String? saleQty;
@override@JsonKey(name: 'RequestQty') final  String? requestQty;
@override@JsonKey(name: 'BalanceQty') final  String? balanceQty;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ProductStatusRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductStatusRowCopyWith<_ProductStatusRow> get copyWith => __$ProductStatusRowCopyWithImpl<_ProductStatusRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductStatusRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductStatusRow&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.uomCode, uomCode) || other.uomCode == uomCode)&&(identical(other.saleQty, saleQty) || other.saleQty == saleQty)&&(identical(other.requestQty, requestQty) || other.requestQty == requestQty)&&(identical(other.balanceQty, balanceQty) || other.balanceQty == balanceQty)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemCode,itemDesc,uomCode,saleQty,requestQty,balanceQty,result);

@override
String toString() {
  return 'ProductStatusRow(itemCode: $itemCode, itemDesc: $itemDesc, uomCode: $uomCode, saleQty: $saleQty, requestQty: $requestQty, balanceQty: $balanceQty, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ProductStatusRowCopyWith<$Res> implements $ProductStatusRowCopyWith<$Res> {
  factory _$ProductStatusRowCopyWith(_ProductStatusRow value, $Res Function(_ProductStatusRow) _then) = __$ProductStatusRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'Item_Desc') String? itemDesc,@JsonKey(name: 'UOM_Code') String? uomCode,@JsonKey(name: 'SaleQty') String? saleQty,@JsonKey(name: 'RequestQty') String? requestQty,@JsonKey(name: 'BalanceQty') String? balanceQty,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ProductStatusRowCopyWithImpl<$Res>
    implements _$ProductStatusRowCopyWith<$Res> {
  __$ProductStatusRowCopyWithImpl(this._self, this._then);

  final _ProductStatusRow _self;
  final $Res Function(_ProductStatusRow) _then;

/// Create a copy of ProductStatusRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemCode = freezed,Object? itemDesc = freezed,Object? uomCode = freezed,Object? saleQty = freezed,Object? requestQty = freezed,Object? balanceQty = freezed,Object? result = freezed,}) {
  return _then(_ProductStatusRow(
itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,uomCode: freezed == uomCode ? _self.uomCode : uomCode // ignore: cast_nullable_to_non_nullable
as String?,saleQty: freezed == saleQty ? _self.saleQty : saleQty // ignore: cast_nullable_to_non_nullable
as String?,requestQty: freezed == requestQty ? _self.requestQty : requestQty // ignore: cast_nullable_to_non_nullable
as String?,balanceQty: freezed == balanceQty ? _self.balanceQty : balanceQty // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
