// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'farmer_shift_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FatSnfResponse {

@JsonKey(name: 'MPGetQtyFATSNF') List<FatSnfItem>? get items;@JsonKey(name: 'Error') String? get error;
/// Create a copy of FatSnfResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FatSnfResponseCopyWith<FatSnfResponse> get copyWith => _$FatSnfResponseCopyWithImpl<FatSnfResponse>(this as FatSnfResponse, _$identity);

  /// Serializes this FatSnfResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FatSnfResponse&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),error);

@override
String toString() {
  return 'FatSnfResponse(items: $items, error: $error)';
}


}

/// @nodoc
abstract mixin class $FatSnfResponseCopyWith<$Res>  {
  factory $FatSnfResponseCopyWith(FatSnfResponse value, $Res Function(FatSnfResponse) _then) = _$FatSnfResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPGetQtyFATSNF') List<FatSnfItem>? items,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$FatSnfResponseCopyWithImpl<$Res>
    implements $FatSnfResponseCopyWith<$Res> {
  _$FatSnfResponseCopyWithImpl(this._self, this._then);

  final FatSnfResponse _self;
  final $Res Function(FatSnfResponse) _then;

/// Create a copy of FatSnfResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<FatSnfItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FatSnfResponse].
extension FatSnfResponsePatterns on FatSnfResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FatSnfResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FatSnfResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FatSnfResponse value)  $default,){
final _that = this;
switch (_that) {
case _FatSnfResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FatSnfResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FatSnfResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPGetQtyFATSNF')  List<FatSnfItem>? items, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FatSnfResponse() when $default != null:
return $default(_that.items,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPGetQtyFATSNF')  List<FatSnfItem>? items, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _FatSnfResponse():
return $default(_that.items,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPGetQtyFATSNF')  List<FatSnfItem>? items, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _FatSnfResponse() when $default != null:
return $default(_that.items,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FatSnfResponse implements FatSnfResponse {
  const _FatSnfResponse({@JsonKey(name: 'MPGetQtyFATSNF') final  List<FatSnfItem>? items, @JsonKey(name: 'Error') this.error}): _items = items;
  factory _FatSnfResponse.fromJson(Map<String, dynamic> json) => _$FatSnfResponseFromJson(json);

 final  List<FatSnfItem>? _items;
@override@JsonKey(name: 'MPGetQtyFATSNF') List<FatSnfItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of FatSnfResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FatSnfResponseCopyWith<_FatSnfResponse> get copyWith => __$FatSnfResponseCopyWithImpl<_FatSnfResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FatSnfResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FatSnfResponse&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),error);

@override
String toString() {
  return 'FatSnfResponse(items: $items, error: $error)';
}


}

/// @nodoc
abstract mixin class _$FatSnfResponseCopyWith<$Res> implements $FatSnfResponseCopyWith<$Res> {
  factory _$FatSnfResponseCopyWith(_FatSnfResponse value, $Res Function(_FatSnfResponse) _then) = __$FatSnfResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPGetQtyFATSNF') List<FatSnfItem>? items,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$FatSnfResponseCopyWithImpl<$Res>
    implements _$FatSnfResponseCopyWith<$Res> {
  __$FatSnfResponseCopyWithImpl(this._self, this._then);

  final _FatSnfResponse _self;
  final $Res Function(_FatSnfResponse) _then;

/// Create a copy of FatSnfResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? error = freezed,}) {
  return _then(_FatSnfResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<FatSnfItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FatSnfItem {

@JsonKey(name: 'qty') String? get qty;@JsonKey(name: 'fat') String? get fat;@JsonKey(name: 'snf') String? get snf;@JsonKey(name: 'Uom_Code') String? get uom;@JsonKey(name: 'Result') String? get result;
/// Create a copy of FatSnfItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FatSnfItemCopyWith<FatSnfItem> get copyWith => _$FatSnfItemCopyWithImpl<FatSnfItem>(this as FatSnfItem, _$identity);

  /// Serializes this FatSnfItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FatSnfItem&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.uom, uom) || other.uom == uom)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qty,fat,snf,uom,result);

@override
String toString() {
  return 'FatSnfItem(qty: $qty, fat: $fat, snf: $snf, uom: $uom, result: $result)';
}


}

/// @nodoc
abstract mixin class $FatSnfItemCopyWith<$Res>  {
  factory $FatSnfItemCopyWith(FatSnfItem value, $Res Function(FatSnfItem) _then) = _$FatSnfItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'qty') String? qty,@JsonKey(name: 'fat') String? fat,@JsonKey(name: 'snf') String? snf,@JsonKey(name: 'Uom_Code') String? uom,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$FatSnfItemCopyWithImpl<$Res>
    implements $FatSnfItemCopyWith<$Res> {
  _$FatSnfItemCopyWithImpl(this._self, this._then);

  final FatSnfItem _self;
  final $Res Function(FatSnfItem) _then;

/// Create a copy of FatSnfItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? uom = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FatSnfItem].
extension FatSnfItemPatterns on FatSnfItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FatSnfItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FatSnfItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FatSnfItem value)  $default,){
final _that = this;
switch (_that) {
case _FatSnfItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FatSnfItem value)?  $default,){
final _that = this;
switch (_that) {
case _FatSnfItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'qty')  String? qty, @JsonKey(name: 'fat')  String? fat, @JsonKey(name: 'snf')  String? snf, @JsonKey(name: 'Uom_Code')  String? uom, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FatSnfItem() when $default != null:
return $default(_that.qty,_that.fat,_that.snf,_that.uom,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'qty')  String? qty, @JsonKey(name: 'fat')  String? fat, @JsonKey(name: 'snf')  String? snf, @JsonKey(name: 'Uom_Code')  String? uom, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _FatSnfItem():
return $default(_that.qty,_that.fat,_that.snf,_that.uom,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'qty')  String? qty, @JsonKey(name: 'fat')  String? fat, @JsonKey(name: 'snf')  String? snf, @JsonKey(name: 'Uom_Code')  String? uom, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _FatSnfItem() when $default != null:
return $default(_that.qty,_that.fat,_that.snf,_that.uom,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FatSnfItem implements FatSnfItem {
  const _FatSnfItem({@JsonKey(name: 'qty') this.qty, @JsonKey(name: 'fat') this.fat, @JsonKey(name: 'snf') this.snf, @JsonKey(name: 'Uom_Code') this.uom, @JsonKey(name: 'Result') this.result});
  factory _FatSnfItem.fromJson(Map<String, dynamic> json) => _$FatSnfItemFromJson(json);

@override@JsonKey(name: 'qty') final  String? qty;
@override@JsonKey(name: 'fat') final  String? fat;
@override@JsonKey(name: 'snf') final  String? snf;
@override@JsonKey(name: 'Uom_Code') final  String? uom;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of FatSnfItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FatSnfItemCopyWith<_FatSnfItem> get copyWith => __$FatSnfItemCopyWithImpl<_FatSnfItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FatSnfItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FatSnfItem&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.uom, uom) || other.uom == uom)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qty,fat,snf,uom,result);

@override
String toString() {
  return 'FatSnfItem(qty: $qty, fat: $fat, snf: $snf, uom: $uom, result: $result)';
}


}

/// @nodoc
abstract mixin class _$FatSnfItemCopyWith<$Res> implements $FatSnfItemCopyWith<$Res> {
  factory _$FatSnfItemCopyWith(_FatSnfItem value, $Res Function(_FatSnfItem) _then) = __$FatSnfItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'qty') String? qty,@JsonKey(name: 'fat') String? fat,@JsonKey(name: 'snf') String? snf,@JsonKey(name: 'Uom_Code') String? uom,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$FatSnfItemCopyWithImpl<$Res>
    implements _$FatSnfItemCopyWith<$Res> {
  __$FatSnfItemCopyWithImpl(this._self, this._then);

  final _FatSnfItem _self;
  final $Res Function(_FatSnfItem) _then;

/// Create a copy of FatSnfItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? uom = freezed,Object? result = freezed,}) {
  return _then(_FatSnfItem(
qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShiftSummaryResponse {

@JsonKey(name: 'MPShiftSummaryData') List<ShiftSummaryRow>? get rows;@JsonKey(name: 'Error') String? get error;
/// Create a copy of ShiftSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShiftSummaryResponseCopyWith<ShiftSummaryResponse> get copyWith => _$ShiftSummaryResponseCopyWithImpl<ShiftSummaryResponse>(this as ShiftSummaryResponse, _$identity);

  /// Serializes this ShiftSummaryResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShiftSummaryResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),error);

@override
String toString() {
  return 'ShiftSummaryResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class $ShiftSummaryResponseCopyWith<$Res>  {
  factory $ShiftSummaryResponseCopyWith(ShiftSummaryResponse value, $Res Function(ShiftSummaryResponse) _then) = _$ShiftSummaryResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPShiftSummaryData') List<ShiftSummaryRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$ShiftSummaryResponseCopyWithImpl<$Res>
    implements $ShiftSummaryResponseCopyWith<$Res> {
  _$ShiftSummaryResponseCopyWithImpl(this._self, this._then);

  final ShiftSummaryResponse _self;
  final $Res Function(ShiftSummaryResponse) _then;

/// Create a copy of ShiftSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<ShiftSummaryRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShiftSummaryResponse].
extension ShiftSummaryResponsePatterns on ShiftSummaryResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShiftSummaryResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShiftSummaryResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShiftSummaryResponse value)  $default,){
final _that = this;
switch (_that) {
case _ShiftSummaryResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShiftSummaryResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ShiftSummaryResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPShiftSummaryData')  List<ShiftSummaryRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShiftSummaryResponse() when $default != null:
return $default(_that.rows,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPShiftSummaryData')  List<ShiftSummaryRow>? rows, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _ShiftSummaryResponse():
return $default(_that.rows,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPShiftSummaryData')  List<ShiftSummaryRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ShiftSummaryResponse() when $default != null:
return $default(_that.rows,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ShiftSummaryResponse implements ShiftSummaryResponse {
  const _ShiftSummaryResponse({@JsonKey(name: 'MPShiftSummaryData') final  List<ShiftSummaryRow>? rows, @JsonKey(name: 'Error') this.error}): _rows = rows;
  factory _ShiftSummaryResponse.fromJson(Map<String, dynamic> json) => _$ShiftSummaryResponseFromJson(json);

 final  List<ShiftSummaryRow>? _rows;
@override@JsonKey(name: 'MPShiftSummaryData') List<ShiftSummaryRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of ShiftSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftSummaryResponseCopyWith<_ShiftSummaryResponse> get copyWith => __$ShiftSummaryResponseCopyWithImpl<_ShiftSummaryResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShiftSummaryResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftSummaryResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),error);

@override
String toString() {
  return 'ShiftSummaryResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ShiftSummaryResponseCopyWith<$Res> implements $ShiftSummaryResponseCopyWith<$Res> {
  factory _$ShiftSummaryResponseCopyWith(_ShiftSummaryResponse value, $Res Function(_ShiftSummaryResponse) _then) = __$ShiftSummaryResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPShiftSummaryData') List<ShiftSummaryRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$ShiftSummaryResponseCopyWithImpl<$Res>
    implements _$ShiftSummaryResponseCopyWith<$Res> {
  __$ShiftSummaryResponseCopyWithImpl(this._self, this._then);

  final _ShiftSummaryResponse _self;
  final $Res Function(_ShiftSummaryResponse) _then;

/// Create a copy of ShiftSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_ShiftSummaryResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<ShiftSummaryRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShiftSummaryRow {

@JsonKey(name: 'MP_CODE') String? get mpCode;@JsonKey(name: 'Milk_Type') String? get milkType;@JsonKey(name: 'qty') String? get qty;@JsonKey(name: 'UOM') String? get uom;@JsonKey(name: 'FAT') String? get fat;@JsonKey(name: 'SNF') String? get snf;@JsonKey(name: 'Rate') String? get rate;@JsonKey(name: 'Amount') String? get amount;@JsonKey(name: 'Incentive_Rate') String? get incentiveRate;@JsonKey(name: 'Incentive_Amt') String? get incentiveAmt;@JsonKey(name: 'FATKG') String? get fatKg;@JsonKey(name: 'SNFKG') String? get snfKg;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ShiftSummaryRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShiftSummaryRowCopyWith<ShiftSummaryRow> get copyWith => _$ShiftSummaryRowCopyWithImpl<ShiftSummaryRow>(this as ShiftSummaryRow, _$identity);

  /// Serializes this ShiftSummaryRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShiftSummaryRow&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.milkType, milkType) || other.milkType == milkType)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.uom, uom) || other.uom == uom)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.incentiveRate, incentiveRate) || other.incentiveRate == incentiveRate)&&(identical(other.incentiveAmt, incentiveAmt) || other.incentiveAmt == incentiveAmt)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mpCode,milkType,qty,uom,fat,snf,rate,amount,incentiveRate,incentiveAmt,fatKg,snfKg,result);

@override
String toString() {
  return 'ShiftSummaryRow(mpCode: $mpCode, milkType: $milkType, qty: $qty, uom: $uom, fat: $fat, snf: $snf, rate: $rate, amount: $amount, incentiveRate: $incentiveRate, incentiveAmt: $incentiveAmt, fatKg: $fatKg, snfKg: $snfKg, result: $result)';
}


}

/// @nodoc
abstract mixin class $ShiftSummaryRowCopyWith<$Res>  {
  factory $ShiftSummaryRowCopyWith(ShiftSummaryRow value, $Res Function(ShiftSummaryRow) _then) = _$ShiftSummaryRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MP_CODE') String? mpCode,@JsonKey(name: 'Milk_Type') String? milkType,@JsonKey(name: 'qty') String? qty,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'Rate') String? rate,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Incentive_Rate') String? incentiveRate,@JsonKey(name: 'Incentive_Amt') String? incentiveAmt,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ShiftSummaryRowCopyWithImpl<$Res>
    implements $ShiftSummaryRowCopyWith<$Res> {
  _$ShiftSummaryRowCopyWithImpl(this._self, this._then);

  final ShiftSummaryRow _self;
  final $Res Function(ShiftSummaryRow) _then;

/// Create a copy of ShiftSummaryRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mpCode = freezed,Object? milkType = freezed,Object? qty = freezed,Object? uom = freezed,Object? fat = freezed,Object? snf = freezed,Object? rate = freezed,Object? amount = freezed,Object? incentiveRate = freezed,Object? incentiveAmt = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,milkType: freezed == milkType ? _self.milkType : milkType // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,incentiveRate: freezed == incentiveRate ? _self.incentiveRate : incentiveRate // ignore: cast_nullable_to_non_nullable
as String?,incentiveAmt: freezed == incentiveAmt ? _self.incentiveAmt : incentiveAmt // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShiftSummaryRow].
extension ShiftSummaryRowPatterns on ShiftSummaryRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShiftSummaryRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShiftSummaryRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShiftSummaryRow value)  $default,){
final _that = this;
switch (_that) {
case _ShiftSummaryRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShiftSummaryRow value)?  $default,){
final _that = this;
switch (_that) {
case _ShiftSummaryRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MP_CODE')  String? mpCode, @JsonKey(name: 'Milk_Type')  String? milkType, @JsonKey(name: 'qty')  String? qty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Rate')  String? rate, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Incentive_Rate')  String? incentiveRate, @JsonKey(name: 'Incentive_Amt')  String? incentiveAmt, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShiftSummaryRow() when $default != null:
return $default(_that.mpCode,_that.milkType,_that.qty,_that.uom,_that.fat,_that.snf,_that.rate,_that.amount,_that.incentiveRate,_that.incentiveAmt,_that.fatKg,_that.snfKg,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MP_CODE')  String? mpCode, @JsonKey(name: 'Milk_Type')  String? milkType, @JsonKey(name: 'qty')  String? qty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Rate')  String? rate, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Incentive_Rate')  String? incentiveRate, @JsonKey(name: 'Incentive_Amt')  String? incentiveAmt, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ShiftSummaryRow():
return $default(_that.mpCode,_that.milkType,_that.qty,_that.uom,_that.fat,_that.snf,_that.rate,_that.amount,_that.incentiveRate,_that.incentiveAmt,_that.fatKg,_that.snfKg,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MP_CODE')  String? mpCode, @JsonKey(name: 'Milk_Type')  String? milkType, @JsonKey(name: 'qty')  String? qty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Rate')  String? rate, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Incentive_Rate')  String? incentiveRate, @JsonKey(name: 'Incentive_Amt')  String? incentiveAmt, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ShiftSummaryRow() when $default != null:
return $default(_that.mpCode,_that.milkType,_that.qty,_that.uom,_that.fat,_that.snf,_that.rate,_that.amount,_that.incentiveRate,_that.incentiveAmt,_that.fatKg,_that.snfKg,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ShiftSummaryRow implements ShiftSummaryRow {
  const _ShiftSummaryRow({@JsonKey(name: 'MP_CODE') this.mpCode, @JsonKey(name: 'Milk_Type') this.milkType, @JsonKey(name: 'qty') this.qty, @JsonKey(name: 'UOM') this.uom, @JsonKey(name: 'FAT') this.fat, @JsonKey(name: 'SNF') this.snf, @JsonKey(name: 'Rate') this.rate, @JsonKey(name: 'Amount') this.amount, @JsonKey(name: 'Incentive_Rate') this.incentiveRate, @JsonKey(name: 'Incentive_Amt') this.incentiveAmt, @JsonKey(name: 'FATKG') this.fatKg, @JsonKey(name: 'SNFKG') this.snfKg, @JsonKey(name: 'Result') this.result});
  factory _ShiftSummaryRow.fromJson(Map<String, dynamic> json) => _$ShiftSummaryRowFromJson(json);

@override@JsonKey(name: 'MP_CODE') final  String? mpCode;
@override@JsonKey(name: 'Milk_Type') final  String? milkType;
@override@JsonKey(name: 'qty') final  String? qty;
@override@JsonKey(name: 'UOM') final  String? uom;
@override@JsonKey(name: 'FAT') final  String? fat;
@override@JsonKey(name: 'SNF') final  String? snf;
@override@JsonKey(name: 'Rate') final  String? rate;
@override@JsonKey(name: 'Amount') final  String? amount;
@override@JsonKey(name: 'Incentive_Rate') final  String? incentiveRate;
@override@JsonKey(name: 'Incentive_Amt') final  String? incentiveAmt;
@override@JsonKey(name: 'FATKG') final  String? fatKg;
@override@JsonKey(name: 'SNFKG') final  String? snfKg;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ShiftSummaryRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftSummaryRowCopyWith<_ShiftSummaryRow> get copyWith => __$ShiftSummaryRowCopyWithImpl<_ShiftSummaryRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShiftSummaryRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftSummaryRow&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.milkType, milkType) || other.milkType == milkType)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.uom, uom) || other.uom == uom)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.incentiveRate, incentiveRate) || other.incentiveRate == incentiveRate)&&(identical(other.incentiveAmt, incentiveAmt) || other.incentiveAmt == incentiveAmt)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mpCode,milkType,qty,uom,fat,snf,rate,amount,incentiveRate,incentiveAmt,fatKg,snfKg,result);

@override
String toString() {
  return 'ShiftSummaryRow(mpCode: $mpCode, milkType: $milkType, qty: $qty, uom: $uom, fat: $fat, snf: $snf, rate: $rate, amount: $amount, incentiveRate: $incentiveRate, incentiveAmt: $incentiveAmt, fatKg: $fatKg, snfKg: $snfKg, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ShiftSummaryRowCopyWith<$Res> implements $ShiftSummaryRowCopyWith<$Res> {
  factory _$ShiftSummaryRowCopyWith(_ShiftSummaryRow value, $Res Function(_ShiftSummaryRow) _then) = __$ShiftSummaryRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MP_CODE') String? mpCode,@JsonKey(name: 'Milk_Type') String? milkType,@JsonKey(name: 'qty') String? qty,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'Rate') String? rate,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Incentive_Rate') String? incentiveRate,@JsonKey(name: 'Incentive_Amt') String? incentiveAmt,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ShiftSummaryRowCopyWithImpl<$Res>
    implements _$ShiftSummaryRowCopyWith<$Res> {
  __$ShiftSummaryRowCopyWithImpl(this._self, this._then);

  final _ShiftSummaryRow _self;
  final $Res Function(_ShiftSummaryRow) _then;

/// Create a copy of ShiftSummaryRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mpCode = freezed,Object? milkType = freezed,Object? qty = freezed,Object? uom = freezed,Object? fat = freezed,Object? snf = freezed,Object? rate = freezed,Object? amount = freezed,Object? incentiveRate = freezed,Object? incentiveAmt = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? result = freezed,}) {
  return _then(_ShiftSummaryRow(
mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,milkType: freezed == milkType ? _self.milkType : milkType // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,incentiveRate: freezed == incentiveRate ? _self.incentiveRate : incentiveRate // ignore: cast_nullable_to_non_nullable
as String?,incentiveAmt: freezed == incentiveAmt ? _self.incentiveAmt : incentiveAmt // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShiftTotalResponse {

@JsonKey(name: 'MPGetShiftSummaryTotal') List<ShiftTotalItem>? get totals;@JsonKey(name: 'Error') String? get error;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of ShiftTotalResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShiftTotalResponseCopyWith<ShiftTotalResponse> get copyWith => _$ShiftTotalResponseCopyWithImpl<ShiftTotalResponse>(this as ShiftTotalResponse, _$identity);

  /// Serializes this ShiftTotalResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShiftTotalResponse&&const DeepCollectionEquality().equals(other.totals, totals)&&(identical(other.error, error) || other.error == error)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(totals),error,errorMsg);

@override
String toString() {
  return 'ShiftTotalResponse(totals: $totals, error: $error, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $ShiftTotalResponseCopyWith<$Res>  {
  factory $ShiftTotalResponseCopyWith(ShiftTotalResponse value, $Res Function(ShiftTotalResponse) _then) = _$ShiftTotalResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPGetShiftSummaryTotal') List<ShiftTotalItem>? totals,@JsonKey(name: 'Error') String? error,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$ShiftTotalResponseCopyWithImpl<$Res>
    implements $ShiftTotalResponseCopyWith<$Res> {
  _$ShiftTotalResponseCopyWithImpl(this._self, this._then);

  final ShiftTotalResponse _self;
  final $Res Function(ShiftTotalResponse) _then;

/// Create a copy of ShiftTotalResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totals = freezed,Object? error = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
totals: freezed == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as List<ShiftTotalItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShiftTotalResponse].
extension ShiftTotalResponsePatterns on ShiftTotalResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShiftTotalResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShiftTotalResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShiftTotalResponse value)  $default,){
final _that = this;
switch (_that) {
case _ShiftTotalResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShiftTotalResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ShiftTotalResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPGetShiftSummaryTotal')  List<ShiftTotalItem>? totals, @JsonKey(name: 'Error')  String? error, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShiftTotalResponse() when $default != null:
return $default(_that.totals,_that.error,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPGetShiftSummaryTotal')  List<ShiftTotalItem>? totals, @JsonKey(name: 'Error')  String? error, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _ShiftTotalResponse():
return $default(_that.totals,_that.error,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPGetShiftSummaryTotal')  List<ShiftTotalItem>? totals, @JsonKey(name: 'Error')  String? error, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _ShiftTotalResponse() when $default != null:
return $default(_that.totals,_that.error,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ShiftTotalResponse implements ShiftTotalResponse {
  const _ShiftTotalResponse({@JsonKey(name: 'MPGetShiftSummaryTotal') final  List<ShiftTotalItem>? totals, @JsonKey(name: 'Error') this.error, @JsonKey(name: 'Error_Msg') this.errorMsg}): _totals = totals;
  factory _ShiftTotalResponse.fromJson(Map<String, dynamic> json) => _$ShiftTotalResponseFromJson(json);

 final  List<ShiftTotalItem>? _totals;
@override@JsonKey(name: 'MPGetShiftSummaryTotal') List<ShiftTotalItem>? get totals {
  final value = _totals;
  if (value == null) return null;
  if (_totals is EqualUnmodifiableListView) return _totals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;
@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of ShiftTotalResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftTotalResponseCopyWith<_ShiftTotalResponse> get copyWith => __$ShiftTotalResponseCopyWithImpl<_ShiftTotalResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShiftTotalResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftTotalResponse&&const DeepCollectionEquality().equals(other._totals, _totals)&&(identical(other.error, error) || other.error == error)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_totals),error,errorMsg);

@override
String toString() {
  return 'ShiftTotalResponse(totals: $totals, error: $error, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$ShiftTotalResponseCopyWith<$Res> implements $ShiftTotalResponseCopyWith<$Res> {
  factory _$ShiftTotalResponseCopyWith(_ShiftTotalResponse value, $Res Function(_ShiftTotalResponse) _then) = __$ShiftTotalResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPGetShiftSummaryTotal') List<ShiftTotalItem>? totals,@JsonKey(name: 'Error') String? error,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$ShiftTotalResponseCopyWithImpl<$Res>
    implements _$ShiftTotalResponseCopyWith<$Res> {
  __$ShiftTotalResponseCopyWithImpl(this._self, this._then);

  final _ShiftTotalResponse _self;
  final $Res Function(_ShiftTotalResponse) _then;

/// Create a copy of ShiftTotalResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totals = freezed,Object? error = freezed,Object? errorMsg = freezed,}) {
  return _then(_ShiftTotalResponse(
totals: freezed == totals ? _self._totals : totals // ignore: cast_nullable_to_non_nullable
as List<ShiftTotalItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShiftTotalItem {

@JsonKey(name: 'Samples') String? get samples;@JsonKey(name: 'qty') String? get qty;@JsonKey(name: 'FAT') String? get fat;@JsonKey(name: 'SNF') String? get snf;@JsonKey(name: 'Rate') String? get rate;@JsonKey(name: 'Amount') String? get amount;@JsonKey(name: 'Incentive_Rate') String? get incentiveRate;@JsonKey(name: 'Incentive_Amt') String? get incentiveAmt;@JsonKey(name: 'FATKG') String? get fatKg;@JsonKey(name: 'SNFKG') String? get snfKg;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ShiftTotalItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShiftTotalItemCopyWith<ShiftTotalItem> get copyWith => _$ShiftTotalItemCopyWithImpl<ShiftTotalItem>(this as ShiftTotalItem, _$identity);

  /// Serializes this ShiftTotalItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShiftTotalItem&&(identical(other.samples, samples) || other.samples == samples)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.incentiveRate, incentiveRate) || other.incentiveRate == incentiveRate)&&(identical(other.incentiveAmt, incentiveAmt) || other.incentiveAmt == incentiveAmt)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,samples,qty,fat,snf,rate,amount,incentiveRate,incentiveAmt,fatKg,snfKg,result);

@override
String toString() {
  return 'ShiftTotalItem(samples: $samples, qty: $qty, fat: $fat, snf: $snf, rate: $rate, amount: $amount, incentiveRate: $incentiveRate, incentiveAmt: $incentiveAmt, fatKg: $fatKg, snfKg: $snfKg, result: $result)';
}


}

/// @nodoc
abstract mixin class $ShiftTotalItemCopyWith<$Res>  {
  factory $ShiftTotalItemCopyWith(ShiftTotalItem value, $Res Function(ShiftTotalItem) _then) = _$ShiftTotalItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Samples') String? samples,@JsonKey(name: 'qty') String? qty,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'Rate') String? rate,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Incentive_Rate') String? incentiveRate,@JsonKey(name: 'Incentive_Amt') String? incentiveAmt,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ShiftTotalItemCopyWithImpl<$Res>
    implements $ShiftTotalItemCopyWith<$Res> {
  _$ShiftTotalItemCopyWithImpl(this._self, this._then);

  final ShiftTotalItem _self;
  final $Res Function(ShiftTotalItem) _then;

/// Create a copy of ShiftTotalItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? samples = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? rate = freezed,Object? amount = freezed,Object? incentiveRate = freezed,Object? incentiveAmt = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
samples: freezed == samples ? _self.samples : samples // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,incentiveRate: freezed == incentiveRate ? _self.incentiveRate : incentiveRate // ignore: cast_nullable_to_non_nullable
as String?,incentiveAmt: freezed == incentiveAmt ? _self.incentiveAmt : incentiveAmt // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShiftTotalItem].
extension ShiftTotalItemPatterns on ShiftTotalItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShiftTotalItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShiftTotalItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShiftTotalItem value)  $default,){
final _that = this;
switch (_that) {
case _ShiftTotalItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShiftTotalItem value)?  $default,){
final _that = this;
switch (_that) {
case _ShiftTotalItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Samples')  String? samples, @JsonKey(name: 'qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Rate')  String? rate, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Incentive_Rate')  String? incentiveRate, @JsonKey(name: 'Incentive_Amt')  String? incentiveAmt, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShiftTotalItem() when $default != null:
return $default(_that.samples,_that.qty,_that.fat,_that.snf,_that.rate,_that.amount,_that.incentiveRate,_that.incentiveAmt,_that.fatKg,_that.snfKg,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Samples')  String? samples, @JsonKey(name: 'qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Rate')  String? rate, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Incentive_Rate')  String? incentiveRate, @JsonKey(name: 'Incentive_Amt')  String? incentiveAmt, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ShiftTotalItem():
return $default(_that.samples,_that.qty,_that.fat,_that.snf,_that.rate,_that.amount,_that.incentiveRate,_that.incentiveAmt,_that.fatKg,_that.snfKg,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Samples')  String? samples, @JsonKey(name: 'qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Rate')  String? rate, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Incentive_Rate')  String? incentiveRate, @JsonKey(name: 'Incentive_Amt')  String? incentiveAmt, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ShiftTotalItem() when $default != null:
return $default(_that.samples,_that.qty,_that.fat,_that.snf,_that.rate,_that.amount,_that.incentiveRate,_that.incentiveAmt,_that.fatKg,_that.snfKg,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ShiftTotalItem implements ShiftTotalItem {
  const _ShiftTotalItem({@JsonKey(name: 'Samples') this.samples, @JsonKey(name: 'qty') this.qty, @JsonKey(name: 'FAT') this.fat, @JsonKey(name: 'SNF') this.snf, @JsonKey(name: 'Rate') this.rate, @JsonKey(name: 'Amount') this.amount, @JsonKey(name: 'Incentive_Rate') this.incentiveRate, @JsonKey(name: 'Incentive_Amt') this.incentiveAmt, @JsonKey(name: 'FATKG') this.fatKg, @JsonKey(name: 'SNFKG') this.snfKg, @JsonKey(name: 'Result') this.result});
  factory _ShiftTotalItem.fromJson(Map<String, dynamic> json) => _$ShiftTotalItemFromJson(json);

@override@JsonKey(name: 'Samples') final  String? samples;
@override@JsonKey(name: 'qty') final  String? qty;
@override@JsonKey(name: 'FAT') final  String? fat;
@override@JsonKey(name: 'SNF') final  String? snf;
@override@JsonKey(name: 'Rate') final  String? rate;
@override@JsonKey(name: 'Amount') final  String? amount;
@override@JsonKey(name: 'Incentive_Rate') final  String? incentiveRate;
@override@JsonKey(name: 'Incentive_Amt') final  String? incentiveAmt;
@override@JsonKey(name: 'FATKG') final  String? fatKg;
@override@JsonKey(name: 'SNFKG') final  String? snfKg;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ShiftTotalItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftTotalItemCopyWith<_ShiftTotalItem> get copyWith => __$ShiftTotalItemCopyWithImpl<_ShiftTotalItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShiftTotalItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftTotalItem&&(identical(other.samples, samples) || other.samples == samples)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.incentiveRate, incentiveRate) || other.incentiveRate == incentiveRate)&&(identical(other.incentiveAmt, incentiveAmt) || other.incentiveAmt == incentiveAmt)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,samples,qty,fat,snf,rate,amount,incentiveRate,incentiveAmt,fatKg,snfKg,result);

@override
String toString() {
  return 'ShiftTotalItem(samples: $samples, qty: $qty, fat: $fat, snf: $snf, rate: $rate, amount: $amount, incentiveRate: $incentiveRate, incentiveAmt: $incentiveAmt, fatKg: $fatKg, snfKg: $snfKg, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ShiftTotalItemCopyWith<$Res> implements $ShiftTotalItemCopyWith<$Res> {
  factory _$ShiftTotalItemCopyWith(_ShiftTotalItem value, $Res Function(_ShiftTotalItem) _then) = __$ShiftTotalItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Samples') String? samples,@JsonKey(name: 'qty') String? qty,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'Rate') String? rate,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Incentive_Rate') String? incentiveRate,@JsonKey(name: 'Incentive_Amt') String? incentiveAmt,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ShiftTotalItemCopyWithImpl<$Res>
    implements _$ShiftTotalItemCopyWith<$Res> {
  __$ShiftTotalItemCopyWithImpl(this._self, this._then);

  final _ShiftTotalItem _self;
  final $Res Function(_ShiftTotalItem) _then;

/// Create a copy of ShiftTotalItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? samples = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? rate = freezed,Object? amount = freezed,Object? incentiveRate = freezed,Object? incentiveAmt = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? result = freezed,}) {
  return _then(_ShiftTotalItem(
samples: freezed == samples ? _self.samples : samples // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,incentiveRate: freezed == incentiveRate ? _self.incentiveRate : incentiveRate // ignore: cast_nullable_to_non_nullable
as String?,incentiveAmt: freezed == incentiveAmt ? _self.incentiveAmt : incentiveAmt // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShiftDeleteResponse {

@JsonKey(name: 'Response') String? get response;@JsonKey(name: 'Error') String? get error;
/// Create a copy of ShiftDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShiftDeleteResponseCopyWith<ShiftDeleteResponse> get copyWith => _$ShiftDeleteResponseCopyWithImpl<ShiftDeleteResponse>(this as ShiftDeleteResponse, _$identity);

  /// Serializes this ShiftDeleteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShiftDeleteResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'ShiftDeleteResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $ShiftDeleteResponseCopyWith<$Res>  {
  factory $ShiftDeleteResponseCopyWith(ShiftDeleteResponse value, $Res Function(ShiftDeleteResponse) _then) = _$ShiftDeleteResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$ShiftDeleteResponseCopyWithImpl<$Res>
    implements $ShiftDeleteResponseCopyWith<$Res> {
  _$ShiftDeleteResponseCopyWithImpl(this._self, this._then);

  final ShiftDeleteResponse _self;
  final $Res Function(ShiftDeleteResponse) _then;

/// Create a copy of ShiftDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShiftDeleteResponse].
extension ShiftDeleteResponsePatterns on ShiftDeleteResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShiftDeleteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShiftDeleteResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShiftDeleteResponse value)  $default,){
final _that = this;
switch (_that) {
case _ShiftDeleteResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShiftDeleteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ShiftDeleteResponse() when $default != null:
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
case _ShiftDeleteResponse() when $default != null:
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
case _ShiftDeleteResponse():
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
case _ShiftDeleteResponse() when $default != null:
return $default(_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ShiftDeleteResponse implements ShiftDeleteResponse {
  const _ShiftDeleteResponse({@JsonKey(name: 'Response') this.response, @JsonKey(name: 'Error') this.error});
  factory _ShiftDeleteResponse.fromJson(Map<String, dynamic> json) => _$ShiftDeleteResponseFromJson(json);

@override@JsonKey(name: 'Response') final  String? response;
@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of ShiftDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftDeleteResponseCopyWith<_ShiftDeleteResponse> get copyWith => __$ShiftDeleteResponseCopyWithImpl<_ShiftDeleteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShiftDeleteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftDeleteResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'ShiftDeleteResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ShiftDeleteResponseCopyWith<$Res> implements $ShiftDeleteResponseCopyWith<$Res> {
  factory _$ShiftDeleteResponseCopyWith(_ShiftDeleteResponse value, $Res Function(_ShiftDeleteResponse) _then) = __$ShiftDeleteResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$ShiftDeleteResponseCopyWithImpl<$Res>
    implements _$ShiftDeleteResponseCopyWith<$Res> {
  __$ShiftDeleteResponseCopyWithImpl(this._self, this._then);

  final _ShiftDeleteResponse _self;
  final $Res Function(_ShiftDeleteResponse) _then;

/// Create a copy of ShiftDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_ShiftDeleteResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ShiftBulkSaveResponse {

@JsonKey(name: 'Response') String? get response;@JsonKey(name: 'Loving') List<ShiftBulkLoving>? get loving;
/// Create a copy of ShiftBulkSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShiftBulkSaveResponseCopyWith<ShiftBulkSaveResponse> get copyWith => _$ShiftBulkSaveResponseCopyWithImpl<ShiftBulkSaveResponse>(this as ShiftBulkSaveResponse, _$identity);

  /// Serializes this ShiftBulkSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShiftBulkSaveResponse&&(identical(other.response, response) || other.response == response)&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'ShiftBulkSaveResponse(response: $response, loving: $loving)';
}


}

/// @nodoc
abstract mixin class $ShiftBulkSaveResponseCopyWith<$Res>  {
  factory $ShiftBulkSaveResponseCopyWith(ShiftBulkSaveResponse value, $Res Function(ShiftBulkSaveResponse) _then) = _$ShiftBulkSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Loving') List<ShiftBulkLoving>? loving
});




}
/// @nodoc
class _$ShiftBulkSaveResponseCopyWithImpl<$Res>
    implements $ShiftBulkSaveResponseCopyWith<$Res> {
  _$ShiftBulkSaveResponseCopyWithImpl(this._self, this._then);

  final ShiftBulkSaveResponse _self;
  final $Res Function(ShiftBulkSaveResponse) _then;

/// Create a copy of ShiftBulkSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,Object? loving = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<ShiftBulkLoving>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShiftBulkSaveResponse].
extension ShiftBulkSaveResponsePatterns on ShiftBulkSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShiftBulkSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShiftBulkSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShiftBulkSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _ShiftBulkSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShiftBulkSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ShiftBulkSaveResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Loving')  List<ShiftBulkLoving>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShiftBulkSaveResponse() when $default != null:
return $default(_that.response,_that.loving);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Loving')  List<ShiftBulkLoving>? loving)  $default,) {final _that = this;
switch (_that) {
case _ShiftBulkSaveResponse():
return $default(_that.response,_that.loving);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Loving')  List<ShiftBulkLoving>? loving)?  $default,) {final _that = this;
switch (_that) {
case _ShiftBulkSaveResponse() when $default != null:
return $default(_that.response,_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ShiftBulkSaveResponse implements ShiftBulkSaveResponse {
  const _ShiftBulkSaveResponse({@JsonKey(name: 'Response') this.response, @JsonKey(name: 'Loving') final  List<ShiftBulkLoving>? loving}): _loving = loving;
  factory _ShiftBulkSaveResponse.fromJson(Map<String, dynamic> json) => _$ShiftBulkSaveResponseFromJson(json);

@override@JsonKey(name: 'Response') final  String? response;
 final  List<ShiftBulkLoving>? _loving;
@override@JsonKey(name: 'Loving') List<ShiftBulkLoving>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ShiftBulkSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftBulkSaveResponseCopyWith<_ShiftBulkSaveResponse> get copyWith => __$ShiftBulkSaveResponseCopyWithImpl<_ShiftBulkSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShiftBulkSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftBulkSaveResponse&&(identical(other.response, response) || other.response == response)&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'ShiftBulkSaveResponse(response: $response, loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$ShiftBulkSaveResponseCopyWith<$Res> implements $ShiftBulkSaveResponseCopyWith<$Res> {
  factory _$ShiftBulkSaveResponseCopyWith(_ShiftBulkSaveResponse value, $Res Function(_ShiftBulkSaveResponse) _then) = __$ShiftBulkSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Loving') List<ShiftBulkLoving>? loving
});




}
/// @nodoc
class __$ShiftBulkSaveResponseCopyWithImpl<$Res>
    implements _$ShiftBulkSaveResponseCopyWith<$Res> {
  __$ShiftBulkSaveResponseCopyWithImpl(this._self, this._then);

  final _ShiftBulkSaveResponse _self;
  final $Res Function(_ShiftBulkSaveResponse) _then;

/// Create a copy of ShiftBulkSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,Object? loving = freezed,}) {
  return _then(_ShiftBulkSaveResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<ShiftBulkLoving>?,
  ));
}


}


/// @nodoc
mixin _$ShiftBulkLoving {

@JsonKey(name: 'Response_Code') List<ShiftTotalItem>? get responseCode;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'ERROR_Code') String? get errorCode;
/// Create a copy of ShiftBulkLoving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShiftBulkLovingCopyWith<ShiftBulkLoving> get copyWith => _$ShiftBulkLovingCopyWithImpl<ShiftBulkLoving>(this as ShiftBulkLoving, _$identity);

  /// Serializes this ShiftBulkLoving to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShiftBulkLoving&&const DeepCollectionEquality().equals(other.responseCode, responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(responseCode),result,errorCode);

@override
String toString() {
  return 'ShiftBulkLoving(responseCode: $responseCode, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $ShiftBulkLovingCopyWith<$Res>  {
  factory $ShiftBulkLovingCopyWith(ShiftBulkLoving value, $Res Function(ShiftBulkLoving) _then) = _$ShiftBulkLovingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response_Code') List<ShiftTotalItem>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class _$ShiftBulkLovingCopyWithImpl<$Res>
    implements $ShiftBulkLovingCopyWith<$Res> {
  _$ShiftBulkLovingCopyWithImpl(this._self, this._then);

  final ShiftBulkLoving _self;
  final $Res Function(ShiftBulkLoving) _then;

/// Create a copy of ShiftBulkLoving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_self.copyWith(
responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<ShiftTotalItem>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShiftBulkLoving].
extension ShiftBulkLovingPatterns on ShiftBulkLoving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShiftBulkLoving value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShiftBulkLoving() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShiftBulkLoving value)  $default,){
final _that = this;
switch (_that) {
case _ShiftBulkLoving():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShiftBulkLoving value)?  $default,){
final _that = this;
switch (_that) {
case _ShiftBulkLoving() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<ShiftTotalItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShiftBulkLoving() when $default != null:
return $default(_that.responseCode,_that.result,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<ShiftTotalItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _ShiftBulkLoving():
return $default(_that.responseCode,_that.result,_that.errorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response_Code')  List<ShiftTotalItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _ShiftBulkLoving() when $default != null:
return $default(_that.responseCode,_that.result,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ShiftBulkLoving implements ShiftBulkLoving {
  const _ShiftBulkLoving({@JsonKey(name: 'Response_Code') final  List<ShiftTotalItem>? responseCode, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'ERROR_Code') this.errorCode}): _responseCode = responseCode;
  factory _ShiftBulkLoving.fromJson(Map<String, dynamic> json) => _$ShiftBulkLovingFromJson(json);

 final  List<ShiftTotalItem>? _responseCode;
@override@JsonKey(name: 'Response_Code') List<ShiftTotalItem>? get responseCode {
  final value = _responseCode;
  if (value == null) return null;
  if (_responseCode is EqualUnmodifiableListView) return _responseCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;

/// Create a copy of ShiftBulkLoving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftBulkLovingCopyWith<_ShiftBulkLoving> get copyWith => __$ShiftBulkLovingCopyWithImpl<_ShiftBulkLoving>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShiftBulkLovingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftBulkLoving&&const DeepCollectionEquality().equals(other._responseCode, _responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_responseCode),result,errorCode);

@override
String toString() {
  return 'ShiftBulkLoving(responseCode: $responseCode, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$ShiftBulkLovingCopyWith<$Res> implements $ShiftBulkLovingCopyWith<$Res> {
  factory _$ShiftBulkLovingCopyWith(_ShiftBulkLoving value, $Res Function(_ShiftBulkLoving) _then) = __$ShiftBulkLovingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response_Code') List<ShiftTotalItem>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class __$ShiftBulkLovingCopyWithImpl<$Res>
    implements _$ShiftBulkLovingCopyWith<$Res> {
  __$ShiftBulkLovingCopyWithImpl(this._self, this._then);

  final _ShiftBulkLoving _self;
  final $Res Function(_ShiftBulkLoving) _then;

/// Create a copy of ShiftBulkLoving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_ShiftBulkLoving(
responseCode: freezed == responseCode ? _self._responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<ShiftTotalItem>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
