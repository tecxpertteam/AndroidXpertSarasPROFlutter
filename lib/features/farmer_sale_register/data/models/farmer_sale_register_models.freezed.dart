// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'farmer_sale_register_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FarmerSaleRegisterResponse {

@JsonKey(name: 'MCCSaleRequestProductStatus') List<FarmerSaleRegisterRow>? get rows;
/// Create a copy of FarmerSaleRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerSaleRegisterResponseCopyWith<FarmerSaleRegisterResponse> get copyWith => _$FarmerSaleRegisterResponseCopyWithImpl<FarmerSaleRegisterResponse>(this as FarmerSaleRegisterResponse, _$identity);

  /// Serializes this FarmerSaleRegisterResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerSaleRegisterResponse&&const DeepCollectionEquality().equals(other.rows, rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows));

@override
String toString() {
  return 'FarmerSaleRegisterResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class $FarmerSaleRegisterResponseCopyWith<$Res>  {
  factory $FarmerSaleRegisterResponseCopyWith(FarmerSaleRegisterResponse value, $Res Function(FarmerSaleRegisterResponse) _then) = _$FarmerSaleRegisterResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MCCSaleRequestProductStatus') List<FarmerSaleRegisterRow>? rows
});




}
/// @nodoc
class _$FarmerSaleRegisterResponseCopyWithImpl<$Res>
    implements $FarmerSaleRegisterResponseCopyWith<$Res> {
  _$FarmerSaleRegisterResponseCopyWithImpl(this._self, this._then);

  final FarmerSaleRegisterResponse _self;
  final $Res Function(FarmerSaleRegisterResponse) _then;

/// Create a copy of FarmerSaleRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<FarmerSaleRegisterRow>?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerSaleRegisterResponse].
extension FarmerSaleRegisterResponsePatterns on FarmerSaleRegisterResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerSaleRegisterResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerSaleRegisterResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerSaleRegisterResponse value)  $default,){
final _that = this;
switch (_that) {
case _FarmerSaleRegisterResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerSaleRegisterResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerSaleRegisterResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCCSaleRequestProductStatus')  List<FarmerSaleRegisterRow>? rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerSaleRegisterResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCCSaleRequestProductStatus')  List<FarmerSaleRegisterRow>? rows)  $default,) {final _that = this;
switch (_that) {
case _FarmerSaleRegisterResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MCCSaleRequestProductStatus')  List<FarmerSaleRegisterRow>? rows)?  $default,) {final _that = this;
switch (_that) {
case _FarmerSaleRegisterResponse() when $default != null:
return $default(_that.rows);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerSaleRegisterResponse implements FarmerSaleRegisterResponse {
  const _FarmerSaleRegisterResponse({@JsonKey(name: 'MCCSaleRequestProductStatus') final  List<FarmerSaleRegisterRow>? rows}): _rows = rows;
  factory _FarmerSaleRegisterResponse.fromJson(Map<String, dynamic> json) => _$FarmerSaleRegisterResponseFromJson(json);

 final  List<FarmerSaleRegisterRow>? _rows;
@override@JsonKey(name: 'MCCSaleRequestProductStatus') List<FarmerSaleRegisterRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of FarmerSaleRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerSaleRegisterResponseCopyWith<_FarmerSaleRegisterResponse> get copyWith => __$FarmerSaleRegisterResponseCopyWithImpl<_FarmerSaleRegisterResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerSaleRegisterResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerSaleRegisterResponse&&const DeepCollectionEquality().equals(other._rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'FarmerSaleRegisterResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$FarmerSaleRegisterResponseCopyWith<$Res> implements $FarmerSaleRegisterResponseCopyWith<$Res> {
  factory _$FarmerSaleRegisterResponseCopyWith(_FarmerSaleRegisterResponse value, $Res Function(_FarmerSaleRegisterResponse) _then) = __$FarmerSaleRegisterResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MCCSaleRequestProductStatus') List<FarmerSaleRegisterRow>? rows
});




}
/// @nodoc
class __$FarmerSaleRegisterResponseCopyWithImpl<$Res>
    implements _$FarmerSaleRegisterResponseCopyWith<$Res> {
  __$FarmerSaleRegisterResponseCopyWithImpl(this._self, this._then);

  final _FarmerSaleRegisterResponse _self;
  final $Res Function(_FarmerSaleRegisterResponse) _then;

/// Create a copy of FarmerSaleRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,}) {
  return _then(_FarmerSaleRegisterResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<FarmerSaleRegisterRow>?,
  ));
}


}


/// @nodoc
mixin _$FarmerSaleRegisterRow {

@JsonKey(name: 'Item_Code') String? get itemCode;@JsonKey(name: 'Item_Desc') String? get itemDesc;@JsonKey(name: 'UOM_Code') String? get uomCode;@JsonKey(name: 'OPQty') String? get opQty;@JsonKey(name: 'ReceiveQty') String? get receiveQty;@JsonKey(name: 'FarmerSale') String? get farmerSale;@JsonKey(name: 'BalanceQty') String? get balanceQty;@JsonKey(name: 'Result') String? get result;
/// Create a copy of FarmerSaleRegisterRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerSaleRegisterRowCopyWith<FarmerSaleRegisterRow> get copyWith => _$FarmerSaleRegisterRowCopyWithImpl<FarmerSaleRegisterRow>(this as FarmerSaleRegisterRow, _$identity);

  /// Serializes this FarmerSaleRegisterRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerSaleRegisterRow&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.uomCode, uomCode) || other.uomCode == uomCode)&&(identical(other.opQty, opQty) || other.opQty == opQty)&&(identical(other.receiveQty, receiveQty) || other.receiveQty == receiveQty)&&(identical(other.farmerSale, farmerSale) || other.farmerSale == farmerSale)&&(identical(other.balanceQty, balanceQty) || other.balanceQty == balanceQty)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemCode,itemDesc,uomCode,opQty,receiveQty,farmerSale,balanceQty,result);

@override
String toString() {
  return 'FarmerSaleRegisterRow(itemCode: $itemCode, itemDesc: $itemDesc, uomCode: $uomCode, opQty: $opQty, receiveQty: $receiveQty, farmerSale: $farmerSale, balanceQty: $balanceQty, result: $result)';
}


}

/// @nodoc
abstract mixin class $FarmerSaleRegisterRowCopyWith<$Res>  {
  factory $FarmerSaleRegisterRowCopyWith(FarmerSaleRegisterRow value, $Res Function(FarmerSaleRegisterRow) _then) = _$FarmerSaleRegisterRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'Item_Desc') String? itemDesc,@JsonKey(name: 'UOM_Code') String? uomCode,@JsonKey(name: 'OPQty') String? opQty,@JsonKey(name: 'ReceiveQty') String? receiveQty,@JsonKey(name: 'FarmerSale') String? farmerSale,@JsonKey(name: 'BalanceQty') String? balanceQty,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$FarmerSaleRegisterRowCopyWithImpl<$Res>
    implements $FarmerSaleRegisterRowCopyWith<$Res> {
  _$FarmerSaleRegisterRowCopyWithImpl(this._self, this._then);

  final FarmerSaleRegisterRow _self;
  final $Res Function(FarmerSaleRegisterRow) _then;

/// Create a copy of FarmerSaleRegisterRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemCode = freezed,Object? itemDesc = freezed,Object? uomCode = freezed,Object? opQty = freezed,Object? receiveQty = freezed,Object? farmerSale = freezed,Object? balanceQty = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,uomCode: freezed == uomCode ? _self.uomCode : uomCode // ignore: cast_nullable_to_non_nullable
as String?,opQty: freezed == opQty ? _self.opQty : opQty // ignore: cast_nullable_to_non_nullable
as String?,receiveQty: freezed == receiveQty ? _self.receiveQty : receiveQty // ignore: cast_nullable_to_non_nullable
as String?,farmerSale: freezed == farmerSale ? _self.farmerSale : farmerSale // ignore: cast_nullable_to_non_nullable
as String?,balanceQty: freezed == balanceQty ? _self.balanceQty : balanceQty // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerSaleRegisterRow].
extension FarmerSaleRegisterRowPatterns on FarmerSaleRegisterRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerSaleRegisterRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerSaleRegisterRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerSaleRegisterRow value)  $default,){
final _that = this;
switch (_that) {
case _FarmerSaleRegisterRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerSaleRegisterRow value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerSaleRegisterRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'OPQty')  String? opQty, @JsonKey(name: 'ReceiveQty')  String? receiveQty, @JsonKey(name: 'FarmerSale')  String? farmerSale, @JsonKey(name: 'BalanceQty')  String? balanceQty, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerSaleRegisterRow() when $default != null:
return $default(_that.itemCode,_that.itemDesc,_that.uomCode,_that.opQty,_that.receiveQty,_that.farmerSale,_that.balanceQty,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'OPQty')  String? opQty, @JsonKey(name: 'ReceiveQty')  String? receiveQty, @JsonKey(name: 'FarmerSale')  String? farmerSale, @JsonKey(name: 'BalanceQty')  String? balanceQty, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _FarmerSaleRegisterRow():
return $default(_that.itemCode,_that.itemDesc,_that.uomCode,_that.opQty,_that.receiveQty,_that.farmerSale,_that.balanceQty,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Desc')  String? itemDesc, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'OPQty')  String? opQty, @JsonKey(name: 'ReceiveQty')  String? receiveQty, @JsonKey(name: 'FarmerSale')  String? farmerSale, @JsonKey(name: 'BalanceQty')  String? balanceQty, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _FarmerSaleRegisterRow() when $default != null:
return $default(_that.itemCode,_that.itemDesc,_that.uomCode,_that.opQty,_that.receiveQty,_that.farmerSale,_that.balanceQty,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerSaleRegisterRow implements FarmerSaleRegisterRow {
  const _FarmerSaleRegisterRow({@JsonKey(name: 'Item_Code') this.itemCode, @JsonKey(name: 'Item_Desc') this.itemDesc, @JsonKey(name: 'UOM_Code') this.uomCode, @JsonKey(name: 'OPQty') this.opQty, @JsonKey(name: 'ReceiveQty') this.receiveQty, @JsonKey(name: 'FarmerSale') this.farmerSale, @JsonKey(name: 'BalanceQty') this.balanceQty, @JsonKey(name: 'Result') this.result});
  factory _FarmerSaleRegisterRow.fromJson(Map<String, dynamic> json) => _$FarmerSaleRegisterRowFromJson(json);

@override@JsonKey(name: 'Item_Code') final  String? itemCode;
@override@JsonKey(name: 'Item_Desc') final  String? itemDesc;
@override@JsonKey(name: 'UOM_Code') final  String? uomCode;
@override@JsonKey(name: 'OPQty') final  String? opQty;
@override@JsonKey(name: 'ReceiveQty') final  String? receiveQty;
@override@JsonKey(name: 'FarmerSale') final  String? farmerSale;
@override@JsonKey(name: 'BalanceQty') final  String? balanceQty;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of FarmerSaleRegisterRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerSaleRegisterRowCopyWith<_FarmerSaleRegisterRow> get copyWith => __$FarmerSaleRegisterRowCopyWithImpl<_FarmerSaleRegisterRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerSaleRegisterRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerSaleRegisterRow&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.uomCode, uomCode) || other.uomCode == uomCode)&&(identical(other.opQty, opQty) || other.opQty == opQty)&&(identical(other.receiveQty, receiveQty) || other.receiveQty == receiveQty)&&(identical(other.farmerSale, farmerSale) || other.farmerSale == farmerSale)&&(identical(other.balanceQty, balanceQty) || other.balanceQty == balanceQty)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemCode,itemDesc,uomCode,opQty,receiveQty,farmerSale,balanceQty,result);

@override
String toString() {
  return 'FarmerSaleRegisterRow(itemCode: $itemCode, itemDesc: $itemDesc, uomCode: $uomCode, opQty: $opQty, receiveQty: $receiveQty, farmerSale: $farmerSale, balanceQty: $balanceQty, result: $result)';
}


}

/// @nodoc
abstract mixin class _$FarmerSaleRegisterRowCopyWith<$Res> implements $FarmerSaleRegisterRowCopyWith<$Res> {
  factory _$FarmerSaleRegisterRowCopyWith(_FarmerSaleRegisterRow value, $Res Function(_FarmerSaleRegisterRow) _then) = __$FarmerSaleRegisterRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'Item_Desc') String? itemDesc,@JsonKey(name: 'UOM_Code') String? uomCode,@JsonKey(name: 'OPQty') String? opQty,@JsonKey(name: 'ReceiveQty') String? receiveQty,@JsonKey(name: 'FarmerSale') String? farmerSale,@JsonKey(name: 'BalanceQty') String? balanceQty,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$FarmerSaleRegisterRowCopyWithImpl<$Res>
    implements _$FarmerSaleRegisterRowCopyWith<$Res> {
  __$FarmerSaleRegisterRowCopyWithImpl(this._self, this._then);

  final _FarmerSaleRegisterRow _self;
  final $Res Function(_FarmerSaleRegisterRow) _then;

/// Create a copy of FarmerSaleRegisterRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemCode = freezed,Object? itemDesc = freezed,Object? uomCode = freezed,Object? opQty = freezed,Object? receiveQty = freezed,Object? farmerSale = freezed,Object? balanceQty = freezed,Object? result = freezed,}) {
  return _then(_FarmerSaleRegisterRow(
itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,uomCode: freezed == uomCode ? _self.uomCode : uomCode // ignore: cast_nullable_to_non_nullable
as String?,opQty: freezed == opQty ? _self.opQty : opQty // ignore: cast_nullable_to_non_nullable
as String?,receiveQty: freezed == receiveQty ? _self.receiveQty : receiveQty // ignore: cast_nullable_to_non_nullable
as String?,farmerSale: freezed == farmerSale ? _self.farmerSale : farmerSale // ignore: cast_nullable_to_non_nullable
as String?,balanceQty: freezed == balanceQty ? _self.balanceQty : balanceQty // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
