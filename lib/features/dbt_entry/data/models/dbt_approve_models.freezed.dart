// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dbt_approve_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DbtDcsRecoStatusResponse {

@JsonKey(name: 'Loving') List<DbtRecoLovingItem>? get loving;
/// Create a copy of DbtDcsRecoStatusResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DbtDcsRecoStatusResponseCopyWith<DbtDcsRecoStatusResponse> get copyWith => _$DbtDcsRecoStatusResponseCopyWithImpl<DbtDcsRecoStatusResponse>(this as DbtDcsRecoStatusResponse, _$identity);

  /// Serializes this DbtDcsRecoStatusResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DbtDcsRecoStatusResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'DbtDcsRecoStatusResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $DbtDcsRecoStatusResponseCopyWith<$Res>  {
  factory $DbtDcsRecoStatusResponseCopyWith(DbtDcsRecoStatusResponse value, $Res Function(DbtDcsRecoStatusResponse) _then) = _$DbtDcsRecoStatusResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<DbtRecoLovingItem>? loving
});




}
/// @nodoc
class _$DbtDcsRecoStatusResponseCopyWithImpl<$Res>
    implements $DbtDcsRecoStatusResponseCopyWith<$Res> {
  _$DbtDcsRecoStatusResponseCopyWithImpl(this._self, this._then);

  final DbtDcsRecoStatusResponse _self;
  final $Res Function(DbtDcsRecoStatusResponse) _then;

/// Create a copy of DbtDcsRecoStatusResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<DbtRecoLovingItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [DbtDcsRecoStatusResponse].
extension DbtDcsRecoStatusResponsePatterns on DbtDcsRecoStatusResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DbtDcsRecoStatusResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DbtDcsRecoStatusResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DbtDcsRecoStatusResponse value)  $default,){
final _that = this;
switch (_that) {
case _DbtDcsRecoStatusResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DbtDcsRecoStatusResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DbtDcsRecoStatusResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DbtRecoLovingItem>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DbtDcsRecoStatusResponse() when $default != null:
return $default(_that.loving);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DbtRecoLovingItem>? loving)  $default,) {final _that = this;
switch (_that) {
case _DbtDcsRecoStatusResponse():
return $default(_that.loving);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<DbtRecoLovingItem>? loving)?  $default,) {final _that = this;
switch (_that) {
case _DbtDcsRecoStatusResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DbtDcsRecoStatusResponse implements DbtDcsRecoStatusResponse {
  const _DbtDcsRecoStatusResponse({@JsonKey(name: 'Loving') final  List<DbtRecoLovingItem>? loving}): _loving = loving;
  factory _DbtDcsRecoStatusResponse.fromJson(Map<String, dynamic> json) => _$DbtDcsRecoStatusResponseFromJson(json);

 final  List<DbtRecoLovingItem>? _loving;
@override@JsonKey(name: 'Loving') List<DbtRecoLovingItem>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of DbtDcsRecoStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DbtDcsRecoStatusResponseCopyWith<_DbtDcsRecoStatusResponse> get copyWith => __$DbtDcsRecoStatusResponseCopyWithImpl<_DbtDcsRecoStatusResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DbtDcsRecoStatusResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DbtDcsRecoStatusResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'DbtDcsRecoStatusResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$DbtDcsRecoStatusResponseCopyWith<$Res> implements $DbtDcsRecoStatusResponseCopyWith<$Res> {
  factory _$DbtDcsRecoStatusResponseCopyWith(_DbtDcsRecoStatusResponse value, $Res Function(_DbtDcsRecoStatusResponse) _then) = __$DbtDcsRecoStatusResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<DbtRecoLovingItem>? loving
});




}
/// @nodoc
class __$DbtDcsRecoStatusResponseCopyWithImpl<$Res>
    implements _$DbtDcsRecoStatusResponseCopyWith<$Res> {
  __$DbtDcsRecoStatusResponseCopyWithImpl(this._self, this._then);

  final _DbtDcsRecoStatusResponse _self;
  final $Res Function(_DbtDcsRecoStatusResponse) _then;

/// Create a copy of DbtDcsRecoStatusResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_DbtDcsRecoStatusResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<DbtRecoLovingItem>?,
  ));
}


}


/// @nodoc
mixin _$DbtRecoLovingItem {

@JsonKey(name: 'Result') bool? get result;@JsonKey(name: 'Response_Code') List<DbtRecoQtyItem>? get responseCode;@JsonKey(name: 'ERROR_Code') String? get errorMsg;
/// Create a copy of DbtRecoLovingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DbtRecoLovingItemCopyWith<DbtRecoLovingItem> get copyWith => _$DbtRecoLovingItemCopyWithImpl<DbtRecoLovingItem>(this as DbtRecoLovingItem, _$identity);

  /// Serializes this DbtRecoLovingItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DbtRecoLovingItem&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other.responseCode, responseCode)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(responseCode),errorMsg);

@override
String toString() {
  return 'DbtRecoLovingItem(result: $result, responseCode: $responseCode, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $DbtRecoLovingItemCopyWith<$Res>  {
  factory $DbtRecoLovingItemCopyWith(DbtRecoLovingItem value, $Res Function(DbtRecoLovingItem) _then) = _$DbtRecoLovingItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'Response_Code') List<DbtRecoQtyItem>? responseCode,@JsonKey(name: 'ERROR_Code') String? errorMsg
});




}
/// @nodoc
class _$DbtRecoLovingItemCopyWithImpl<$Res>
    implements $DbtRecoLovingItemCopyWith<$Res> {
  _$DbtRecoLovingItemCopyWithImpl(this._self, this._then);

  final DbtRecoLovingItem _self;
  final $Res Function(DbtRecoLovingItem) _then;

/// Create a copy of DbtRecoLovingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? responseCode = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<DbtRecoQtyItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DbtRecoLovingItem].
extension DbtRecoLovingItemPatterns on DbtRecoLovingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DbtRecoLovingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DbtRecoLovingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DbtRecoLovingItem value)  $default,){
final _that = this;
switch (_that) {
case _DbtRecoLovingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DbtRecoLovingItem value)?  $default,){
final _that = this;
switch (_that) {
case _DbtRecoLovingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  List<DbtRecoQtyItem>? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DbtRecoLovingItem() when $default != null:
return $default(_that.result,_that.responseCode,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  List<DbtRecoQtyItem>? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _DbtRecoLovingItem():
return $default(_that.result,_that.responseCode,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  List<DbtRecoQtyItem>? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _DbtRecoLovingItem() when $default != null:
return $default(_that.result,_that.responseCode,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DbtRecoLovingItem implements DbtRecoLovingItem {
  const _DbtRecoLovingItem({@JsonKey(name: 'Result') this.result, @JsonKey(name: 'Response_Code') final  List<DbtRecoQtyItem>? responseCode, @JsonKey(name: 'ERROR_Code') this.errorMsg}): _responseCode = responseCode;
  factory _DbtRecoLovingItem.fromJson(Map<String, dynamic> json) => _$DbtRecoLovingItemFromJson(json);

@override@JsonKey(name: 'Result') final  bool? result;
 final  List<DbtRecoQtyItem>? _responseCode;
@override@JsonKey(name: 'Response_Code') List<DbtRecoQtyItem>? get responseCode {
  final value = _responseCode;
  if (value == null) return null;
  if (_responseCode is EqualUnmodifiableListView) return _responseCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'ERROR_Code') final  String? errorMsg;

/// Create a copy of DbtRecoLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DbtRecoLovingItemCopyWith<_DbtRecoLovingItem> get copyWith => __$DbtRecoLovingItemCopyWithImpl<_DbtRecoLovingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DbtRecoLovingItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DbtRecoLovingItem&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other._responseCode, _responseCode)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(_responseCode),errorMsg);

@override
String toString() {
  return 'DbtRecoLovingItem(result: $result, responseCode: $responseCode, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$DbtRecoLovingItemCopyWith<$Res> implements $DbtRecoLovingItemCopyWith<$Res> {
  factory _$DbtRecoLovingItemCopyWith(_DbtRecoLovingItem value, $Res Function(_DbtRecoLovingItem) _then) = __$DbtRecoLovingItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'Response_Code') List<DbtRecoQtyItem>? responseCode,@JsonKey(name: 'ERROR_Code') String? errorMsg
});




}
/// @nodoc
class __$DbtRecoLovingItemCopyWithImpl<$Res>
    implements _$DbtRecoLovingItemCopyWith<$Res> {
  __$DbtRecoLovingItemCopyWithImpl(this._self, this._then);

  final _DbtRecoLovingItem _self;
  final $Res Function(_DbtRecoLovingItem) _then;

/// Create a copy of DbtRecoLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? responseCode = freezed,Object? errorMsg = freezed,}) {
  return _then(_DbtRecoLovingItem(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,responseCode: freezed == responseCode ? _self._responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<DbtRecoQtyItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DbtRecoQtyItem {

@JsonKey(name: 'PK_Id') int? get pkId;@JsonKey(name: 'Qty') double? get qty;@JsonKey(name: 'MPQty') double? get mpQty;@JsonKey(name: 'DiffQty') double? get diffQty;@JsonKey(name: 'Status') int? get status;@JsonKey(name: 'Result') String? get result;
/// Create a copy of DbtRecoQtyItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DbtRecoQtyItemCopyWith<DbtRecoQtyItem> get copyWith => _$DbtRecoQtyItemCopyWithImpl<DbtRecoQtyItem>(this as DbtRecoQtyItem, _$identity);

  /// Serializes this DbtRecoQtyItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DbtRecoQtyItem&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.mpQty, mpQty) || other.mpQty == mpQty)&&(identical(other.diffQty, diffQty) || other.diffQty == diffQty)&&(identical(other.status, status) || other.status == status)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pkId,qty,mpQty,diffQty,status,result);

@override
String toString() {
  return 'DbtRecoQtyItem(pkId: $pkId, qty: $qty, mpQty: $mpQty, diffQty: $diffQty, status: $status, result: $result)';
}


}

/// @nodoc
abstract mixin class $DbtRecoQtyItemCopyWith<$Res>  {
  factory $DbtRecoQtyItemCopyWith(DbtRecoQtyItem value, $Res Function(DbtRecoQtyItem) _then) = _$DbtRecoQtyItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'PK_Id') int? pkId,@JsonKey(name: 'Qty') double? qty,@JsonKey(name: 'MPQty') double? mpQty,@JsonKey(name: 'DiffQty') double? diffQty,@JsonKey(name: 'Status') int? status,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$DbtRecoQtyItemCopyWithImpl<$Res>
    implements $DbtRecoQtyItemCopyWith<$Res> {
  _$DbtRecoQtyItemCopyWithImpl(this._self, this._then);

  final DbtRecoQtyItem _self;
  final $Res Function(DbtRecoQtyItem) _then;

/// Create a copy of DbtRecoQtyItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pkId = freezed,Object? qty = freezed,Object? mpQty = freezed,Object? diffQty = freezed,Object? status = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as int?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as double?,mpQty: freezed == mpQty ? _self.mpQty : mpQty // ignore: cast_nullable_to_non_nullable
as double?,diffQty: freezed == diffQty ? _self.diffQty : diffQty // ignore: cast_nullable_to_non_nullable
as double?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DbtRecoQtyItem].
extension DbtRecoQtyItemPatterns on DbtRecoQtyItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DbtRecoQtyItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DbtRecoQtyItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DbtRecoQtyItem value)  $default,){
final _that = this;
switch (_that) {
case _DbtRecoQtyItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DbtRecoQtyItem value)?  $default,){
final _that = this;
switch (_that) {
case _DbtRecoQtyItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_Id')  int? pkId, @JsonKey(name: 'Qty')  double? qty, @JsonKey(name: 'MPQty')  double? mpQty, @JsonKey(name: 'DiffQty')  double? diffQty, @JsonKey(name: 'Status')  int? status, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DbtRecoQtyItem() when $default != null:
return $default(_that.pkId,_that.qty,_that.mpQty,_that.diffQty,_that.status,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_Id')  int? pkId, @JsonKey(name: 'Qty')  double? qty, @JsonKey(name: 'MPQty')  double? mpQty, @JsonKey(name: 'DiffQty')  double? diffQty, @JsonKey(name: 'Status')  int? status, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _DbtRecoQtyItem():
return $default(_that.pkId,_that.qty,_that.mpQty,_that.diffQty,_that.status,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'PK_Id')  int? pkId, @JsonKey(name: 'Qty')  double? qty, @JsonKey(name: 'MPQty')  double? mpQty, @JsonKey(name: 'DiffQty')  double? diffQty, @JsonKey(name: 'Status')  int? status, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _DbtRecoQtyItem() when $default != null:
return $default(_that.pkId,_that.qty,_that.mpQty,_that.diffQty,_that.status,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DbtRecoQtyItem implements DbtRecoQtyItem {
  const _DbtRecoQtyItem({@JsonKey(name: 'PK_Id') this.pkId, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'MPQty') this.mpQty, @JsonKey(name: 'DiffQty') this.diffQty, @JsonKey(name: 'Status') this.status, @JsonKey(name: 'Result') this.result});
  factory _DbtRecoQtyItem.fromJson(Map<String, dynamic> json) => _$DbtRecoQtyItemFromJson(json);

@override@JsonKey(name: 'PK_Id') final  int? pkId;
@override@JsonKey(name: 'Qty') final  double? qty;
@override@JsonKey(name: 'MPQty') final  double? mpQty;
@override@JsonKey(name: 'DiffQty') final  double? diffQty;
@override@JsonKey(name: 'Status') final  int? status;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of DbtRecoQtyItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DbtRecoQtyItemCopyWith<_DbtRecoQtyItem> get copyWith => __$DbtRecoQtyItemCopyWithImpl<_DbtRecoQtyItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DbtRecoQtyItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DbtRecoQtyItem&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.mpQty, mpQty) || other.mpQty == mpQty)&&(identical(other.diffQty, diffQty) || other.diffQty == diffQty)&&(identical(other.status, status) || other.status == status)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pkId,qty,mpQty,diffQty,status,result);

@override
String toString() {
  return 'DbtRecoQtyItem(pkId: $pkId, qty: $qty, mpQty: $mpQty, diffQty: $diffQty, status: $status, result: $result)';
}


}

/// @nodoc
abstract mixin class _$DbtRecoQtyItemCopyWith<$Res> implements $DbtRecoQtyItemCopyWith<$Res> {
  factory _$DbtRecoQtyItemCopyWith(_DbtRecoQtyItem value, $Res Function(_DbtRecoQtyItem) _then) = __$DbtRecoQtyItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'PK_Id') int? pkId,@JsonKey(name: 'Qty') double? qty,@JsonKey(name: 'MPQty') double? mpQty,@JsonKey(name: 'DiffQty') double? diffQty,@JsonKey(name: 'Status') int? status,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$DbtRecoQtyItemCopyWithImpl<$Res>
    implements _$DbtRecoQtyItemCopyWith<$Res> {
  __$DbtRecoQtyItemCopyWithImpl(this._self, this._then);

  final _DbtRecoQtyItem _self;
  final $Res Function(_DbtRecoQtyItem) _then;

/// Create a copy of DbtRecoQtyItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pkId = freezed,Object? qty = freezed,Object? mpQty = freezed,Object? diffQty = freezed,Object? status = freezed,Object? result = freezed,}) {
  return _then(_DbtRecoQtyItem(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as int?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as double?,mpQty: freezed == mpQty ? _self.mpQty : mpQty // ignore: cast_nullable_to_non_nullable
as double?,diffQty: freezed == diffQty ? _self.diffQty : diffQty // ignore: cast_nullable_to_non_nullable
as double?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MessageRulesResponse {

@JsonKey(name: 'Loving') List<MessageRulesLovingItem>? get loving;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of MessageRulesResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageRulesResponseCopyWith<MessageRulesResponse> get copyWith => _$MessageRulesResponseCopyWithImpl<MessageRulesResponse>(this as MessageRulesResponse, _$identity);

  /// Serializes this MessageRulesResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageRulesResponse&&const DeepCollectionEquality().equals(other.loving, loving)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving),errorMsg);

@override
String toString() {
  return 'MessageRulesResponse(loving: $loving, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $MessageRulesResponseCopyWith<$Res>  {
  factory $MessageRulesResponseCopyWith(MessageRulesResponse value, $Res Function(MessageRulesResponse) _then) = _$MessageRulesResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<MessageRulesLovingItem>? loving,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$MessageRulesResponseCopyWithImpl<$Res>
    implements $MessageRulesResponseCopyWith<$Res> {
  _$MessageRulesResponseCopyWithImpl(this._self, this._then);

  final MessageRulesResponse _self;
  final $Res Function(MessageRulesResponse) _then;

/// Create a copy of MessageRulesResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<MessageRulesLovingItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageRulesResponse].
extension MessageRulesResponsePatterns on MessageRulesResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageRulesResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageRulesResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageRulesResponse value)  $default,){
final _that = this;
switch (_that) {
case _MessageRulesResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageRulesResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MessageRulesResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<MessageRulesLovingItem>? loving, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageRulesResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<MessageRulesLovingItem>? loving, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _MessageRulesResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<MessageRulesLovingItem>? loving, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _MessageRulesResponse() when $default != null:
return $default(_that.loving,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MessageRulesResponse implements MessageRulesResponse {
  const _MessageRulesResponse({@JsonKey(name: 'Loving') final  List<MessageRulesLovingItem>? loving, @JsonKey(name: 'Error_Msg') this.errorMsg}): _loving = loving;
  factory _MessageRulesResponse.fromJson(Map<String, dynamic> json) => _$MessageRulesResponseFromJson(json);

 final  List<MessageRulesLovingItem>? _loving;
@override@JsonKey(name: 'Loving') List<MessageRulesLovingItem>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of MessageRulesResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageRulesResponseCopyWith<_MessageRulesResponse> get copyWith => __$MessageRulesResponseCopyWithImpl<_MessageRulesResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageRulesResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageRulesResponse&&const DeepCollectionEquality().equals(other._loving, _loving)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving),errorMsg);

@override
String toString() {
  return 'MessageRulesResponse(loving: $loving, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$MessageRulesResponseCopyWith<$Res> implements $MessageRulesResponseCopyWith<$Res> {
  factory _$MessageRulesResponseCopyWith(_MessageRulesResponse value, $Res Function(_MessageRulesResponse) _then) = __$MessageRulesResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<MessageRulesLovingItem>? loving,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$MessageRulesResponseCopyWithImpl<$Res>
    implements _$MessageRulesResponseCopyWith<$Res> {
  __$MessageRulesResponseCopyWithImpl(this._self, this._then);

  final _MessageRulesResponse _self;
  final $Res Function(_MessageRulesResponse) _then;

/// Create a copy of MessageRulesResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,Object? errorMsg = freezed,}) {
  return _then(_MessageRulesResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<MessageRulesLovingItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MessageRulesLovingItem {

@JsonKey(name: 'Result') bool? get result;@JsonKey(name: 'Response_Code') List<MessageRuleItem>? get responseCode;
/// Create a copy of MessageRulesLovingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageRulesLovingItemCopyWith<MessageRulesLovingItem> get copyWith => _$MessageRulesLovingItemCopyWithImpl<MessageRulesLovingItem>(this as MessageRulesLovingItem, _$identity);

  /// Serializes this MessageRulesLovingItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageRulesLovingItem&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other.responseCode, responseCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(responseCode));

@override
String toString() {
  return 'MessageRulesLovingItem(result: $result, responseCode: $responseCode)';
}


}

/// @nodoc
abstract mixin class $MessageRulesLovingItemCopyWith<$Res>  {
  factory $MessageRulesLovingItemCopyWith(MessageRulesLovingItem value, $Res Function(MessageRulesLovingItem) _then) = _$MessageRulesLovingItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'Response_Code') List<MessageRuleItem>? responseCode
});




}
/// @nodoc
class _$MessageRulesLovingItemCopyWithImpl<$Res>
    implements $MessageRulesLovingItemCopyWith<$Res> {
  _$MessageRulesLovingItemCopyWithImpl(this._self, this._then);

  final MessageRulesLovingItem _self;
  final $Res Function(MessageRulesLovingItem) _then;

/// Create a copy of MessageRulesLovingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? responseCode = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<MessageRuleItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageRulesLovingItem].
extension MessageRulesLovingItemPatterns on MessageRulesLovingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageRulesLovingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageRulesLovingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageRulesLovingItem value)  $default,){
final _that = this;
switch (_that) {
case _MessageRulesLovingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageRulesLovingItem value)?  $default,){
final _that = this;
switch (_that) {
case _MessageRulesLovingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  List<MessageRuleItem>? responseCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageRulesLovingItem() when $default != null:
return $default(_that.result,_that.responseCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  List<MessageRuleItem>? responseCode)  $default,) {final _that = this;
switch (_that) {
case _MessageRulesLovingItem():
return $default(_that.result,_that.responseCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  List<MessageRuleItem>? responseCode)?  $default,) {final _that = this;
switch (_that) {
case _MessageRulesLovingItem() when $default != null:
return $default(_that.result,_that.responseCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MessageRulesLovingItem implements MessageRulesLovingItem {
  const _MessageRulesLovingItem({@JsonKey(name: 'Result') this.result, @JsonKey(name: 'Response_Code') final  List<MessageRuleItem>? responseCode}): _responseCode = responseCode;
  factory _MessageRulesLovingItem.fromJson(Map<String, dynamic> json) => _$MessageRulesLovingItemFromJson(json);

@override@JsonKey(name: 'Result') final  bool? result;
 final  List<MessageRuleItem>? _responseCode;
@override@JsonKey(name: 'Response_Code') List<MessageRuleItem>? get responseCode {
  final value = _responseCode;
  if (value == null) return null;
  if (_responseCode is EqualUnmodifiableListView) return _responseCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of MessageRulesLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageRulesLovingItemCopyWith<_MessageRulesLovingItem> get copyWith => __$MessageRulesLovingItemCopyWithImpl<_MessageRulesLovingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageRulesLovingItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageRulesLovingItem&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other._responseCode, _responseCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(_responseCode));

@override
String toString() {
  return 'MessageRulesLovingItem(result: $result, responseCode: $responseCode)';
}


}

/// @nodoc
abstract mixin class _$MessageRulesLovingItemCopyWith<$Res> implements $MessageRulesLovingItemCopyWith<$Res> {
  factory _$MessageRulesLovingItemCopyWith(_MessageRulesLovingItem value, $Res Function(_MessageRulesLovingItem) _then) = __$MessageRulesLovingItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'Response_Code') List<MessageRuleItem>? responseCode
});




}
/// @nodoc
class __$MessageRulesLovingItemCopyWithImpl<$Res>
    implements _$MessageRulesLovingItemCopyWith<$Res> {
  __$MessageRulesLovingItemCopyWithImpl(this._self, this._then);

  final _MessageRulesLovingItem _self;
  final $Res Function(_MessageRulesLovingItem) _then;

/// Create a copy of MessageRulesLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? responseCode = freezed,}) {
  return _then(_MessageRulesLovingItem(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,responseCode: freezed == responseCode ? _self._responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<MessageRuleItem>?,
  ));
}


}


/// @nodoc
mixin _$MessageRuleItem {

@JsonKey(name: 'Code') String? get code;@JsonKey(name: 'Description') String? get description;@JsonKey(name: 'Result') String? get result;
/// Create a copy of MessageRuleItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageRuleItemCopyWith<MessageRuleItem> get copyWith => _$MessageRuleItemCopyWithImpl<MessageRuleItem>(this as MessageRuleItem, _$identity);

  /// Serializes this MessageRuleItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageRuleItem&&(identical(other.code, code) || other.code == code)&&(identical(other.description, description) || other.description == description)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,description,result);

@override
String toString() {
  return 'MessageRuleItem(code: $code, description: $description, result: $result)';
}


}

/// @nodoc
abstract mixin class $MessageRuleItemCopyWith<$Res>  {
  factory $MessageRuleItemCopyWith(MessageRuleItem value, $Res Function(MessageRuleItem) _then) = _$MessageRuleItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$MessageRuleItemCopyWithImpl<$Res>
    implements $MessageRuleItemCopyWith<$Res> {
  _$MessageRuleItemCopyWithImpl(this._self, this._then);

  final MessageRuleItem _self;
  final $Res Function(MessageRuleItem) _then;

/// Create a copy of MessageRuleItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? description = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageRuleItem].
extension MessageRuleItemPatterns on MessageRuleItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageRuleItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageRuleItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageRuleItem value)  $default,){
final _that = this;
switch (_that) {
case _MessageRuleItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageRuleItem value)?  $default,){
final _that = this;
switch (_that) {
case _MessageRuleItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageRuleItem() when $default != null:
return $default(_that.code,_that.description,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _MessageRuleItem():
return $default(_that.code,_that.description,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _MessageRuleItem() when $default != null:
return $default(_that.code,_that.description,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MessageRuleItem implements MessageRuleItem {
  const _MessageRuleItem({@JsonKey(name: 'Code') this.code, @JsonKey(name: 'Description') this.description, @JsonKey(name: 'Result') this.result});
  factory _MessageRuleItem.fromJson(Map<String, dynamic> json) => _$MessageRuleItemFromJson(json);

@override@JsonKey(name: 'Code') final  String? code;
@override@JsonKey(name: 'Description') final  String? description;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of MessageRuleItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageRuleItemCopyWith<_MessageRuleItem> get copyWith => __$MessageRuleItemCopyWithImpl<_MessageRuleItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageRuleItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageRuleItem&&(identical(other.code, code) || other.code == code)&&(identical(other.description, description) || other.description == description)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,description,result);

@override
String toString() {
  return 'MessageRuleItem(code: $code, description: $description, result: $result)';
}


}

/// @nodoc
abstract mixin class _$MessageRuleItemCopyWith<$Res> implements $MessageRuleItemCopyWith<$Res> {
  factory _$MessageRuleItemCopyWith(_MessageRuleItem value, $Res Function(_MessageRuleItem) _then) = __$MessageRuleItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$MessageRuleItemCopyWithImpl<$Res>
    implements _$MessageRuleItemCopyWith<$Res> {
  __$MessageRuleItemCopyWithImpl(this._self, this._then);

  final _MessageRuleItem _self;
  final $Res Function(_MessageRuleItem) _then;

/// Create a copy of MessageRuleItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? description = freezed,Object? result = freezed,}) {
  return _then(_MessageRuleItem(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
