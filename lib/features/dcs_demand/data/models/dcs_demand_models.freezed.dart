// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dcs_demand_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ItemCodeListResponse {

@JsonKey(name: 'GetItemCodeList') List<DemandItemCode>? get items;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of ItemCodeListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemCodeListResponseCopyWith<ItemCodeListResponse> get copyWith => _$ItemCodeListResponseCopyWithImpl<ItemCodeListResponse>(this as ItemCodeListResponse, _$identity);

  /// Serializes this ItemCodeListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemCodeListResponse&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),errorMsg);

@override
String toString() {
  return 'ItemCodeListResponse(items: $items, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $ItemCodeListResponseCopyWith<$Res>  {
  factory $ItemCodeListResponseCopyWith(ItemCodeListResponse value, $Res Function(ItemCodeListResponse) _then) = _$ItemCodeListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetItemCodeList') List<DemandItemCode>? items,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$ItemCodeListResponseCopyWithImpl<$Res>
    implements $ItemCodeListResponseCopyWith<$Res> {
  _$ItemCodeListResponseCopyWithImpl(this._self, this._then);

  final ItemCodeListResponse _self;
  final $Res Function(ItemCodeListResponse) _then;

/// Create a copy of ItemCodeListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<DemandItemCode>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemCodeListResponse].
extension ItemCodeListResponsePatterns on ItemCodeListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemCodeListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemCodeListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemCodeListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ItemCodeListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemCodeListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ItemCodeListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetItemCodeList')  List<DemandItemCode>? items, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemCodeListResponse() when $default != null:
return $default(_that.items,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetItemCodeList')  List<DemandItemCode>? items, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _ItemCodeListResponse():
return $default(_that.items,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetItemCodeList')  List<DemandItemCode>? items, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _ItemCodeListResponse() when $default != null:
return $default(_that.items,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ItemCodeListResponse implements ItemCodeListResponse {
  const _ItemCodeListResponse({@JsonKey(name: 'GetItemCodeList') final  List<DemandItemCode>? items, @JsonKey(name: 'Error_Msg') this.errorMsg}): _items = items;
  factory _ItemCodeListResponse.fromJson(Map<String, dynamic> json) => _$ItemCodeListResponseFromJson(json);

 final  List<DemandItemCode>? _items;
@override@JsonKey(name: 'GetItemCodeList') List<DemandItemCode>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of ItemCodeListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemCodeListResponseCopyWith<_ItemCodeListResponse> get copyWith => __$ItemCodeListResponseCopyWithImpl<_ItemCodeListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemCodeListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemCodeListResponse&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),errorMsg);

@override
String toString() {
  return 'ItemCodeListResponse(items: $items, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$ItemCodeListResponseCopyWith<$Res> implements $ItemCodeListResponseCopyWith<$Res> {
  factory _$ItemCodeListResponseCopyWith(_ItemCodeListResponse value, $Res Function(_ItemCodeListResponse) _then) = __$ItemCodeListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetItemCodeList') List<DemandItemCode>? items,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$ItemCodeListResponseCopyWithImpl<$Res>
    implements _$ItemCodeListResponseCopyWith<$Res> {
  __$ItemCodeListResponseCopyWithImpl(this._self, this._then);

  final _ItemCodeListResponse _self;
  final $Res Function(_ItemCodeListResponse) _then;

/// Create a copy of ItemCodeListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? errorMsg = freezed,}) {
  return _then(_ItemCodeListResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<DemandItemCode>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DemandItemCode {

@JsonKey(name: 'Item') String? get item;@JsonKey(name: 'ItemDesc') String? get itemDesc;@JsonKey(name: 'Short_Description') String? get shortDescription;@JsonKey(name: 'UOM_Code') String? get uomCode;@JsonKey(name: 'Result') String? get result;
/// Create a copy of DemandItemCode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DemandItemCodeCopyWith<DemandItemCode> get copyWith => _$DemandItemCodeCopyWithImpl<DemandItemCode>(this as DemandItemCode, _$identity);

  /// Serializes this DemandItemCode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DemandItemCode&&(identical(other.item, item) || other.item == item)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.uomCode, uomCode) || other.uomCode == uomCode)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,itemDesc,shortDescription,uomCode,result);

@override
String toString() {
  return 'DemandItemCode(item: $item, itemDesc: $itemDesc, shortDescription: $shortDescription, uomCode: $uomCode, result: $result)';
}


}

/// @nodoc
abstract mixin class $DemandItemCodeCopyWith<$Res>  {
  factory $DemandItemCodeCopyWith(DemandItemCode value, $Res Function(DemandItemCode) _then) = _$DemandItemCodeCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Item') String? item,@JsonKey(name: 'ItemDesc') String? itemDesc,@JsonKey(name: 'Short_Description') String? shortDescription,@JsonKey(name: 'UOM_Code') String? uomCode,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$DemandItemCodeCopyWithImpl<$Res>
    implements $DemandItemCodeCopyWith<$Res> {
  _$DemandItemCodeCopyWithImpl(this._self, this._then);

  final DemandItemCode _self;
  final $Res Function(DemandItemCode) _then;

/// Create a copy of DemandItemCode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = freezed,Object? itemDesc = freezed,Object? shortDescription = freezed,Object? uomCode = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,uomCode: freezed == uomCode ? _self.uomCode : uomCode // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DemandItemCode].
extension DemandItemCodePatterns on DemandItemCode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DemandItemCode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DemandItemCode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DemandItemCode value)  $default,){
final _that = this;
switch (_that) {
case _DemandItemCode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DemandItemCode value)?  $default,){
final _that = this;
switch (_that) {
case _DemandItemCode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Item')  String? item, @JsonKey(name: 'ItemDesc')  String? itemDesc, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DemandItemCode() when $default != null:
return $default(_that.item,_that.itemDesc,_that.shortDescription,_that.uomCode,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Item')  String? item, @JsonKey(name: 'ItemDesc')  String? itemDesc, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _DemandItemCode():
return $default(_that.item,_that.itemDesc,_that.shortDescription,_that.uomCode,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Item')  String? item, @JsonKey(name: 'ItemDesc')  String? itemDesc, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'UOM_Code')  String? uomCode, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _DemandItemCode() when $default != null:
return $default(_that.item,_that.itemDesc,_that.shortDescription,_that.uomCode,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DemandItemCode implements DemandItemCode {
  const _DemandItemCode({@JsonKey(name: 'Item') this.item, @JsonKey(name: 'ItemDesc') this.itemDesc, @JsonKey(name: 'Short_Description') this.shortDescription, @JsonKey(name: 'UOM_Code') this.uomCode, @JsonKey(name: 'Result') this.result});
  factory _DemandItemCode.fromJson(Map<String, dynamic> json) => _$DemandItemCodeFromJson(json);

@override@JsonKey(name: 'Item') final  String? item;
@override@JsonKey(name: 'ItemDesc') final  String? itemDesc;
@override@JsonKey(name: 'Short_Description') final  String? shortDescription;
@override@JsonKey(name: 'UOM_Code') final  String? uomCode;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of DemandItemCode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DemandItemCodeCopyWith<_DemandItemCode> get copyWith => __$DemandItemCodeCopyWithImpl<_DemandItemCode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DemandItemCodeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DemandItemCode&&(identical(other.item, item) || other.item == item)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.uomCode, uomCode) || other.uomCode == uomCode)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,item,itemDesc,shortDescription,uomCode,result);

@override
String toString() {
  return 'DemandItemCode(item: $item, itemDesc: $itemDesc, shortDescription: $shortDescription, uomCode: $uomCode, result: $result)';
}


}

/// @nodoc
abstract mixin class _$DemandItemCodeCopyWith<$Res> implements $DemandItemCodeCopyWith<$Res> {
  factory _$DemandItemCodeCopyWith(_DemandItemCode value, $Res Function(_DemandItemCode) _then) = __$DemandItemCodeCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Item') String? item,@JsonKey(name: 'ItemDesc') String? itemDesc,@JsonKey(name: 'Short_Description') String? shortDescription,@JsonKey(name: 'UOM_Code') String? uomCode,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$DemandItemCodeCopyWithImpl<$Res>
    implements _$DemandItemCodeCopyWith<$Res> {
  __$DemandItemCodeCopyWithImpl(this._self, this._then);

  final _DemandItemCode _self;
  final $Res Function(_DemandItemCode) _then;

/// Create a copy of DemandItemCode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = freezed,Object? itemDesc = freezed,Object? shortDescription = freezed,Object? uomCode = freezed,Object? result = freezed,}) {
  return _then(_DemandItemCode(
item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,uomCode: freezed == uomCode ? _self.uomCode : uomCode // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ItemPriceResponse {

@JsonKey(name: 'GetItemPrice') List<ItemPriceRow>? get prices;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of ItemPriceResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemPriceResponseCopyWith<ItemPriceResponse> get copyWith => _$ItemPriceResponseCopyWithImpl<ItemPriceResponse>(this as ItemPriceResponse, _$identity);

  /// Serializes this ItemPriceResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemPriceResponse&&const DeepCollectionEquality().equals(other.prices, prices)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(prices),result,errorMsg);

@override
String toString() {
  return 'ItemPriceResponse(prices: $prices, result: $result, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $ItemPriceResponseCopyWith<$Res>  {
  factory $ItemPriceResponseCopyWith(ItemPriceResponse value, $Res Function(ItemPriceResponse) _then) = _$ItemPriceResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetItemPrice') List<ItemPriceRow>? prices,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$ItemPriceResponseCopyWithImpl<$Res>
    implements $ItemPriceResponseCopyWith<$Res> {
  _$ItemPriceResponseCopyWithImpl(this._self, this._then);

  final ItemPriceResponse _self;
  final $Res Function(ItemPriceResponse) _then;

/// Create a copy of ItemPriceResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? prices = freezed,Object? result = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
prices: freezed == prices ? _self.prices : prices // ignore: cast_nullable_to_non_nullable
as List<ItemPriceRow>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemPriceResponse].
extension ItemPriceResponsePatterns on ItemPriceResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemPriceResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemPriceResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemPriceResponse value)  $default,){
final _that = this;
switch (_that) {
case _ItemPriceResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemPriceResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ItemPriceResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetItemPrice')  List<ItemPriceRow>? prices, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemPriceResponse() when $default != null:
return $default(_that.prices,_that.result,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetItemPrice')  List<ItemPriceRow>? prices, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _ItemPriceResponse():
return $default(_that.prices,_that.result,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetItemPrice')  List<ItemPriceRow>? prices, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _ItemPriceResponse() when $default != null:
return $default(_that.prices,_that.result,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ItemPriceResponse implements ItemPriceResponse {
  const _ItemPriceResponse({@JsonKey(name: 'GetItemPrice') final  List<ItemPriceRow>? prices, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'Error_Msg') this.errorMsg}): _prices = prices;
  factory _ItemPriceResponse.fromJson(Map<String, dynamic> json) => _$ItemPriceResponseFromJson(json);

 final  List<ItemPriceRow>? _prices;
@override@JsonKey(name: 'GetItemPrice') List<ItemPriceRow>? get prices {
  final value = _prices;
  if (value == null) return null;
  if (_prices is EqualUnmodifiableListView) return _prices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of ItemPriceResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemPriceResponseCopyWith<_ItemPriceResponse> get copyWith => __$ItemPriceResponseCopyWithImpl<_ItemPriceResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemPriceResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemPriceResponse&&const DeepCollectionEquality().equals(other._prices, _prices)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_prices),result,errorMsg);

@override
String toString() {
  return 'ItemPriceResponse(prices: $prices, result: $result, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$ItemPriceResponseCopyWith<$Res> implements $ItemPriceResponseCopyWith<$Res> {
  factory _$ItemPriceResponseCopyWith(_ItemPriceResponse value, $Res Function(_ItemPriceResponse) _then) = __$ItemPriceResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetItemPrice') List<ItemPriceRow>? prices,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$ItemPriceResponseCopyWithImpl<$Res>
    implements _$ItemPriceResponseCopyWith<$Res> {
  __$ItemPriceResponseCopyWithImpl(this._self, this._then);

  final _ItemPriceResponse _self;
  final $Res Function(_ItemPriceResponse) _then;

/// Create a copy of ItemPriceResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prices = freezed,Object? result = freezed,Object? errorMsg = freezed,}) {
  return _then(_ItemPriceResponse(
prices: freezed == prices ? _self._prices : prices // ignore: cast_nullable_to_non_nullable
as List<ItemPriceRow>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ItemPriceRow {

@JsonKey(name: 'PK_Id') dynamic get pkId;@JsonKey(name: 'Rate') dynamic get rate;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ItemPriceRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemPriceRowCopyWith<ItemPriceRow> get copyWith => _$ItemPriceRowCopyWithImpl<ItemPriceRow>(this as ItemPriceRow, _$identity);

  /// Serializes this ItemPriceRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemPriceRow&&const DeepCollectionEquality().equals(other.pkId, pkId)&&const DeepCollectionEquality().equals(other.rate, rate)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(pkId),const DeepCollectionEquality().hash(rate),result);

@override
String toString() {
  return 'ItemPriceRow(pkId: $pkId, rate: $rate, result: $result)';
}


}

/// @nodoc
abstract mixin class $ItemPriceRowCopyWith<$Res>  {
  factory $ItemPriceRowCopyWith(ItemPriceRow value, $Res Function(ItemPriceRow) _then) = _$ItemPriceRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'PK_Id') dynamic pkId,@JsonKey(name: 'Rate') dynamic rate,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ItemPriceRowCopyWithImpl<$Res>
    implements $ItemPriceRowCopyWith<$Res> {
  _$ItemPriceRowCopyWithImpl(this._self, this._then);

  final ItemPriceRow _self;
  final $Res Function(ItemPriceRow) _then;

/// Create a copy of ItemPriceRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pkId = freezed,Object? rate = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as dynamic,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as dynamic,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemPriceRow].
extension ItemPriceRowPatterns on ItemPriceRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemPriceRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemPriceRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemPriceRow value)  $default,){
final _that = this;
switch (_that) {
case _ItemPriceRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemPriceRow value)?  $default,){
final _that = this;
switch (_that) {
case _ItemPriceRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_Id')  dynamic pkId, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemPriceRow() when $default != null:
return $default(_that.pkId,_that.rate,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_Id')  dynamic pkId, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ItemPriceRow():
return $default(_that.pkId,_that.rate,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'PK_Id')  dynamic pkId, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ItemPriceRow() when $default != null:
return $default(_that.pkId,_that.rate,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ItemPriceRow implements ItemPriceRow {
  const _ItemPriceRow({@JsonKey(name: 'PK_Id') this.pkId, @JsonKey(name: 'Rate') this.rate, @JsonKey(name: 'Result') this.result});
  factory _ItemPriceRow.fromJson(Map<String, dynamic> json) => _$ItemPriceRowFromJson(json);

@override@JsonKey(name: 'PK_Id') final  dynamic pkId;
@override@JsonKey(name: 'Rate') final  dynamic rate;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ItemPriceRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemPriceRowCopyWith<_ItemPriceRow> get copyWith => __$ItemPriceRowCopyWithImpl<_ItemPriceRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemPriceRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemPriceRow&&const DeepCollectionEquality().equals(other.pkId, pkId)&&const DeepCollectionEquality().equals(other.rate, rate)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(pkId),const DeepCollectionEquality().hash(rate),result);

@override
String toString() {
  return 'ItemPriceRow(pkId: $pkId, rate: $rate, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ItemPriceRowCopyWith<$Res> implements $ItemPriceRowCopyWith<$Res> {
  factory _$ItemPriceRowCopyWith(_ItemPriceRow value, $Res Function(_ItemPriceRow) _then) = __$ItemPriceRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'PK_Id') dynamic pkId,@JsonKey(name: 'Rate') dynamic rate,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ItemPriceRowCopyWithImpl<$Res>
    implements _$ItemPriceRowCopyWith<$Res> {
  __$ItemPriceRowCopyWithImpl(this._self, this._then);

  final _ItemPriceRow _self;
  final $Res Function(_ItemPriceRow) _then;

/// Create a copy of ItemPriceRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pkId = freezed,Object? rate = freezed,Object? result = freezed,}) {
  return _then(_ItemPriceRow(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as dynamic,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as dynamic,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsDemandReportResponse {

@JsonKey(name: 'GetDCSDemandReport') List<DcsDemandRow>? get rows;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of DcsDemandReportResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsDemandReportResponseCopyWith<DcsDemandReportResponse> get copyWith => _$DcsDemandReportResponseCopyWithImpl<DcsDemandReportResponse>(this as DcsDemandReportResponse, _$identity);

  /// Serializes this DcsDemandReportResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsDemandReportResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),result,errorMsg);

@override
String toString() {
  return 'DcsDemandReportResponse(rows: $rows, result: $result, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $DcsDemandReportResponseCopyWith<$Res>  {
  factory $DcsDemandReportResponseCopyWith(DcsDemandReportResponse value, $Res Function(DcsDemandReportResponse) _then) = _$DcsDemandReportResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetDCSDemandReport') List<DcsDemandRow>? rows,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$DcsDemandReportResponseCopyWithImpl<$Res>
    implements $DcsDemandReportResponseCopyWith<$Res> {
  _$DcsDemandReportResponseCopyWithImpl(this._self, this._then);

  final DcsDemandReportResponse _self;
  final $Res Function(DcsDemandReportResponse) _then;

/// Create a copy of DcsDemandReportResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? result = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<DcsDemandRow>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsDemandReportResponse].
extension DcsDemandReportResponsePatterns on DcsDemandReportResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsDemandReportResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsDemandReportResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsDemandReportResponse value)  $default,){
final _that = this;
switch (_that) {
case _DcsDemandReportResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsDemandReportResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DcsDemandReportResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetDCSDemandReport')  List<DcsDemandRow>? rows, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsDemandReportResponse() when $default != null:
return $default(_that.rows,_that.result,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetDCSDemandReport')  List<DcsDemandRow>? rows, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _DcsDemandReportResponse():
return $default(_that.rows,_that.result,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetDCSDemandReport')  List<DcsDemandRow>? rows, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _DcsDemandReportResponse() when $default != null:
return $default(_that.rows,_that.result,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsDemandReportResponse implements DcsDemandReportResponse {
  const _DcsDemandReportResponse({@JsonKey(name: 'GetDCSDemandReport') final  List<DcsDemandRow>? rows, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'Error_Msg') this.errorMsg}): _rows = rows;
  factory _DcsDemandReportResponse.fromJson(Map<String, dynamic> json) => _$DcsDemandReportResponseFromJson(json);

 final  List<DcsDemandRow>? _rows;
@override@JsonKey(name: 'GetDCSDemandReport') List<DcsDemandRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of DcsDemandReportResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsDemandReportResponseCopyWith<_DcsDemandReportResponse> get copyWith => __$DcsDemandReportResponseCopyWithImpl<_DcsDemandReportResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsDemandReportResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsDemandReportResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),result,errorMsg);

@override
String toString() {
  return 'DcsDemandReportResponse(rows: $rows, result: $result, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$DcsDemandReportResponseCopyWith<$Res> implements $DcsDemandReportResponseCopyWith<$Res> {
  factory _$DcsDemandReportResponseCopyWith(_DcsDemandReportResponse value, $Res Function(_DcsDemandReportResponse) _then) = __$DcsDemandReportResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetDCSDemandReport') List<DcsDemandRow>? rows,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$DcsDemandReportResponseCopyWithImpl<$Res>
    implements _$DcsDemandReportResponseCopyWith<$Res> {
  __$DcsDemandReportResponseCopyWithImpl(this._self, this._then);

  final _DcsDemandReportResponse _self;
  final $Res Function(_DcsDemandReportResponse) _then;

/// Create a copy of DcsDemandReportResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? result = freezed,Object? errorMsg = freezed,}) {
  return _then(_DcsDemandReportResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<DcsDemandRow>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsDemandRow {

@JsonKey(name: 'PK_Id') dynamic get pkId;@JsonKey(name: 'Doc_Date') String? get docDate;@JsonKey(name: 'Item_Code') String? get itemCode;@JsonKey(name: 'Item_Description') String? get itemDescription;@JsonKey(name: 'Qty') dynamic get qty;@JsonKey(name: 'Approve_Qty') dynamic get approveQty;@JsonKey(name: 'UOM') String? get uom;@JsonKey(name: 'Rate') dynamic get rate;@JsonKey(name: 'Amount') dynamic get amount;@JsonKey(name: 'Price_code') dynamic get priceCode;@JsonKey(name: 'Status') dynamic get status;@JsonKey(name: 'Result') String? get result;
/// Create a copy of DcsDemandRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsDemandRowCopyWith<DcsDemandRow> get copyWith => _$DcsDemandRowCopyWithImpl<DcsDemandRow>(this as DcsDemandRow, _$identity);

  /// Serializes this DcsDemandRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsDemandRow&&const DeepCollectionEquality().equals(other.pkId, pkId)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDescription, itemDescription) || other.itemDescription == itemDescription)&&const DeepCollectionEquality().equals(other.qty, qty)&&const DeepCollectionEquality().equals(other.approveQty, approveQty)&&(identical(other.uom, uom) || other.uom == uom)&&const DeepCollectionEquality().equals(other.rate, rate)&&const DeepCollectionEquality().equals(other.amount, amount)&&const DeepCollectionEquality().equals(other.priceCode, priceCode)&&const DeepCollectionEquality().equals(other.status, status)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(pkId),docDate,itemCode,itemDescription,const DeepCollectionEquality().hash(qty),const DeepCollectionEquality().hash(approveQty),uom,const DeepCollectionEquality().hash(rate),const DeepCollectionEquality().hash(amount),const DeepCollectionEquality().hash(priceCode),const DeepCollectionEquality().hash(status),result);

@override
String toString() {
  return 'DcsDemandRow(pkId: $pkId, docDate: $docDate, itemCode: $itemCode, itemDescription: $itemDescription, qty: $qty, approveQty: $approveQty, uom: $uom, rate: $rate, amount: $amount, priceCode: $priceCode, status: $status, result: $result)';
}


}

/// @nodoc
abstract mixin class $DcsDemandRowCopyWith<$Res>  {
  factory $DcsDemandRowCopyWith(DcsDemandRow value, $Res Function(DcsDemandRow) _then) = _$DcsDemandRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'PK_Id') dynamic pkId,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'Item_Description') String? itemDescription,@JsonKey(name: 'Qty') dynamic qty,@JsonKey(name: 'Approve_Qty') dynamic approveQty,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'Rate') dynamic rate,@JsonKey(name: 'Amount') dynamic amount,@JsonKey(name: 'Price_code') dynamic priceCode,@JsonKey(name: 'Status') dynamic status,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$DcsDemandRowCopyWithImpl<$Res>
    implements $DcsDemandRowCopyWith<$Res> {
  _$DcsDemandRowCopyWithImpl(this._self, this._then);

  final DcsDemandRow _self;
  final $Res Function(DcsDemandRow) _then;

/// Create a copy of DcsDemandRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pkId = freezed,Object? docDate = freezed,Object? itemCode = freezed,Object? itemDescription = freezed,Object? qty = freezed,Object? approveQty = freezed,Object? uom = freezed,Object? rate = freezed,Object? amount = freezed,Object? priceCode = freezed,Object? status = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as dynamic,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDescription: freezed == itemDescription ? _self.itemDescription : itemDescription // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as dynamic,approveQty: freezed == approveQty ? _self.approveQty : approveQty // ignore: cast_nullable_to_non_nullable
as dynamic,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as dynamic,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as dynamic,priceCode: freezed == priceCode ? _self.priceCode : priceCode // ignore: cast_nullable_to_non_nullable
as dynamic,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as dynamic,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsDemandRow].
extension DcsDemandRowPatterns on DcsDemandRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsDemandRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsDemandRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsDemandRow value)  $default,){
final _that = this;
switch (_that) {
case _DcsDemandRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsDemandRow value)?  $default,){
final _that = this;
switch (_that) {
case _DcsDemandRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_Id')  dynamic pkId, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Description')  String? itemDescription, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'Approve_Qty')  dynamic approveQty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'Amount')  dynamic amount, @JsonKey(name: 'Price_code')  dynamic priceCode, @JsonKey(name: 'Status')  dynamic status, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsDemandRow() when $default != null:
return $default(_that.pkId,_that.docDate,_that.itemCode,_that.itemDescription,_that.qty,_that.approveQty,_that.uom,_that.rate,_that.amount,_that.priceCode,_that.status,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_Id')  dynamic pkId, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Description')  String? itemDescription, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'Approve_Qty')  dynamic approveQty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'Amount')  dynamic amount, @JsonKey(name: 'Price_code')  dynamic priceCode, @JsonKey(name: 'Status')  dynamic status, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _DcsDemandRow():
return $default(_that.pkId,_that.docDate,_that.itemCode,_that.itemDescription,_that.qty,_that.approveQty,_that.uom,_that.rate,_that.amount,_that.priceCode,_that.status,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'PK_Id')  dynamic pkId, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Description')  String? itemDescription, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'Approve_Qty')  dynamic approveQty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'Amount')  dynamic amount, @JsonKey(name: 'Price_code')  dynamic priceCode, @JsonKey(name: 'Status')  dynamic status, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _DcsDemandRow() when $default != null:
return $default(_that.pkId,_that.docDate,_that.itemCode,_that.itemDescription,_that.qty,_that.approveQty,_that.uom,_that.rate,_that.amount,_that.priceCode,_that.status,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsDemandRow implements DcsDemandRow {
  const _DcsDemandRow({@JsonKey(name: 'PK_Id') this.pkId, @JsonKey(name: 'Doc_Date') this.docDate, @JsonKey(name: 'Item_Code') this.itemCode, @JsonKey(name: 'Item_Description') this.itemDescription, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'Approve_Qty') this.approveQty, @JsonKey(name: 'UOM') this.uom, @JsonKey(name: 'Rate') this.rate, @JsonKey(name: 'Amount') this.amount, @JsonKey(name: 'Price_code') this.priceCode, @JsonKey(name: 'Status') this.status, @JsonKey(name: 'Result') this.result});
  factory _DcsDemandRow.fromJson(Map<String, dynamic> json) => _$DcsDemandRowFromJson(json);

@override@JsonKey(name: 'PK_Id') final  dynamic pkId;
@override@JsonKey(name: 'Doc_Date') final  String? docDate;
@override@JsonKey(name: 'Item_Code') final  String? itemCode;
@override@JsonKey(name: 'Item_Description') final  String? itemDescription;
@override@JsonKey(name: 'Qty') final  dynamic qty;
@override@JsonKey(name: 'Approve_Qty') final  dynamic approveQty;
@override@JsonKey(name: 'UOM') final  String? uom;
@override@JsonKey(name: 'Rate') final  dynamic rate;
@override@JsonKey(name: 'Amount') final  dynamic amount;
@override@JsonKey(name: 'Price_code') final  dynamic priceCode;
@override@JsonKey(name: 'Status') final  dynamic status;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of DcsDemandRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsDemandRowCopyWith<_DcsDemandRow> get copyWith => __$DcsDemandRowCopyWithImpl<_DcsDemandRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsDemandRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsDemandRow&&const DeepCollectionEquality().equals(other.pkId, pkId)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDescription, itemDescription) || other.itemDescription == itemDescription)&&const DeepCollectionEquality().equals(other.qty, qty)&&const DeepCollectionEquality().equals(other.approveQty, approveQty)&&(identical(other.uom, uom) || other.uom == uom)&&const DeepCollectionEquality().equals(other.rate, rate)&&const DeepCollectionEquality().equals(other.amount, amount)&&const DeepCollectionEquality().equals(other.priceCode, priceCode)&&const DeepCollectionEquality().equals(other.status, status)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(pkId),docDate,itemCode,itemDescription,const DeepCollectionEquality().hash(qty),const DeepCollectionEquality().hash(approveQty),uom,const DeepCollectionEquality().hash(rate),const DeepCollectionEquality().hash(amount),const DeepCollectionEquality().hash(priceCode),const DeepCollectionEquality().hash(status),result);

@override
String toString() {
  return 'DcsDemandRow(pkId: $pkId, docDate: $docDate, itemCode: $itemCode, itemDescription: $itemDescription, qty: $qty, approveQty: $approveQty, uom: $uom, rate: $rate, amount: $amount, priceCode: $priceCode, status: $status, result: $result)';
}


}

/// @nodoc
abstract mixin class _$DcsDemandRowCopyWith<$Res> implements $DcsDemandRowCopyWith<$Res> {
  factory _$DcsDemandRowCopyWith(_DcsDemandRow value, $Res Function(_DcsDemandRow) _then) = __$DcsDemandRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'PK_Id') dynamic pkId,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'Item_Description') String? itemDescription,@JsonKey(name: 'Qty') dynamic qty,@JsonKey(name: 'Approve_Qty') dynamic approveQty,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'Rate') dynamic rate,@JsonKey(name: 'Amount') dynamic amount,@JsonKey(name: 'Price_code') dynamic priceCode,@JsonKey(name: 'Status') dynamic status,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$DcsDemandRowCopyWithImpl<$Res>
    implements _$DcsDemandRowCopyWith<$Res> {
  __$DcsDemandRowCopyWithImpl(this._self, this._then);

  final _DcsDemandRow _self;
  final $Res Function(_DcsDemandRow) _then;

/// Create a copy of DcsDemandRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pkId = freezed,Object? docDate = freezed,Object? itemCode = freezed,Object? itemDescription = freezed,Object? qty = freezed,Object? approveQty = freezed,Object? uom = freezed,Object? rate = freezed,Object? amount = freezed,Object? priceCode = freezed,Object? status = freezed,Object? result = freezed,}) {
  return _then(_DcsDemandRow(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as dynamic,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDescription: freezed == itemDescription ? _self.itemDescription : itemDescription // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as dynamic,approveQty: freezed == approveQty ? _self.approveQty : approveQty // ignore: cast_nullable_to_non_nullable
as dynamic,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as dynamic,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as dynamic,priceCode: freezed == priceCode ? _self.priceCode : priceCode // ignore: cast_nullable_to_non_nullable
as dynamic,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as dynamic,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsDemandSaveResponse {

@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'Response') String? get response;@JsonKey(name: 'Error') String? get error;
/// Create a copy of DcsDemandSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsDemandSaveResponseCopyWith<DcsDemandSaveResponse> get copyWith => _$DcsDemandSaveResponseCopyWithImpl<DcsDemandSaveResponse>(this as DcsDemandSaveResponse, _$identity);

  /// Serializes this DcsDemandSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsDemandSaveResponse&&(identical(other.result, result) || other.result == result)&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,response,error);

@override
String toString() {
  return 'DcsDemandSaveResponse(result: $result, response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $DcsDemandSaveResponseCopyWith<$Res>  {
  factory $DcsDemandSaveResponseCopyWith(DcsDemandSaveResponse value, $Res Function(DcsDemandSaveResponse) _then) = _$DcsDemandSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$DcsDemandSaveResponseCopyWithImpl<$Res>
    implements $DcsDemandSaveResponseCopyWith<$Res> {
  _$DcsDemandSaveResponseCopyWithImpl(this._self, this._then);

  final DcsDemandSaveResponse _self;
  final $Res Function(DcsDemandSaveResponse) _then;

/// Create a copy of DcsDemandSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsDemandSaveResponse].
extension DcsDemandSaveResponsePatterns on DcsDemandSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsDemandSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsDemandSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsDemandSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _DcsDemandSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsDemandSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DcsDemandSaveResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsDemandSaveResponse() when $default != null:
return $default(_that.result,_that.response,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _DcsDemandSaveResponse():
return $default(_that.result,_that.response,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _DcsDemandSaveResponse() when $default != null:
return $default(_that.result,_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsDemandSaveResponse implements DcsDemandSaveResponse {
  const _DcsDemandSaveResponse({@JsonKey(name: 'Result') this.result, @JsonKey(name: 'Response') this.response, @JsonKey(name: 'Error') this.error});
  factory _DcsDemandSaveResponse.fromJson(Map<String, dynamic> json) => _$DcsDemandSaveResponseFromJson(json);

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'Response') final  String? response;
@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of DcsDemandSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsDemandSaveResponseCopyWith<_DcsDemandSaveResponse> get copyWith => __$DcsDemandSaveResponseCopyWithImpl<_DcsDemandSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsDemandSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsDemandSaveResponse&&(identical(other.result, result) || other.result == result)&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,response,error);

@override
String toString() {
  return 'DcsDemandSaveResponse(result: $result, response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$DcsDemandSaveResponseCopyWith<$Res> implements $DcsDemandSaveResponseCopyWith<$Res> {
  factory _$DcsDemandSaveResponseCopyWith(_DcsDemandSaveResponse value, $Res Function(_DcsDemandSaveResponse) _then) = __$DcsDemandSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$DcsDemandSaveResponseCopyWithImpl<$Res>
    implements _$DcsDemandSaveResponseCopyWith<$Res> {
  __$DcsDemandSaveResponseCopyWithImpl(this._self, this._then);

  final _DcsDemandSaveResponse _self;
  final $Res Function(_DcsDemandSaveResponse) _then;

/// Create a copy of DcsDemandSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? response = freezed,Object? error = freezed,}) {
  return _then(_DcsDemandSaveResponse(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsApprovedDemandResponse {

@JsonKey(name: 'GetDCSDemandApprovedQTYReport') List<DcsApprovedDemandRow>? get rows;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of DcsApprovedDemandResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsApprovedDemandResponseCopyWith<DcsApprovedDemandResponse> get copyWith => _$DcsApprovedDemandResponseCopyWithImpl<DcsApprovedDemandResponse>(this as DcsApprovedDemandResponse, _$identity);

  /// Serializes this DcsApprovedDemandResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsApprovedDemandResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),result,errorMsg);

@override
String toString() {
  return 'DcsApprovedDemandResponse(rows: $rows, result: $result, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $DcsApprovedDemandResponseCopyWith<$Res>  {
  factory $DcsApprovedDemandResponseCopyWith(DcsApprovedDemandResponse value, $Res Function(DcsApprovedDemandResponse) _then) = _$DcsApprovedDemandResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetDCSDemandApprovedQTYReport') List<DcsApprovedDemandRow>? rows,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$DcsApprovedDemandResponseCopyWithImpl<$Res>
    implements $DcsApprovedDemandResponseCopyWith<$Res> {
  _$DcsApprovedDemandResponseCopyWithImpl(this._self, this._then);

  final DcsApprovedDemandResponse _self;
  final $Res Function(DcsApprovedDemandResponse) _then;

/// Create a copy of DcsApprovedDemandResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? result = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<DcsApprovedDemandRow>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsApprovedDemandResponse].
extension DcsApprovedDemandResponsePatterns on DcsApprovedDemandResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsApprovedDemandResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsApprovedDemandResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsApprovedDemandResponse value)  $default,){
final _that = this;
switch (_that) {
case _DcsApprovedDemandResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsApprovedDemandResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DcsApprovedDemandResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetDCSDemandApprovedQTYReport')  List<DcsApprovedDemandRow>? rows, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsApprovedDemandResponse() when $default != null:
return $default(_that.rows,_that.result,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetDCSDemandApprovedQTYReport')  List<DcsApprovedDemandRow>? rows, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _DcsApprovedDemandResponse():
return $default(_that.rows,_that.result,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetDCSDemandApprovedQTYReport')  List<DcsApprovedDemandRow>? rows, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _DcsApprovedDemandResponse() when $default != null:
return $default(_that.rows,_that.result,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsApprovedDemandResponse implements DcsApprovedDemandResponse {
  const _DcsApprovedDemandResponse({@JsonKey(name: 'GetDCSDemandApprovedQTYReport') final  List<DcsApprovedDemandRow>? rows, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'Error_Msg') this.errorMsg}): _rows = rows;
  factory _DcsApprovedDemandResponse.fromJson(Map<String, dynamic> json) => _$DcsApprovedDemandResponseFromJson(json);

 final  List<DcsApprovedDemandRow>? _rows;
@override@JsonKey(name: 'GetDCSDemandApprovedQTYReport') List<DcsApprovedDemandRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of DcsApprovedDemandResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsApprovedDemandResponseCopyWith<_DcsApprovedDemandResponse> get copyWith => __$DcsApprovedDemandResponseCopyWithImpl<_DcsApprovedDemandResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsApprovedDemandResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsApprovedDemandResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),result,errorMsg);

@override
String toString() {
  return 'DcsApprovedDemandResponse(rows: $rows, result: $result, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$DcsApprovedDemandResponseCopyWith<$Res> implements $DcsApprovedDemandResponseCopyWith<$Res> {
  factory _$DcsApprovedDemandResponseCopyWith(_DcsApprovedDemandResponse value, $Res Function(_DcsApprovedDemandResponse) _then) = __$DcsApprovedDemandResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetDCSDemandApprovedQTYReport') List<DcsApprovedDemandRow>? rows,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$DcsApprovedDemandResponseCopyWithImpl<$Res>
    implements _$DcsApprovedDemandResponseCopyWith<$Res> {
  __$DcsApprovedDemandResponseCopyWithImpl(this._self, this._then);

  final _DcsApprovedDemandResponse _self;
  final $Res Function(_DcsApprovedDemandResponse) _then;

/// Create a copy of DcsApprovedDemandResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? result = freezed,Object? errorMsg = freezed,}) {
  return _then(_DcsApprovedDemandResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<DcsApprovedDemandRow>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsApprovedDemandRow {

@JsonKey(name: 'PK_Id') dynamic get pkId;@JsonKey(name: 'Doc_Date') String? get docDate;@JsonKey(name: 'Item_Code') String? get itemCode;@JsonKey(name: 'Item_Description') String? get itemDescription;@JsonKey(name: 'Qty') dynamic get qty;@JsonKey(name: 'Approve_Qty') dynamic get approveQty;@JsonKey(name: 'UOM') String? get uom;@JsonKey(name: 'Rate') dynamic get rate;@JsonKey(name: 'Amount') dynamic get amount;@JsonKey(name: 'Result') String? get result;
/// Create a copy of DcsApprovedDemandRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsApprovedDemandRowCopyWith<DcsApprovedDemandRow> get copyWith => _$DcsApprovedDemandRowCopyWithImpl<DcsApprovedDemandRow>(this as DcsApprovedDemandRow, _$identity);

  /// Serializes this DcsApprovedDemandRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsApprovedDemandRow&&const DeepCollectionEquality().equals(other.pkId, pkId)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDescription, itemDescription) || other.itemDescription == itemDescription)&&const DeepCollectionEquality().equals(other.qty, qty)&&const DeepCollectionEquality().equals(other.approveQty, approveQty)&&(identical(other.uom, uom) || other.uom == uom)&&const DeepCollectionEquality().equals(other.rate, rate)&&const DeepCollectionEquality().equals(other.amount, amount)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(pkId),docDate,itemCode,itemDescription,const DeepCollectionEquality().hash(qty),const DeepCollectionEquality().hash(approveQty),uom,const DeepCollectionEquality().hash(rate),const DeepCollectionEquality().hash(amount),result);

@override
String toString() {
  return 'DcsApprovedDemandRow(pkId: $pkId, docDate: $docDate, itemCode: $itemCode, itemDescription: $itemDescription, qty: $qty, approveQty: $approveQty, uom: $uom, rate: $rate, amount: $amount, result: $result)';
}


}

/// @nodoc
abstract mixin class $DcsApprovedDemandRowCopyWith<$Res>  {
  factory $DcsApprovedDemandRowCopyWith(DcsApprovedDemandRow value, $Res Function(DcsApprovedDemandRow) _then) = _$DcsApprovedDemandRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'PK_Id') dynamic pkId,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'Item_Description') String? itemDescription,@JsonKey(name: 'Qty') dynamic qty,@JsonKey(name: 'Approve_Qty') dynamic approveQty,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'Rate') dynamic rate,@JsonKey(name: 'Amount') dynamic amount,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$DcsApprovedDemandRowCopyWithImpl<$Res>
    implements $DcsApprovedDemandRowCopyWith<$Res> {
  _$DcsApprovedDemandRowCopyWithImpl(this._self, this._then);

  final DcsApprovedDemandRow _self;
  final $Res Function(DcsApprovedDemandRow) _then;

/// Create a copy of DcsApprovedDemandRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pkId = freezed,Object? docDate = freezed,Object? itemCode = freezed,Object? itemDescription = freezed,Object? qty = freezed,Object? approveQty = freezed,Object? uom = freezed,Object? rate = freezed,Object? amount = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as dynamic,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDescription: freezed == itemDescription ? _self.itemDescription : itemDescription // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as dynamic,approveQty: freezed == approveQty ? _self.approveQty : approveQty // ignore: cast_nullable_to_non_nullable
as dynamic,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as dynamic,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as dynamic,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsApprovedDemandRow].
extension DcsApprovedDemandRowPatterns on DcsApprovedDemandRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsApprovedDemandRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsApprovedDemandRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsApprovedDemandRow value)  $default,){
final _that = this;
switch (_that) {
case _DcsApprovedDemandRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsApprovedDemandRow value)?  $default,){
final _that = this;
switch (_that) {
case _DcsApprovedDemandRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_Id')  dynamic pkId, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Description')  String? itemDescription, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'Approve_Qty')  dynamic approveQty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'Amount')  dynamic amount, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsApprovedDemandRow() when $default != null:
return $default(_that.pkId,_that.docDate,_that.itemCode,_that.itemDescription,_that.qty,_that.approveQty,_that.uom,_that.rate,_that.amount,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_Id')  dynamic pkId, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Description')  String? itemDescription, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'Approve_Qty')  dynamic approveQty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'Amount')  dynamic amount, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _DcsApprovedDemandRow():
return $default(_that.pkId,_that.docDate,_that.itemCode,_that.itemDescription,_that.qty,_that.approveQty,_that.uom,_that.rate,_that.amount,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'PK_Id')  dynamic pkId, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'Item_Code')  String? itemCode, @JsonKey(name: 'Item_Description')  String? itemDescription, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'Approve_Qty')  dynamic approveQty, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'Amount')  dynamic amount, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _DcsApprovedDemandRow() when $default != null:
return $default(_that.pkId,_that.docDate,_that.itemCode,_that.itemDescription,_that.qty,_that.approveQty,_that.uom,_that.rate,_that.amount,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsApprovedDemandRow implements DcsApprovedDemandRow {
  const _DcsApprovedDemandRow({@JsonKey(name: 'PK_Id') this.pkId, @JsonKey(name: 'Doc_Date') this.docDate, @JsonKey(name: 'Item_Code') this.itemCode, @JsonKey(name: 'Item_Description') this.itemDescription, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'Approve_Qty') this.approveQty, @JsonKey(name: 'UOM') this.uom, @JsonKey(name: 'Rate') this.rate, @JsonKey(name: 'Amount') this.amount, @JsonKey(name: 'Result') this.result});
  factory _DcsApprovedDemandRow.fromJson(Map<String, dynamic> json) => _$DcsApprovedDemandRowFromJson(json);

@override@JsonKey(name: 'PK_Id') final  dynamic pkId;
@override@JsonKey(name: 'Doc_Date') final  String? docDate;
@override@JsonKey(name: 'Item_Code') final  String? itemCode;
@override@JsonKey(name: 'Item_Description') final  String? itemDescription;
@override@JsonKey(name: 'Qty') final  dynamic qty;
@override@JsonKey(name: 'Approve_Qty') final  dynamic approveQty;
@override@JsonKey(name: 'UOM') final  String? uom;
@override@JsonKey(name: 'Rate') final  dynamic rate;
@override@JsonKey(name: 'Amount') final  dynamic amount;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of DcsApprovedDemandRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsApprovedDemandRowCopyWith<_DcsApprovedDemandRow> get copyWith => __$DcsApprovedDemandRowCopyWithImpl<_DcsApprovedDemandRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsApprovedDemandRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsApprovedDemandRow&&const DeepCollectionEquality().equals(other.pkId, pkId)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDescription, itemDescription) || other.itemDescription == itemDescription)&&const DeepCollectionEquality().equals(other.qty, qty)&&const DeepCollectionEquality().equals(other.approveQty, approveQty)&&(identical(other.uom, uom) || other.uom == uom)&&const DeepCollectionEquality().equals(other.rate, rate)&&const DeepCollectionEquality().equals(other.amount, amount)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(pkId),docDate,itemCode,itemDescription,const DeepCollectionEquality().hash(qty),const DeepCollectionEquality().hash(approveQty),uom,const DeepCollectionEquality().hash(rate),const DeepCollectionEquality().hash(amount),result);

@override
String toString() {
  return 'DcsApprovedDemandRow(pkId: $pkId, docDate: $docDate, itemCode: $itemCode, itemDescription: $itemDescription, qty: $qty, approveQty: $approveQty, uom: $uom, rate: $rate, amount: $amount, result: $result)';
}


}

/// @nodoc
abstract mixin class _$DcsApprovedDemandRowCopyWith<$Res> implements $DcsApprovedDemandRowCopyWith<$Res> {
  factory _$DcsApprovedDemandRowCopyWith(_DcsApprovedDemandRow value, $Res Function(_DcsApprovedDemandRow) _then) = __$DcsApprovedDemandRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'PK_Id') dynamic pkId,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'Item_Code') String? itemCode,@JsonKey(name: 'Item_Description') String? itemDescription,@JsonKey(name: 'Qty') dynamic qty,@JsonKey(name: 'Approve_Qty') dynamic approveQty,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'Rate') dynamic rate,@JsonKey(name: 'Amount') dynamic amount,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$DcsApprovedDemandRowCopyWithImpl<$Res>
    implements _$DcsApprovedDemandRowCopyWith<$Res> {
  __$DcsApprovedDemandRowCopyWithImpl(this._self, this._then);

  final _DcsApprovedDemandRow _self;
  final $Res Function(_DcsApprovedDemandRow) _then;

/// Create a copy of DcsApprovedDemandRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pkId = freezed,Object? docDate = freezed,Object? itemCode = freezed,Object? itemDescription = freezed,Object? qty = freezed,Object? approveQty = freezed,Object? uom = freezed,Object? rate = freezed,Object? amount = freezed,Object? result = freezed,}) {
  return _then(_DcsApprovedDemandRow(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as dynamic,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDescription: freezed == itemDescription ? _self.itemDescription : itemDescription // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as dynamic,approveQty: freezed == approveQty ? _self.approveQty : approveQty // ignore: cast_nullable_to_non_nullable
as dynamic,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as dynamic,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as dynamic,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$GetDcsAddDemandDataResponse {

@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'GetDCSAddDemandData') List<DcsAddDemandDataItem>? get demandDataList;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of GetDcsAddDemandDataResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetDcsAddDemandDataResponseCopyWith<GetDcsAddDemandDataResponse> get copyWith => _$GetDcsAddDemandDataResponseCopyWithImpl<GetDcsAddDemandDataResponse>(this as GetDcsAddDemandDataResponse, _$identity);

  /// Serializes this GetDcsAddDemandDataResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetDcsAddDemandDataResponse&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other.demandDataList, demandDataList)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(demandDataList),errorMsg);

@override
String toString() {
  return 'GetDcsAddDemandDataResponse(result: $result, demandDataList: $demandDataList, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $GetDcsAddDemandDataResponseCopyWith<$Res>  {
  factory $GetDcsAddDemandDataResponseCopyWith(GetDcsAddDemandDataResponse value, $Res Function(GetDcsAddDemandDataResponse) _then) = _$GetDcsAddDemandDataResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Result') String? result,@JsonKey(name: 'GetDCSAddDemandData') List<DcsAddDemandDataItem>? demandDataList,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$GetDcsAddDemandDataResponseCopyWithImpl<$Res>
    implements $GetDcsAddDemandDataResponseCopyWith<$Res> {
  _$GetDcsAddDemandDataResponseCopyWithImpl(this._self, this._then);

  final GetDcsAddDemandDataResponse _self;
  final $Res Function(GetDcsAddDemandDataResponse) _then;

/// Create a copy of GetDcsAddDemandDataResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? demandDataList = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,demandDataList: freezed == demandDataList ? _self.demandDataList : demandDataList // ignore: cast_nullable_to_non_nullable
as List<DcsAddDemandDataItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GetDcsAddDemandDataResponse].
extension GetDcsAddDemandDataResponsePatterns on GetDcsAddDemandDataResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetDcsAddDemandDataResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetDcsAddDemandDataResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetDcsAddDemandDataResponse value)  $default,){
final _that = this;
switch (_that) {
case _GetDcsAddDemandDataResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetDcsAddDemandDataResponse value)?  $default,){
final _that = this;
switch (_that) {
case _GetDcsAddDemandDataResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'GetDCSAddDemandData')  List<DcsAddDemandDataItem>? demandDataList, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetDcsAddDemandDataResponse() when $default != null:
return $default(_that.result,_that.demandDataList,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'GetDCSAddDemandData')  List<DcsAddDemandDataItem>? demandDataList, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _GetDcsAddDemandDataResponse():
return $default(_that.result,_that.demandDataList,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'GetDCSAddDemandData')  List<DcsAddDemandDataItem>? demandDataList, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _GetDcsAddDemandDataResponse() when $default != null:
return $default(_that.result,_that.demandDataList,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _GetDcsAddDemandDataResponse implements GetDcsAddDemandDataResponse {
  const _GetDcsAddDemandDataResponse({@JsonKey(name: 'Result') this.result, @JsonKey(name: 'GetDCSAddDemandData') final  List<DcsAddDemandDataItem>? demandDataList, @JsonKey(name: 'Error_Msg') this.errorMsg}): _demandDataList = demandDataList;
  factory _GetDcsAddDemandDataResponse.fromJson(Map<String, dynamic> json) => _$GetDcsAddDemandDataResponseFromJson(json);

@override@JsonKey(name: 'Result') final  String? result;
 final  List<DcsAddDemandDataItem>? _demandDataList;
@override@JsonKey(name: 'GetDCSAddDemandData') List<DcsAddDemandDataItem>? get demandDataList {
  final value = _demandDataList;
  if (value == null) return null;
  if (_demandDataList is EqualUnmodifiableListView) return _demandDataList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of GetDcsAddDemandDataResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetDcsAddDemandDataResponseCopyWith<_GetDcsAddDemandDataResponse> get copyWith => __$GetDcsAddDemandDataResponseCopyWithImpl<_GetDcsAddDemandDataResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetDcsAddDemandDataResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetDcsAddDemandDataResponse&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other._demandDataList, _demandDataList)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(_demandDataList),errorMsg);

@override
String toString() {
  return 'GetDcsAddDemandDataResponse(result: $result, demandDataList: $demandDataList, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$GetDcsAddDemandDataResponseCopyWith<$Res> implements $GetDcsAddDemandDataResponseCopyWith<$Res> {
  factory _$GetDcsAddDemandDataResponseCopyWith(_GetDcsAddDemandDataResponse value, $Res Function(_GetDcsAddDemandDataResponse) _then) = __$GetDcsAddDemandDataResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Result') String? result,@JsonKey(name: 'GetDCSAddDemandData') List<DcsAddDemandDataItem>? demandDataList,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$GetDcsAddDemandDataResponseCopyWithImpl<$Res>
    implements _$GetDcsAddDemandDataResponseCopyWith<$Res> {
  __$GetDcsAddDemandDataResponseCopyWithImpl(this._self, this._then);

  final _GetDcsAddDemandDataResponse _self;
  final $Res Function(_GetDcsAddDemandDataResponse) _then;

/// Create a copy of GetDcsAddDemandDataResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? demandDataList = freezed,Object? errorMsg = freezed,}) {
  return _then(_GetDcsAddDemandDataResponse(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,demandDataList: freezed == demandDataList ? _self._demandDataList : demandDataList // ignore: cast_nullable_to_non_nullable
as List<DcsAddDemandDataItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsAddDemandDataItem {

@JsonKey(name: 'ItemCode') String? get itemCode;@JsonKey(name: 'ItemDesc') String? get itemDesc;@JsonKey(name: 'Short_Description') String? get shortDescription;@JsonKey(name: 'UOM') String? get uom;@JsonKey(name: 'Rate') dynamic get rate;@JsonKey(name: 'PriceCode') dynamic get priceCode;@JsonKey(name: 'Qty') dynamic get qty;@JsonKey(name: 'Amount') dynamic get amount;@JsonKey(name: 'DemandPK_Id') dynamic get demandPKId;@JsonKey(name: 'Status') dynamic get status;@JsonKey(name: 'Approve_Qty') dynamic get approveQty;@JsonKey(name: 'ImageUrl') String? get imageUrl;@JsonKey(name: 'Result') String? get result;
/// Create a copy of DcsAddDemandDataItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsAddDemandDataItemCopyWith<DcsAddDemandDataItem> get copyWith => _$DcsAddDemandDataItemCopyWithImpl<DcsAddDemandDataItem>(this as DcsAddDemandDataItem, _$identity);

  /// Serializes this DcsAddDemandDataItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsAddDemandDataItem&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.uom, uom) || other.uom == uom)&&const DeepCollectionEquality().equals(other.rate, rate)&&const DeepCollectionEquality().equals(other.priceCode, priceCode)&&const DeepCollectionEquality().equals(other.qty, qty)&&const DeepCollectionEquality().equals(other.amount, amount)&&const DeepCollectionEquality().equals(other.demandPKId, demandPKId)&&const DeepCollectionEquality().equals(other.status, status)&&const DeepCollectionEquality().equals(other.approveQty, approveQty)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemCode,itemDesc,shortDescription,uom,const DeepCollectionEquality().hash(rate),const DeepCollectionEquality().hash(priceCode),const DeepCollectionEquality().hash(qty),const DeepCollectionEquality().hash(amount),const DeepCollectionEquality().hash(demandPKId),const DeepCollectionEquality().hash(status),const DeepCollectionEquality().hash(approveQty),imageUrl,result);

@override
String toString() {
  return 'DcsAddDemandDataItem(itemCode: $itemCode, itemDesc: $itemDesc, shortDescription: $shortDescription, uom: $uom, rate: $rate, priceCode: $priceCode, qty: $qty, amount: $amount, demandPKId: $demandPKId, status: $status, approveQty: $approveQty, imageUrl: $imageUrl, result: $result)';
}


}

/// @nodoc
abstract mixin class $DcsAddDemandDataItemCopyWith<$Res>  {
  factory $DcsAddDemandDataItemCopyWith(DcsAddDemandDataItem value, $Res Function(DcsAddDemandDataItem) _then) = _$DcsAddDemandDataItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'ItemCode') String? itemCode,@JsonKey(name: 'ItemDesc') String? itemDesc,@JsonKey(name: 'Short_Description') String? shortDescription,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'Rate') dynamic rate,@JsonKey(name: 'PriceCode') dynamic priceCode,@JsonKey(name: 'Qty') dynamic qty,@JsonKey(name: 'Amount') dynamic amount,@JsonKey(name: 'DemandPK_Id') dynamic demandPKId,@JsonKey(name: 'Status') dynamic status,@JsonKey(name: 'Approve_Qty') dynamic approveQty,@JsonKey(name: 'ImageUrl') String? imageUrl,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$DcsAddDemandDataItemCopyWithImpl<$Res>
    implements $DcsAddDemandDataItemCopyWith<$Res> {
  _$DcsAddDemandDataItemCopyWithImpl(this._self, this._then);

  final DcsAddDemandDataItem _self;
  final $Res Function(DcsAddDemandDataItem) _then;

/// Create a copy of DcsAddDemandDataItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemCode = freezed,Object? itemDesc = freezed,Object? shortDescription = freezed,Object? uom = freezed,Object? rate = freezed,Object? priceCode = freezed,Object? qty = freezed,Object? amount = freezed,Object? demandPKId = freezed,Object? status = freezed,Object? approveQty = freezed,Object? imageUrl = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as dynamic,priceCode: freezed == priceCode ? _self.priceCode : priceCode // ignore: cast_nullable_to_non_nullable
as dynamic,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as dynamic,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as dynamic,demandPKId: freezed == demandPKId ? _self.demandPKId : demandPKId // ignore: cast_nullable_to_non_nullable
as dynamic,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as dynamic,approveQty: freezed == approveQty ? _self.approveQty : approveQty // ignore: cast_nullable_to_non_nullable
as dynamic,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsAddDemandDataItem].
extension DcsAddDemandDataItemPatterns on DcsAddDemandDataItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsAddDemandDataItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsAddDemandDataItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsAddDemandDataItem value)  $default,){
final _that = this;
switch (_that) {
case _DcsAddDemandDataItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsAddDemandDataItem value)?  $default,){
final _that = this;
switch (_that) {
case _DcsAddDemandDataItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'ItemCode')  String? itemCode, @JsonKey(name: 'ItemDesc')  String? itemDesc, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'PriceCode')  dynamic priceCode, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'Amount')  dynamic amount, @JsonKey(name: 'DemandPK_Id')  dynamic demandPKId, @JsonKey(name: 'Status')  dynamic status, @JsonKey(name: 'Approve_Qty')  dynamic approveQty, @JsonKey(name: 'ImageUrl')  String? imageUrl, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsAddDemandDataItem() when $default != null:
return $default(_that.itemCode,_that.itemDesc,_that.shortDescription,_that.uom,_that.rate,_that.priceCode,_that.qty,_that.amount,_that.demandPKId,_that.status,_that.approveQty,_that.imageUrl,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'ItemCode')  String? itemCode, @JsonKey(name: 'ItemDesc')  String? itemDesc, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'PriceCode')  dynamic priceCode, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'Amount')  dynamic amount, @JsonKey(name: 'DemandPK_Id')  dynamic demandPKId, @JsonKey(name: 'Status')  dynamic status, @JsonKey(name: 'Approve_Qty')  dynamic approveQty, @JsonKey(name: 'ImageUrl')  String? imageUrl, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _DcsAddDemandDataItem():
return $default(_that.itemCode,_that.itemDesc,_that.shortDescription,_that.uom,_that.rate,_that.priceCode,_that.qty,_that.amount,_that.demandPKId,_that.status,_that.approveQty,_that.imageUrl,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'ItemCode')  String? itemCode, @JsonKey(name: 'ItemDesc')  String? itemDesc, @JsonKey(name: 'Short_Description')  String? shortDescription, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Rate')  dynamic rate, @JsonKey(name: 'PriceCode')  dynamic priceCode, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'Amount')  dynamic amount, @JsonKey(name: 'DemandPK_Id')  dynamic demandPKId, @JsonKey(name: 'Status')  dynamic status, @JsonKey(name: 'Approve_Qty')  dynamic approveQty, @JsonKey(name: 'ImageUrl')  String? imageUrl, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _DcsAddDemandDataItem() when $default != null:
return $default(_that.itemCode,_that.itemDesc,_that.shortDescription,_that.uom,_that.rate,_that.priceCode,_that.qty,_that.amount,_that.demandPKId,_that.status,_that.approveQty,_that.imageUrl,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsAddDemandDataItem implements DcsAddDemandDataItem {
  const _DcsAddDemandDataItem({@JsonKey(name: 'ItemCode') this.itemCode, @JsonKey(name: 'ItemDesc') this.itemDesc, @JsonKey(name: 'Short_Description') this.shortDescription, @JsonKey(name: 'UOM') this.uom, @JsonKey(name: 'Rate') this.rate, @JsonKey(name: 'PriceCode') this.priceCode, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'Amount') this.amount, @JsonKey(name: 'DemandPK_Id') this.demandPKId, @JsonKey(name: 'Status') this.status, @JsonKey(name: 'Approve_Qty') this.approveQty, @JsonKey(name: 'ImageUrl') this.imageUrl, @JsonKey(name: 'Result') this.result});
  factory _DcsAddDemandDataItem.fromJson(Map<String, dynamic> json) => _$DcsAddDemandDataItemFromJson(json);

@override@JsonKey(name: 'ItemCode') final  String? itemCode;
@override@JsonKey(name: 'ItemDesc') final  String? itemDesc;
@override@JsonKey(name: 'Short_Description') final  String? shortDescription;
@override@JsonKey(name: 'UOM') final  String? uom;
@override@JsonKey(name: 'Rate') final  dynamic rate;
@override@JsonKey(name: 'PriceCode') final  dynamic priceCode;
@override@JsonKey(name: 'Qty') final  dynamic qty;
@override@JsonKey(name: 'Amount') final  dynamic amount;
@override@JsonKey(name: 'DemandPK_Id') final  dynamic demandPKId;
@override@JsonKey(name: 'Status') final  dynamic status;
@override@JsonKey(name: 'Approve_Qty') final  dynamic approveQty;
@override@JsonKey(name: 'ImageUrl') final  String? imageUrl;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of DcsAddDemandDataItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsAddDemandDataItemCopyWith<_DcsAddDemandDataItem> get copyWith => __$DcsAddDemandDataItemCopyWithImpl<_DcsAddDemandDataItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsAddDemandDataItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsAddDemandDataItem&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.itemDesc, itemDesc) || other.itemDesc == itemDesc)&&(identical(other.shortDescription, shortDescription) || other.shortDescription == shortDescription)&&(identical(other.uom, uom) || other.uom == uom)&&const DeepCollectionEquality().equals(other.rate, rate)&&const DeepCollectionEquality().equals(other.priceCode, priceCode)&&const DeepCollectionEquality().equals(other.qty, qty)&&const DeepCollectionEquality().equals(other.amount, amount)&&const DeepCollectionEquality().equals(other.demandPKId, demandPKId)&&const DeepCollectionEquality().equals(other.status, status)&&const DeepCollectionEquality().equals(other.approveQty, approveQty)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,itemCode,itemDesc,shortDescription,uom,const DeepCollectionEquality().hash(rate),const DeepCollectionEquality().hash(priceCode),const DeepCollectionEquality().hash(qty),const DeepCollectionEquality().hash(amount),const DeepCollectionEquality().hash(demandPKId),const DeepCollectionEquality().hash(status),const DeepCollectionEquality().hash(approveQty),imageUrl,result);

@override
String toString() {
  return 'DcsAddDemandDataItem(itemCode: $itemCode, itemDesc: $itemDesc, shortDescription: $shortDescription, uom: $uom, rate: $rate, priceCode: $priceCode, qty: $qty, amount: $amount, demandPKId: $demandPKId, status: $status, approveQty: $approveQty, imageUrl: $imageUrl, result: $result)';
}


}

/// @nodoc
abstract mixin class _$DcsAddDemandDataItemCopyWith<$Res> implements $DcsAddDemandDataItemCopyWith<$Res> {
  factory _$DcsAddDemandDataItemCopyWith(_DcsAddDemandDataItem value, $Res Function(_DcsAddDemandDataItem) _then) = __$DcsAddDemandDataItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'ItemCode') String? itemCode,@JsonKey(name: 'ItemDesc') String? itemDesc,@JsonKey(name: 'Short_Description') String? shortDescription,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'Rate') dynamic rate,@JsonKey(name: 'PriceCode') dynamic priceCode,@JsonKey(name: 'Qty') dynamic qty,@JsonKey(name: 'Amount') dynamic amount,@JsonKey(name: 'DemandPK_Id') dynamic demandPKId,@JsonKey(name: 'Status') dynamic status,@JsonKey(name: 'Approve_Qty') dynamic approveQty,@JsonKey(name: 'ImageUrl') String? imageUrl,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$DcsAddDemandDataItemCopyWithImpl<$Res>
    implements _$DcsAddDemandDataItemCopyWith<$Res> {
  __$DcsAddDemandDataItemCopyWithImpl(this._self, this._then);

  final _DcsAddDemandDataItem _self;
  final $Res Function(_DcsAddDemandDataItem) _then;

/// Create a copy of DcsAddDemandDataItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemCode = freezed,Object? itemDesc = freezed,Object? shortDescription = freezed,Object? uom = freezed,Object? rate = freezed,Object? priceCode = freezed,Object? qty = freezed,Object? amount = freezed,Object? demandPKId = freezed,Object? status = freezed,Object? approveQty = freezed,Object? imageUrl = freezed,Object? result = freezed,}) {
  return _then(_DcsAddDemandDataItem(
itemCode: freezed == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String?,itemDesc: freezed == itemDesc ? _self.itemDesc : itemDesc // ignore: cast_nullable_to_non_nullable
as String?,shortDescription: freezed == shortDescription ? _self.shortDescription : shortDescription // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as dynamic,priceCode: freezed == priceCode ? _self.priceCode : priceCode // ignore: cast_nullable_to_non_nullable
as dynamic,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as dynamic,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as dynamic,demandPKId: freezed == demandPKId ? _self.demandPKId : demandPKId // ignore: cast_nullable_to_non_nullable
as dynamic,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as dynamic,approveQty: freezed == approveQty ? _self.approveQty : approveQty // ignore: cast_nullable_to_non_nullable
as dynamic,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SaveDcsAddDemandResponse {

@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'Response') String? get response;@JsonKey(name: 'Error') String? get error;
/// Create a copy of SaveDcsAddDemandResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveDcsAddDemandResponseCopyWith<SaveDcsAddDemandResponse> get copyWith => _$SaveDcsAddDemandResponseCopyWithImpl<SaveDcsAddDemandResponse>(this as SaveDcsAddDemandResponse, _$identity);

  /// Serializes this SaveDcsAddDemandResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveDcsAddDemandResponse&&(identical(other.result, result) || other.result == result)&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,response,error);

@override
String toString() {
  return 'SaveDcsAddDemandResponse(result: $result, response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $SaveDcsAddDemandResponseCopyWith<$Res>  {
  factory $SaveDcsAddDemandResponseCopyWith(SaveDcsAddDemandResponse value, $Res Function(SaveDcsAddDemandResponse) _then) = _$SaveDcsAddDemandResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$SaveDcsAddDemandResponseCopyWithImpl<$Res>
    implements $SaveDcsAddDemandResponseCopyWith<$Res> {
  _$SaveDcsAddDemandResponseCopyWithImpl(this._self, this._then);

  final SaveDcsAddDemandResponse _self;
  final $Res Function(SaveDcsAddDemandResponse) _then;

/// Create a copy of SaveDcsAddDemandResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SaveDcsAddDemandResponse].
extension SaveDcsAddDemandResponsePatterns on SaveDcsAddDemandResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveDcsAddDemandResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveDcsAddDemandResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveDcsAddDemandResponse value)  $default,){
final _that = this;
switch (_that) {
case _SaveDcsAddDemandResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveDcsAddDemandResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SaveDcsAddDemandResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveDcsAddDemandResponse() when $default != null:
return $default(_that.result,_that.response,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _SaveDcsAddDemandResponse():
return $default(_that.result,_that.response,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _SaveDcsAddDemandResponse() when $default != null:
return $default(_that.result,_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _SaveDcsAddDemandResponse implements SaveDcsAddDemandResponse {
  const _SaveDcsAddDemandResponse({@JsonKey(name: 'Result') this.result, @JsonKey(name: 'Response') this.response, @JsonKey(name: 'Error') this.error});
  factory _SaveDcsAddDemandResponse.fromJson(Map<String, dynamic> json) => _$SaveDcsAddDemandResponseFromJson(json);

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'Response') final  String? response;
@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of SaveDcsAddDemandResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveDcsAddDemandResponseCopyWith<_SaveDcsAddDemandResponse> get copyWith => __$SaveDcsAddDemandResponseCopyWithImpl<_SaveDcsAddDemandResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaveDcsAddDemandResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveDcsAddDemandResponse&&(identical(other.result, result) || other.result == result)&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,response,error);

@override
String toString() {
  return 'SaveDcsAddDemandResponse(result: $result, response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$SaveDcsAddDemandResponseCopyWith<$Res> implements $SaveDcsAddDemandResponseCopyWith<$Res> {
  factory _$SaveDcsAddDemandResponseCopyWith(_SaveDcsAddDemandResponse value, $Res Function(_SaveDcsAddDemandResponse) _then) = __$SaveDcsAddDemandResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$SaveDcsAddDemandResponseCopyWithImpl<$Res>
    implements _$SaveDcsAddDemandResponseCopyWith<$Res> {
  __$SaveDcsAddDemandResponseCopyWithImpl(this._self, this._then);

  final _SaveDcsAddDemandResponse _self;
  final $Res Function(_SaveDcsAddDemandResponse) _then;

/// Create a copy of SaveDcsAddDemandResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? response = freezed,Object? error = freezed,}) {
  return _then(_SaveDcsAddDemandResponse(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
