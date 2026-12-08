// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dbt_entry_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaymentCycleResponse {

@JsonKey(name: 'MPIncentiveEntryGetPaymentCycle') List<PaymentCycleItem>? get paymentCycle;@JsonKey(name: 'Error') String? get error;
/// Create a copy of PaymentCycleResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentCycleResponseCopyWith<PaymentCycleResponse> get copyWith => _$PaymentCycleResponseCopyWithImpl<PaymentCycleResponse>(this as PaymentCycleResponse, _$identity);

  /// Serializes this PaymentCycleResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentCycleResponse&&const DeepCollectionEquality().equals(other.paymentCycle, paymentCycle)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(paymentCycle),error);

@override
String toString() {
  return 'PaymentCycleResponse(paymentCycle: $paymentCycle, error: $error)';
}


}

/// @nodoc
abstract mixin class $PaymentCycleResponseCopyWith<$Res>  {
  factory $PaymentCycleResponseCopyWith(PaymentCycleResponse value, $Res Function(PaymentCycleResponse) _then) = _$PaymentCycleResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPIncentiveEntryGetPaymentCycle') List<PaymentCycleItem>? paymentCycle,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$PaymentCycleResponseCopyWithImpl<$Res>
    implements $PaymentCycleResponseCopyWith<$Res> {
  _$PaymentCycleResponseCopyWithImpl(this._self, this._then);

  final PaymentCycleResponse _self;
  final $Res Function(PaymentCycleResponse) _then;

/// Create a copy of PaymentCycleResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? paymentCycle = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
paymentCycle: freezed == paymentCycle ? _self.paymentCycle : paymentCycle // ignore: cast_nullable_to_non_nullable
as List<PaymentCycleItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentCycleResponse].
extension PaymentCycleResponsePatterns on PaymentCycleResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentCycleResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentCycleResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentCycleResponse value)  $default,){
final _that = this;
switch (_that) {
case _PaymentCycleResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentCycleResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentCycleResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPIncentiveEntryGetPaymentCycle')  List<PaymentCycleItem>? paymentCycle, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentCycleResponse() when $default != null:
return $default(_that.paymentCycle,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPIncentiveEntryGetPaymentCycle')  List<PaymentCycleItem>? paymentCycle, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _PaymentCycleResponse():
return $default(_that.paymentCycle,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPIncentiveEntryGetPaymentCycle')  List<PaymentCycleItem>? paymentCycle, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _PaymentCycleResponse() when $default != null:
return $default(_that.paymentCycle,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _PaymentCycleResponse implements PaymentCycleResponse {
  const _PaymentCycleResponse({@JsonKey(name: 'MPIncentiveEntryGetPaymentCycle') final  List<PaymentCycleItem>? paymentCycle, @JsonKey(name: 'Error') this.error}): _paymentCycle = paymentCycle;
  factory _PaymentCycleResponse.fromJson(Map<String, dynamic> json) => _$PaymentCycleResponseFromJson(json);

 final  List<PaymentCycleItem>? _paymentCycle;
@override@JsonKey(name: 'MPIncentiveEntryGetPaymentCycle') List<PaymentCycleItem>? get paymentCycle {
  final value = _paymentCycle;
  if (value == null) return null;
  if (_paymentCycle is EqualUnmodifiableListView) return _paymentCycle;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of PaymentCycleResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentCycleResponseCopyWith<_PaymentCycleResponse> get copyWith => __$PaymentCycleResponseCopyWithImpl<_PaymentCycleResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentCycleResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentCycleResponse&&const DeepCollectionEquality().equals(other._paymentCycle, _paymentCycle)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_paymentCycle),error);

@override
String toString() {
  return 'PaymentCycleResponse(paymentCycle: $paymentCycle, error: $error)';
}


}

/// @nodoc
abstract mixin class _$PaymentCycleResponseCopyWith<$Res> implements $PaymentCycleResponseCopyWith<$Res> {
  factory _$PaymentCycleResponseCopyWith(_PaymentCycleResponse value, $Res Function(_PaymentCycleResponse) _then) = __$PaymentCycleResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPIncentiveEntryGetPaymentCycle') List<PaymentCycleItem>? paymentCycle,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$PaymentCycleResponseCopyWithImpl<$Res>
    implements _$PaymentCycleResponseCopyWith<$Res> {
  __$PaymentCycleResponseCopyWithImpl(this._self, this._then);

  final _PaymentCycleResponse _self;
  final $Res Function(_PaymentCycleResponse) _then;

/// Create a copy of PaymentCycleResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? paymentCycle = freezed,Object? error = freezed,}) {
  return _then(_PaymentCycleResponse(
paymentCycle: freezed == paymentCycle ? _self._paymentCycle : paymentCycle // ignore: cast_nullable_to_non_nullable
as List<PaymentCycleItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PaymentCycleItem {

@JsonKey(name: 'Code') String? get code;@JsonKey(name: 'Result') String? get result;
/// Create a copy of PaymentCycleItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentCycleItemCopyWith<PaymentCycleItem> get copyWith => _$PaymentCycleItemCopyWithImpl<PaymentCycleItem>(this as PaymentCycleItem, _$identity);

  /// Serializes this PaymentCycleItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentCycleItem&&(identical(other.code, code) || other.code == code)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,result);

@override
String toString() {
  return 'PaymentCycleItem(code: $code, result: $result)';
}


}

/// @nodoc
abstract mixin class $PaymentCycleItemCopyWith<$Res>  {
  factory $PaymentCycleItemCopyWith(PaymentCycleItem value, $Res Function(PaymentCycleItem) _then) = _$PaymentCycleItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$PaymentCycleItemCopyWithImpl<$Res>
    implements $PaymentCycleItemCopyWith<$Res> {
  _$PaymentCycleItemCopyWithImpl(this._self, this._then);

  final PaymentCycleItem _self;
  final $Res Function(PaymentCycleItem) _then;

/// Create a copy of PaymentCycleItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentCycleItem].
extension PaymentCycleItemPatterns on PaymentCycleItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentCycleItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentCycleItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentCycleItem value)  $default,){
final _that = this;
switch (_that) {
case _PaymentCycleItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentCycleItem value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentCycleItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentCycleItem() when $default != null:
return $default(_that.code,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _PaymentCycleItem():
return $default(_that.code,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _PaymentCycleItem() when $default != null:
return $default(_that.code,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _PaymentCycleItem implements PaymentCycleItem {
  const _PaymentCycleItem({@JsonKey(name: 'Code') this.code, @JsonKey(name: 'Result') this.result});
  factory _PaymentCycleItem.fromJson(Map<String, dynamic> json) => _$PaymentCycleItemFromJson(json);

@override@JsonKey(name: 'Code') final  String? code;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of PaymentCycleItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentCycleItemCopyWith<_PaymentCycleItem> get copyWith => __$PaymentCycleItemCopyWithImpl<_PaymentCycleItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentCycleItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentCycleItem&&(identical(other.code, code) || other.code == code)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,result);

@override
String toString() {
  return 'PaymentCycleItem(code: $code, result: $result)';
}


}

/// @nodoc
abstract mixin class _$PaymentCycleItemCopyWith<$Res> implements $PaymentCycleItemCopyWith<$Res> {
  factory _$PaymentCycleItemCopyWith(_PaymentCycleItem value, $Res Function(_PaymentCycleItem) _then) = __$PaymentCycleItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$PaymentCycleItemCopyWithImpl<$Res>
    implements _$PaymentCycleItemCopyWith<$Res> {
  __$PaymentCycleItemCopyWithImpl(this._self, this._then);

  final _PaymentCycleItem _self;
  final $Res Function(_PaymentCycleItem) _then;

/// Create a copy of PaymentCycleItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? result = freezed,}) {
  return _then(_PaymentCycleItem(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MpActiveListResponse {

@JsonKey(name: 'MPData') List<MpDataItem>? get mpData;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of MpActiveListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MpActiveListResponseCopyWith<MpActiveListResponse> get copyWith => _$MpActiveListResponseCopyWithImpl<MpActiveListResponse>(this as MpActiveListResponse, _$identity);

  /// Serializes this MpActiveListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MpActiveListResponse&&const DeepCollectionEquality().equals(other.mpData, mpData)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(mpData),errorMsg);

@override
String toString() {
  return 'MpActiveListResponse(mpData: $mpData, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $MpActiveListResponseCopyWith<$Res>  {
  factory $MpActiveListResponseCopyWith(MpActiveListResponse value, $Res Function(MpActiveListResponse) _then) = _$MpActiveListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPData') List<MpDataItem>? mpData,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$MpActiveListResponseCopyWithImpl<$Res>
    implements $MpActiveListResponseCopyWith<$Res> {
  _$MpActiveListResponseCopyWithImpl(this._self, this._then);

  final MpActiveListResponse _self;
  final $Res Function(MpActiveListResponse) _then;

/// Create a copy of MpActiveListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mpData = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
mpData: freezed == mpData ? _self.mpData : mpData // ignore: cast_nullable_to_non_nullable
as List<MpDataItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MpActiveListResponse].
extension MpActiveListResponsePatterns on MpActiveListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MpActiveListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MpActiveListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MpActiveListResponse value)  $default,){
final _that = this;
switch (_that) {
case _MpActiveListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MpActiveListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MpActiveListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPData')  List<MpDataItem>? mpData, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MpActiveListResponse() when $default != null:
return $default(_that.mpData,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPData')  List<MpDataItem>? mpData, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _MpActiveListResponse():
return $default(_that.mpData,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPData')  List<MpDataItem>? mpData, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _MpActiveListResponse() when $default != null:
return $default(_that.mpData,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MpActiveListResponse implements MpActiveListResponse {
  const _MpActiveListResponse({@JsonKey(name: 'MPData') final  List<MpDataItem>? mpData, @JsonKey(name: 'Error_Msg') this.errorMsg}): _mpData = mpData;
  factory _MpActiveListResponse.fromJson(Map<String, dynamic> json) => _$MpActiveListResponseFromJson(json);

 final  List<MpDataItem>? _mpData;
@override@JsonKey(name: 'MPData') List<MpDataItem>? get mpData {
  final value = _mpData;
  if (value == null) return null;
  if (_mpData is EqualUnmodifiableListView) return _mpData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of MpActiveListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MpActiveListResponseCopyWith<_MpActiveListResponse> get copyWith => __$MpActiveListResponseCopyWithImpl<_MpActiveListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MpActiveListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MpActiveListResponse&&const DeepCollectionEquality().equals(other._mpData, _mpData)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_mpData),errorMsg);

@override
String toString() {
  return 'MpActiveListResponse(mpData: $mpData, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$MpActiveListResponseCopyWith<$Res> implements $MpActiveListResponseCopyWith<$Res> {
  factory _$MpActiveListResponseCopyWith(_MpActiveListResponse value, $Res Function(_MpActiveListResponse) _then) = __$MpActiveListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPData') List<MpDataItem>? mpData,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$MpActiveListResponseCopyWithImpl<$Res>
    implements _$MpActiveListResponseCopyWith<$Res> {
  __$MpActiveListResponseCopyWithImpl(this._self, this._then);

  final _MpActiveListResponse _self;
  final $Res Function(_MpActiveListResponse) _then;

/// Create a copy of MpActiveListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mpData = freezed,Object? errorMsg = freezed,}) {
  return _then(_MpActiveListResponse(
mpData: freezed == mpData ? _self._mpData : mpData // ignore: cast_nullable_to_non_nullable
as List<MpDataItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MpDataItem {

@JsonKey(name: 'Status') String? get status;@JsonKey(name: 'MP_Name') String? get mpName;@JsonKey(name: 'MP_Code') String? get mpCode;@JsonKey(name: 'Father_Name') String? get fatherName;@JsonKey(name: 'Jan_Aadhar_No') String? get janAadharNo;@JsonKey(name: 'MP_Code_VLC_Uploader') String? get mpCodeVlcUploader;@JsonKey(name: 'Gender') String? get gender;@JsonKey(name: 'Telphone') String? get telephone;@JsonKey(name: 'Jan_Aadhar_No_Verified') String? get janAadharNoVerified;@JsonKey(name: 'Jan_Aadhar_No_Verified1') String? get janAadharNoVerified1;@JsonKey(name: 'Result') String? get result;
/// Create a copy of MpDataItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MpDataItemCopyWith<MpDataItem> get copyWith => _$MpDataItemCopyWithImpl<MpDataItem>(this as MpDataItem, _$identity);

  /// Serializes this MpDataItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MpDataItem&&(identical(other.status, status) || other.status == status)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName)&&(identical(other.janAadharNo, janAadharNo) || other.janAadharNo == janAadharNo)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.telephone, telephone) || other.telephone == telephone)&&(identical(other.janAadharNoVerified, janAadharNoVerified) || other.janAadharNoVerified == janAadharNoVerified)&&(identical(other.janAadharNoVerified1, janAadharNoVerified1) || other.janAadharNoVerified1 == janAadharNoVerified1)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,mpName,mpCode,fatherName,janAadharNo,mpCodeVlcUploader,gender,telephone,janAadharNoVerified,janAadharNoVerified1,result);

@override
String toString() {
  return 'MpDataItem(status: $status, mpName: $mpName, mpCode: $mpCode, fatherName: $fatherName, janAadharNo: $janAadharNo, mpCodeVlcUploader: $mpCodeVlcUploader, gender: $gender, telephone: $telephone, janAadharNoVerified: $janAadharNoVerified, janAadharNoVerified1: $janAadharNoVerified1, result: $result)';
}


}

/// @nodoc
abstract mixin class $MpDataItemCopyWith<$Res>  {
  factory $MpDataItemCopyWith(MpDataItem value, $Res Function(MpDataItem) _then) = _$MpDataItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Status') String? status,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'Father_Name') String? fatherName,@JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Telphone') String? telephone,@JsonKey(name: 'Jan_Aadhar_No_Verified') String? janAadharNoVerified,@JsonKey(name: 'Jan_Aadhar_No_Verified1') String? janAadharNoVerified1,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$MpDataItemCopyWithImpl<$Res>
    implements $MpDataItemCopyWith<$Res> {
  _$MpDataItemCopyWithImpl(this._self, this._then);

  final MpDataItem _self;
  final $Res Function(MpDataItem) _then;

/// Create a copy of MpDataItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? fatherName = freezed,Object? janAadharNo = freezed,Object? mpCodeVlcUploader = freezed,Object? gender = freezed,Object? telephone = freezed,Object? janAadharNoVerified = freezed,Object? janAadharNoVerified1 = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,janAadharNo: freezed == janAadharNo ? _self.janAadharNo : janAadharNo // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,telephone: freezed == telephone ? _self.telephone : telephone // ignore: cast_nullable_to_non_nullable
as String?,janAadharNoVerified: freezed == janAadharNoVerified ? _self.janAadharNoVerified : janAadharNoVerified // ignore: cast_nullable_to_non_nullable
as String?,janAadharNoVerified1: freezed == janAadharNoVerified1 ? _self.janAadharNoVerified1 : janAadharNoVerified1 // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MpDataItem].
extension MpDataItemPatterns on MpDataItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MpDataItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MpDataItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MpDataItem value)  $default,){
final _that = this;
switch (_that) {
case _MpDataItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MpDataItem value)?  $default,){
final _that = this;
switch (_that) {
case _MpDataItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telephone, @JsonKey(name: 'Jan_Aadhar_No_Verified')  String? janAadharNoVerified, @JsonKey(name: 'Jan_Aadhar_No_Verified1')  String? janAadharNoVerified1, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MpDataItem() when $default != null:
return $default(_that.status,_that.mpName,_that.mpCode,_that.fatherName,_that.janAadharNo,_that.mpCodeVlcUploader,_that.gender,_that.telephone,_that.janAadharNoVerified,_that.janAadharNoVerified1,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telephone, @JsonKey(name: 'Jan_Aadhar_No_Verified')  String? janAadharNoVerified, @JsonKey(name: 'Jan_Aadhar_No_Verified1')  String? janAadharNoVerified1, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _MpDataItem():
return $default(_that.status,_that.mpName,_that.mpCode,_that.fatherName,_that.janAadharNo,_that.mpCodeVlcUploader,_that.gender,_that.telephone,_that.janAadharNoVerified,_that.janAadharNoVerified1,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telephone, @JsonKey(name: 'Jan_Aadhar_No_Verified')  String? janAadharNoVerified, @JsonKey(name: 'Jan_Aadhar_No_Verified1')  String? janAadharNoVerified1, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _MpDataItem() when $default != null:
return $default(_that.status,_that.mpName,_that.mpCode,_that.fatherName,_that.janAadharNo,_that.mpCodeVlcUploader,_that.gender,_that.telephone,_that.janAadharNoVerified,_that.janAadharNoVerified1,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MpDataItem implements MpDataItem {
  const _MpDataItem({@JsonKey(name: 'Status') this.status, @JsonKey(name: 'MP_Name') this.mpName, @JsonKey(name: 'MP_Code') this.mpCode, @JsonKey(name: 'Father_Name') this.fatherName, @JsonKey(name: 'Jan_Aadhar_No') this.janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader') this.mpCodeVlcUploader, @JsonKey(name: 'Gender') this.gender, @JsonKey(name: 'Telphone') this.telephone, @JsonKey(name: 'Jan_Aadhar_No_Verified') this.janAadharNoVerified, @JsonKey(name: 'Jan_Aadhar_No_Verified1') this.janAadharNoVerified1, @JsonKey(name: 'Result') this.result});
  factory _MpDataItem.fromJson(Map<String, dynamic> json) => _$MpDataItemFromJson(json);

@override@JsonKey(name: 'Status') final  String? status;
@override@JsonKey(name: 'MP_Name') final  String? mpName;
@override@JsonKey(name: 'MP_Code') final  String? mpCode;
@override@JsonKey(name: 'Father_Name') final  String? fatherName;
@override@JsonKey(name: 'Jan_Aadhar_No') final  String? janAadharNo;
@override@JsonKey(name: 'MP_Code_VLC_Uploader') final  String? mpCodeVlcUploader;
@override@JsonKey(name: 'Gender') final  String? gender;
@override@JsonKey(name: 'Telphone') final  String? telephone;
@override@JsonKey(name: 'Jan_Aadhar_No_Verified') final  String? janAadharNoVerified;
@override@JsonKey(name: 'Jan_Aadhar_No_Verified1') final  String? janAadharNoVerified1;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of MpDataItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MpDataItemCopyWith<_MpDataItem> get copyWith => __$MpDataItemCopyWithImpl<_MpDataItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MpDataItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MpDataItem&&(identical(other.status, status) || other.status == status)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName)&&(identical(other.janAadharNo, janAadharNo) || other.janAadharNo == janAadharNo)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.telephone, telephone) || other.telephone == telephone)&&(identical(other.janAadharNoVerified, janAadharNoVerified) || other.janAadharNoVerified == janAadharNoVerified)&&(identical(other.janAadharNoVerified1, janAadharNoVerified1) || other.janAadharNoVerified1 == janAadharNoVerified1)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,mpName,mpCode,fatherName,janAadharNo,mpCodeVlcUploader,gender,telephone,janAadharNoVerified,janAadharNoVerified1,result);

@override
String toString() {
  return 'MpDataItem(status: $status, mpName: $mpName, mpCode: $mpCode, fatherName: $fatherName, janAadharNo: $janAadharNo, mpCodeVlcUploader: $mpCodeVlcUploader, gender: $gender, telephone: $telephone, janAadharNoVerified: $janAadharNoVerified, janAadharNoVerified1: $janAadharNoVerified1, result: $result)';
}


}

/// @nodoc
abstract mixin class _$MpDataItemCopyWith<$Res> implements $MpDataItemCopyWith<$Res> {
  factory _$MpDataItemCopyWith(_MpDataItem value, $Res Function(_MpDataItem) _then) = __$MpDataItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Status') String? status,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'Father_Name') String? fatherName,@JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Telphone') String? telephone,@JsonKey(name: 'Jan_Aadhar_No_Verified') String? janAadharNoVerified,@JsonKey(name: 'Jan_Aadhar_No_Verified1') String? janAadharNoVerified1,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$MpDataItemCopyWithImpl<$Res>
    implements _$MpDataItemCopyWith<$Res> {
  __$MpDataItemCopyWithImpl(this._self, this._then);

  final _MpDataItem _self;
  final $Res Function(_MpDataItem) _then;

/// Create a copy of MpDataItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? fatherName = freezed,Object? janAadharNo = freezed,Object? mpCodeVlcUploader = freezed,Object? gender = freezed,Object? telephone = freezed,Object? janAadharNoVerified = freezed,Object? janAadharNoVerified1 = freezed,Object? result = freezed,}) {
  return _then(_MpDataItem(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,janAadharNo: freezed == janAadharNo ? _self.janAadharNo : janAadharNo // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,telephone: freezed == telephone ? _self.telephone : telephone // ignore: cast_nullable_to_non_nullable
as String?,janAadharNoVerified: freezed == janAadharNoVerified ? _self.janAadharNoVerified : janAadharNoVerified // ignore: cast_nullable_to_non_nullable
as String?,janAadharNoVerified1: freezed == janAadharNoVerified1 ? _self.janAadharNoVerified1 : janAadharNoVerified1 // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MpIncentiveBilledResponse {

@JsonKey(name: 'MPIncentiveEntryGetBilledQty') List<BilledQtyItem>? get billedQty;@JsonKey(name: 'Error') String? get error;
/// Create a copy of MpIncentiveBilledResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MpIncentiveBilledResponseCopyWith<MpIncentiveBilledResponse> get copyWith => _$MpIncentiveBilledResponseCopyWithImpl<MpIncentiveBilledResponse>(this as MpIncentiveBilledResponse, _$identity);

  /// Serializes this MpIncentiveBilledResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MpIncentiveBilledResponse&&const DeepCollectionEquality().equals(other.billedQty, billedQty)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(billedQty),error);

@override
String toString() {
  return 'MpIncentiveBilledResponse(billedQty: $billedQty, error: $error)';
}


}

/// @nodoc
abstract mixin class $MpIncentiveBilledResponseCopyWith<$Res>  {
  factory $MpIncentiveBilledResponseCopyWith(MpIncentiveBilledResponse value, $Res Function(MpIncentiveBilledResponse) _then) = _$MpIncentiveBilledResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPIncentiveEntryGetBilledQty') List<BilledQtyItem>? billedQty,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$MpIncentiveBilledResponseCopyWithImpl<$Res>
    implements $MpIncentiveBilledResponseCopyWith<$Res> {
  _$MpIncentiveBilledResponseCopyWithImpl(this._self, this._then);

  final MpIncentiveBilledResponse _self;
  final $Res Function(MpIncentiveBilledResponse) _then;

/// Create a copy of MpIncentiveBilledResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? billedQty = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
billedQty: freezed == billedQty ? _self.billedQty : billedQty // ignore: cast_nullable_to_non_nullable
as List<BilledQtyItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MpIncentiveBilledResponse].
extension MpIncentiveBilledResponsePatterns on MpIncentiveBilledResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MpIncentiveBilledResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MpIncentiveBilledResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MpIncentiveBilledResponse value)  $default,){
final _that = this;
switch (_that) {
case _MpIncentiveBilledResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MpIncentiveBilledResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MpIncentiveBilledResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPIncentiveEntryGetBilledQty')  List<BilledQtyItem>? billedQty, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MpIncentiveBilledResponse() when $default != null:
return $default(_that.billedQty,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPIncentiveEntryGetBilledQty')  List<BilledQtyItem>? billedQty, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _MpIncentiveBilledResponse():
return $default(_that.billedQty,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPIncentiveEntryGetBilledQty')  List<BilledQtyItem>? billedQty, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _MpIncentiveBilledResponse() when $default != null:
return $default(_that.billedQty,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MpIncentiveBilledResponse implements MpIncentiveBilledResponse {
  const _MpIncentiveBilledResponse({@JsonKey(name: 'MPIncentiveEntryGetBilledQty') final  List<BilledQtyItem>? billedQty, @JsonKey(name: 'Error') this.error}): _billedQty = billedQty;
  factory _MpIncentiveBilledResponse.fromJson(Map<String, dynamic> json) => _$MpIncentiveBilledResponseFromJson(json);

 final  List<BilledQtyItem>? _billedQty;
@override@JsonKey(name: 'MPIncentiveEntryGetBilledQty') List<BilledQtyItem>? get billedQty {
  final value = _billedQty;
  if (value == null) return null;
  if (_billedQty is EqualUnmodifiableListView) return _billedQty;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of MpIncentiveBilledResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MpIncentiveBilledResponseCopyWith<_MpIncentiveBilledResponse> get copyWith => __$MpIncentiveBilledResponseCopyWithImpl<_MpIncentiveBilledResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MpIncentiveBilledResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MpIncentiveBilledResponse&&const DeepCollectionEquality().equals(other._billedQty, _billedQty)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_billedQty),error);

@override
String toString() {
  return 'MpIncentiveBilledResponse(billedQty: $billedQty, error: $error)';
}


}

/// @nodoc
abstract mixin class _$MpIncentiveBilledResponseCopyWith<$Res> implements $MpIncentiveBilledResponseCopyWith<$Res> {
  factory _$MpIncentiveBilledResponseCopyWith(_MpIncentiveBilledResponse value, $Res Function(_MpIncentiveBilledResponse) _then) = __$MpIncentiveBilledResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPIncentiveEntryGetBilledQty') List<BilledQtyItem>? billedQty,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$MpIncentiveBilledResponseCopyWithImpl<$Res>
    implements _$MpIncentiveBilledResponseCopyWith<$Res> {
  __$MpIncentiveBilledResponseCopyWithImpl(this._self, this._then);

  final _MpIncentiveBilledResponse _self;
  final $Res Function(_MpIncentiveBilledResponse) _then;

/// Create a copy of MpIncentiveBilledResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? billedQty = freezed,Object? error = freezed,}) {
  return _then(_MpIncentiveBilledResponse(
billedQty: freezed == billedQty ? _self._billedQty : billedQty // ignore: cast_nullable_to_non_nullable
as List<BilledQtyItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BilledQtyItem {

@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'PK_Id') int? get pkId;@JsonKey(name: 'Reco_Staus') int? get status;@JsonKey(name: 'Result') String? get result;
/// Create a copy of BilledQtyItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BilledQtyItemCopyWith<BilledQtyItem> get copyWith => _$BilledQtyItemCopyWithImpl<BilledQtyItem>(this as BilledQtyItem, _$identity);

  /// Serializes this BilledQtyItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BilledQtyItem&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.status, status) || other.status == status)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qty,pkId,status,result);

@override
String toString() {
  return 'BilledQtyItem(qty: $qty, pkId: $pkId, status: $status, result: $result)';
}


}

/// @nodoc
abstract mixin class $BilledQtyItemCopyWith<$Res>  {
  factory $BilledQtyItemCopyWith(BilledQtyItem value, $Res Function(BilledQtyItem) _then) = _$BilledQtyItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'PK_Id') int? pkId,@JsonKey(name: 'Reco_Staus') int? status,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$BilledQtyItemCopyWithImpl<$Res>
    implements $BilledQtyItemCopyWith<$Res> {
  _$BilledQtyItemCopyWithImpl(this._self, this._then);

  final BilledQtyItem _self;
  final $Res Function(BilledQtyItem) _then;

/// Create a copy of BilledQtyItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? qty = freezed,Object? pkId = freezed,Object? status = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BilledQtyItem].
extension BilledQtyItemPatterns on BilledQtyItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BilledQtyItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BilledQtyItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BilledQtyItem value)  $default,){
final _that = this;
switch (_that) {
case _BilledQtyItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BilledQtyItem value)?  $default,){
final _that = this;
switch (_that) {
case _BilledQtyItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'PK_Id')  int? pkId, @JsonKey(name: 'Reco_Staus')  int? status, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BilledQtyItem() when $default != null:
return $default(_that.qty,_that.pkId,_that.status,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'PK_Id')  int? pkId, @JsonKey(name: 'Reco_Staus')  int? status, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _BilledQtyItem():
return $default(_that.qty,_that.pkId,_that.status,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'PK_Id')  int? pkId, @JsonKey(name: 'Reco_Staus')  int? status, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _BilledQtyItem() when $default != null:
return $default(_that.qty,_that.pkId,_that.status,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BilledQtyItem implements BilledQtyItem {
  const _BilledQtyItem({@JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'PK_Id') this.pkId, @JsonKey(name: 'Reco_Staus') this.status, @JsonKey(name: 'Result') this.result});
  factory _BilledQtyItem.fromJson(Map<String, dynamic> json) => _$BilledQtyItemFromJson(json);

@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'PK_Id') final  int? pkId;
@override@JsonKey(name: 'Reco_Staus') final  int? status;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of BilledQtyItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BilledQtyItemCopyWith<_BilledQtyItem> get copyWith => __$BilledQtyItemCopyWithImpl<_BilledQtyItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BilledQtyItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BilledQtyItem&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.status, status) || other.status == status)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qty,pkId,status,result);

@override
String toString() {
  return 'BilledQtyItem(qty: $qty, pkId: $pkId, status: $status, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BilledQtyItemCopyWith<$Res> implements $BilledQtyItemCopyWith<$Res> {
  factory _$BilledQtyItemCopyWith(_BilledQtyItem value, $Res Function(_BilledQtyItem) _then) = __$BilledQtyItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'PK_Id') int? pkId,@JsonKey(name: 'Reco_Staus') int? status,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$BilledQtyItemCopyWithImpl<$Res>
    implements _$BilledQtyItemCopyWith<$Res> {
  __$BilledQtyItemCopyWithImpl(this._self, this._then);

  final _BilledQtyItem _self;
  final $Res Function(_BilledQtyItem) _then;

/// Create a copy of BilledQtyItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? qty = freezed,Object? pkId = freezed,Object? status = freezed,Object? result = freezed,}) {
  return _then(_BilledQtyItem(
qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as int?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MpIncentiveEntryResponse {

@JsonKey(name: 'Loving') List<IncentiveLovingItem>? get loving;
/// Create a copy of MpIncentiveEntryResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MpIncentiveEntryResponseCopyWith<MpIncentiveEntryResponse> get copyWith => _$MpIncentiveEntryResponseCopyWithImpl<MpIncentiveEntryResponse>(this as MpIncentiveEntryResponse, _$identity);

  /// Serializes this MpIncentiveEntryResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MpIncentiveEntryResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'MpIncentiveEntryResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $MpIncentiveEntryResponseCopyWith<$Res>  {
  factory $MpIncentiveEntryResponseCopyWith(MpIncentiveEntryResponse value, $Res Function(MpIncentiveEntryResponse) _then) = _$MpIncentiveEntryResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<IncentiveLovingItem>? loving
});




}
/// @nodoc
class _$MpIncentiveEntryResponseCopyWithImpl<$Res>
    implements $MpIncentiveEntryResponseCopyWith<$Res> {
  _$MpIncentiveEntryResponseCopyWithImpl(this._self, this._then);

  final MpIncentiveEntryResponse _self;
  final $Res Function(MpIncentiveEntryResponse) _then;

/// Create a copy of MpIncentiveEntryResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<IncentiveLovingItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [MpIncentiveEntryResponse].
extension MpIncentiveEntryResponsePatterns on MpIncentiveEntryResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MpIncentiveEntryResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MpIncentiveEntryResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MpIncentiveEntryResponse value)  $default,){
final _that = this;
switch (_that) {
case _MpIncentiveEntryResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MpIncentiveEntryResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MpIncentiveEntryResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<IncentiveLovingItem>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MpIncentiveEntryResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<IncentiveLovingItem>? loving)  $default,) {final _that = this;
switch (_that) {
case _MpIncentiveEntryResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<IncentiveLovingItem>? loving)?  $default,) {final _that = this;
switch (_that) {
case _MpIncentiveEntryResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MpIncentiveEntryResponse implements MpIncentiveEntryResponse {
  const _MpIncentiveEntryResponse({@JsonKey(name: 'Loving') final  List<IncentiveLovingItem>? loving}): _loving = loving;
  factory _MpIncentiveEntryResponse.fromJson(Map<String, dynamic> json) => _$MpIncentiveEntryResponseFromJson(json);

 final  List<IncentiveLovingItem>? _loving;
@override@JsonKey(name: 'Loving') List<IncentiveLovingItem>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of MpIncentiveEntryResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MpIncentiveEntryResponseCopyWith<_MpIncentiveEntryResponse> get copyWith => __$MpIncentiveEntryResponseCopyWithImpl<_MpIncentiveEntryResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MpIncentiveEntryResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MpIncentiveEntryResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'MpIncentiveEntryResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$MpIncentiveEntryResponseCopyWith<$Res> implements $MpIncentiveEntryResponseCopyWith<$Res> {
  factory _$MpIncentiveEntryResponseCopyWith(_MpIncentiveEntryResponse value, $Res Function(_MpIncentiveEntryResponse) _then) = __$MpIncentiveEntryResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<IncentiveLovingItem>? loving
});




}
/// @nodoc
class __$MpIncentiveEntryResponseCopyWithImpl<$Res>
    implements _$MpIncentiveEntryResponseCopyWith<$Res> {
  __$MpIncentiveEntryResponseCopyWithImpl(this._self, this._then);

  final _MpIncentiveEntryResponse _self;
  final $Res Function(_MpIncentiveEntryResponse) _then;

/// Create a copy of MpIncentiveEntryResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_MpIncentiveEntryResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<IncentiveLovingItem>?,
  ));
}


}


/// @nodoc
mixin _$IncentiveLovingItem {

@JsonKey(name: 'Response_Code') List<QtyResponseItem>? get responseCode;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'ERROR_Code') String? get errorCode;
/// Create a copy of IncentiveLovingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IncentiveLovingItemCopyWith<IncentiveLovingItem> get copyWith => _$IncentiveLovingItemCopyWithImpl<IncentiveLovingItem>(this as IncentiveLovingItem, _$identity);

  /// Serializes this IncentiveLovingItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IncentiveLovingItem&&const DeepCollectionEquality().equals(other.responseCode, responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(responseCode),result,errorCode);

@override
String toString() {
  return 'IncentiveLovingItem(responseCode: $responseCode, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $IncentiveLovingItemCopyWith<$Res>  {
  factory $IncentiveLovingItemCopyWith(IncentiveLovingItem value, $Res Function(IncentiveLovingItem) _then) = _$IncentiveLovingItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response_Code') List<QtyResponseItem>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class _$IncentiveLovingItemCopyWithImpl<$Res>
    implements $IncentiveLovingItemCopyWith<$Res> {
  _$IncentiveLovingItemCopyWithImpl(this._self, this._then);

  final IncentiveLovingItem _self;
  final $Res Function(IncentiveLovingItem) _then;

/// Create a copy of IncentiveLovingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_self.copyWith(
responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<QtyResponseItem>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [IncentiveLovingItem].
extension IncentiveLovingItemPatterns on IncentiveLovingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IncentiveLovingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IncentiveLovingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IncentiveLovingItem value)  $default,){
final _that = this;
switch (_that) {
case _IncentiveLovingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IncentiveLovingItem value)?  $default,){
final _that = this;
switch (_that) {
case _IncentiveLovingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<QtyResponseItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IncentiveLovingItem() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<QtyResponseItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _IncentiveLovingItem():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response_Code')  List<QtyResponseItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _IncentiveLovingItem() when $default != null:
return $default(_that.responseCode,_that.result,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _IncentiveLovingItem implements IncentiveLovingItem {
  const _IncentiveLovingItem({@JsonKey(name: 'Response_Code') final  List<QtyResponseItem>? responseCode, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'ERROR_Code') this.errorCode}): _responseCode = responseCode;
  factory _IncentiveLovingItem.fromJson(Map<String, dynamic> json) => _$IncentiveLovingItemFromJson(json);

 final  List<QtyResponseItem>? _responseCode;
@override@JsonKey(name: 'Response_Code') List<QtyResponseItem>? get responseCode {
  final value = _responseCode;
  if (value == null) return null;
  if (_responseCode is EqualUnmodifiableListView) return _responseCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;

/// Create a copy of IncentiveLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IncentiveLovingItemCopyWith<_IncentiveLovingItem> get copyWith => __$IncentiveLovingItemCopyWithImpl<_IncentiveLovingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IncentiveLovingItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IncentiveLovingItem&&const DeepCollectionEquality().equals(other._responseCode, _responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_responseCode),result,errorCode);

@override
String toString() {
  return 'IncentiveLovingItem(responseCode: $responseCode, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$IncentiveLovingItemCopyWith<$Res> implements $IncentiveLovingItemCopyWith<$Res> {
  factory _$IncentiveLovingItemCopyWith(_IncentiveLovingItem value, $Res Function(_IncentiveLovingItem) _then) = __$IncentiveLovingItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response_Code') List<QtyResponseItem>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class __$IncentiveLovingItemCopyWithImpl<$Res>
    implements _$IncentiveLovingItemCopyWith<$Res> {
  __$IncentiveLovingItemCopyWithImpl(this._self, this._then);

  final _IncentiveLovingItem _self;
  final $Res Function(_IncentiveLovingItem) _then;

/// Create a copy of IncentiveLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_IncentiveLovingItem(
responseCode: freezed == responseCode ? _self._responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<QtyResponseItem>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$QtyResponseItem {

@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'ActualQty') String? get actualQty;@JsonKey(name: 'Result') String? get result;
/// Create a copy of QtyResponseItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QtyResponseItemCopyWith<QtyResponseItem> get copyWith => _$QtyResponseItemCopyWithImpl<QtyResponseItem>(this as QtyResponseItem, _$identity);

  /// Serializes this QtyResponseItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QtyResponseItem&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.actualQty, actualQty) || other.actualQty == actualQty)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qty,actualQty,result);

@override
String toString() {
  return 'QtyResponseItem(qty: $qty, actualQty: $actualQty, result: $result)';
}


}

/// @nodoc
abstract mixin class $QtyResponseItemCopyWith<$Res>  {
  factory $QtyResponseItemCopyWith(QtyResponseItem value, $Res Function(QtyResponseItem) _then) = _$QtyResponseItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'ActualQty') String? actualQty,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$QtyResponseItemCopyWithImpl<$Res>
    implements $QtyResponseItemCopyWith<$Res> {
  _$QtyResponseItemCopyWithImpl(this._self, this._then);

  final QtyResponseItem _self;
  final $Res Function(QtyResponseItem) _then;

/// Create a copy of QtyResponseItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? qty = freezed,Object? actualQty = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,actualQty: freezed == actualQty ? _self.actualQty : actualQty // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [QtyResponseItem].
extension QtyResponseItemPatterns on QtyResponseItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QtyResponseItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QtyResponseItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QtyResponseItem value)  $default,){
final _that = this;
switch (_that) {
case _QtyResponseItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QtyResponseItem value)?  $default,){
final _that = this;
switch (_that) {
case _QtyResponseItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'ActualQty')  String? actualQty, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QtyResponseItem() when $default != null:
return $default(_that.qty,_that.actualQty,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'ActualQty')  String? actualQty, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _QtyResponseItem():
return $default(_that.qty,_that.actualQty,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'ActualQty')  String? actualQty, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _QtyResponseItem() when $default != null:
return $default(_that.qty,_that.actualQty,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _QtyResponseItem implements QtyResponseItem {
  const _QtyResponseItem({@JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'ActualQty') this.actualQty, @JsonKey(name: 'Result') this.result});
  factory _QtyResponseItem.fromJson(Map<String, dynamic> json) => _$QtyResponseItemFromJson(json);

@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'ActualQty') final  String? actualQty;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of QtyResponseItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QtyResponseItemCopyWith<_QtyResponseItem> get copyWith => __$QtyResponseItemCopyWithImpl<_QtyResponseItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QtyResponseItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QtyResponseItem&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.actualQty, actualQty) || other.actualQty == actualQty)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qty,actualQty,result);

@override
String toString() {
  return 'QtyResponseItem(qty: $qty, actualQty: $actualQty, result: $result)';
}


}

/// @nodoc
abstract mixin class _$QtyResponseItemCopyWith<$Res> implements $QtyResponseItemCopyWith<$Res> {
  factory _$QtyResponseItemCopyWith(_QtyResponseItem value, $Res Function(_QtyResponseItem) _then) = __$QtyResponseItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'ActualQty') String? actualQty,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$QtyResponseItemCopyWithImpl<$Res>
    implements _$QtyResponseItemCopyWith<$Res> {
  __$QtyResponseItemCopyWithImpl(this._self, this._then);

  final _QtyResponseItem _self;
  final $Res Function(_QtyResponseItem) _then;

/// Create a copy of QtyResponseItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? qty = freezed,Object? actualQty = freezed,Object? result = freezed,}) {
  return _then(_QtyResponseItem(
qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,actualQty: freezed == actualQty ? _self.actualQty : actualQty // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SubmitResponse {

@JsonKey(name: 'Loving') List<SubmitLovingItem>? get loving;
/// Create a copy of SubmitResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitResponseCopyWith<SubmitResponse> get copyWith => _$SubmitResponseCopyWithImpl<SubmitResponse>(this as SubmitResponse, _$identity);

  /// Serializes this SubmitResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'SubmitResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $SubmitResponseCopyWith<$Res>  {
  factory $SubmitResponseCopyWith(SubmitResponse value, $Res Function(SubmitResponse) _then) = _$SubmitResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<SubmitLovingItem>? loving
});




}
/// @nodoc
class _$SubmitResponseCopyWithImpl<$Res>
    implements $SubmitResponseCopyWith<$Res> {
  _$SubmitResponseCopyWithImpl(this._self, this._then);

  final SubmitResponse _self;
  final $Res Function(SubmitResponse) _then;

/// Create a copy of SubmitResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<SubmitLovingItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubmitResponse].
extension SubmitResponsePatterns on SubmitResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubmitResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubmitResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubmitResponse value)  $default,){
final _that = this;
switch (_that) {
case _SubmitResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubmitResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SubmitResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<SubmitLovingItem>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubmitResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<SubmitLovingItem>? loving)  $default,) {final _that = this;
switch (_that) {
case _SubmitResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<SubmitLovingItem>? loving)?  $default,) {final _that = this;
switch (_that) {
case _SubmitResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _SubmitResponse implements SubmitResponse {
  const _SubmitResponse({@JsonKey(name: 'Loving') final  List<SubmitLovingItem>? loving}): _loving = loving;
  factory _SubmitResponse.fromJson(Map<String, dynamic> json) => _$SubmitResponseFromJson(json);

 final  List<SubmitLovingItem>? _loving;
@override@JsonKey(name: 'Loving') List<SubmitLovingItem>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of SubmitResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitResponseCopyWith<_SubmitResponse> get copyWith => __$SubmitResponseCopyWithImpl<_SubmitResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubmitResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'SubmitResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$SubmitResponseCopyWith<$Res> implements $SubmitResponseCopyWith<$Res> {
  factory _$SubmitResponseCopyWith(_SubmitResponse value, $Res Function(_SubmitResponse) _then) = __$SubmitResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<SubmitLovingItem>? loving
});




}
/// @nodoc
class __$SubmitResponseCopyWithImpl<$Res>
    implements _$SubmitResponseCopyWith<$Res> {
  __$SubmitResponseCopyWithImpl(this._self, this._then);

  final _SubmitResponse _self;
  final $Res Function(_SubmitResponse) _then;

/// Create a copy of SubmitResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_SubmitResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<SubmitLovingItem>?,
  ));
}


}


/// @nodoc
mixin _$SubmitLovingItem {

@JsonKey(name: 'Response_Code') List<SummaryCodeItem>? get responseCode;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of SubmitLovingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitLovingItemCopyWith<SubmitLovingItem> get copyWith => _$SubmitLovingItemCopyWithImpl<SubmitLovingItem>(this as SubmitLovingItem, _$identity);

  /// Serializes this SubmitLovingItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitLovingItem&&const DeepCollectionEquality().equals(other.responseCode, responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(responseCode),result,errorMsg);

@override
String toString() {
  return 'SubmitLovingItem(responseCode: $responseCode, result: $result, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $SubmitLovingItemCopyWith<$Res>  {
  factory $SubmitLovingItemCopyWith(SubmitLovingItem value, $Res Function(SubmitLovingItem) _then) = _$SubmitLovingItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response_Code') List<SummaryCodeItem>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$SubmitLovingItemCopyWithImpl<$Res>
    implements $SubmitLovingItemCopyWith<$Res> {
  _$SubmitLovingItemCopyWithImpl(this._self, this._then);

  final SubmitLovingItem _self;
  final $Res Function(SubmitLovingItem) _then;

/// Create a copy of SubmitLovingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<SummaryCodeItem>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubmitLovingItem].
extension SubmitLovingItemPatterns on SubmitLovingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubmitLovingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubmitLovingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubmitLovingItem value)  $default,){
final _that = this;
switch (_that) {
case _SubmitLovingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubmitLovingItem value)?  $default,){
final _that = this;
switch (_that) {
case _SubmitLovingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<SummaryCodeItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubmitLovingItem() when $default != null:
return $default(_that.responseCode,_that.result,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<SummaryCodeItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _SubmitLovingItem():
return $default(_that.responseCode,_that.result,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response_Code')  List<SummaryCodeItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _SubmitLovingItem() when $default != null:
return $default(_that.responseCode,_that.result,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _SubmitLovingItem implements SubmitLovingItem {
  const _SubmitLovingItem({@JsonKey(name: 'Response_Code') final  List<SummaryCodeItem>? responseCode, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'Error_Msg') this.errorMsg}): _responseCode = responseCode;
  factory _SubmitLovingItem.fromJson(Map<String, dynamic> json) => _$SubmitLovingItemFromJson(json);

 final  List<SummaryCodeItem>? _responseCode;
@override@JsonKey(name: 'Response_Code') List<SummaryCodeItem>? get responseCode {
  final value = _responseCode;
  if (value == null) return null;
  if (_responseCode is EqualUnmodifiableListView) return _responseCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of SubmitLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitLovingItemCopyWith<_SubmitLovingItem> get copyWith => __$SubmitLovingItemCopyWithImpl<_SubmitLovingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubmitLovingItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitLovingItem&&const DeepCollectionEquality().equals(other._responseCode, _responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_responseCode),result,errorMsg);

@override
String toString() {
  return 'SubmitLovingItem(responseCode: $responseCode, result: $result, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$SubmitLovingItemCopyWith<$Res> implements $SubmitLovingItemCopyWith<$Res> {
  factory _$SubmitLovingItemCopyWith(_SubmitLovingItem value, $Res Function(_SubmitLovingItem) _then) = __$SubmitLovingItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response_Code') List<SummaryCodeItem>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$SubmitLovingItemCopyWithImpl<$Res>
    implements _$SubmitLovingItemCopyWith<$Res> {
  __$SubmitLovingItemCopyWithImpl(this._self, this._then);

  final _SubmitLovingItem _self;
  final $Res Function(_SubmitLovingItem) _then;

/// Create a copy of SubmitLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorMsg = freezed,}) {
  return _then(_SubmitLovingItem(
responseCode: freezed == responseCode ? _self._responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<SummaryCodeItem>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DbtDeleteResponse {

@JsonKey(name: 'Loving') List<SubmitLovingItem>? get loving;
/// Create a copy of DbtDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DbtDeleteResponseCopyWith<DbtDeleteResponse> get copyWith => _$DbtDeleteResponseCopyWithImpl<DbtDeleteResponse>(this as DbtDeleteResponse, _$identity);

  /// Serializes this DbtDeleteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DbtDeleteResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'DbtDeleteResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $DbtDeleteResponseCopyWith<$Res>  {
  factory $DbtDeleteResponseCopyWith(DbtDeleteResponse value, $Res Function(DbtDeleteResponse) _then) = _$DbtDeleteResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<SubmitLovingItem>? loving
});




}
/// @nodoc
class _$DbtDeleteResponseCopyWithImpl<$Res>
    implements $DbtDeleteResponseCopyWith<$Res> {
  _$DbtDeleteResponseCopyWithImpl(this._self, this._then);

  final DbtDeleteResponse _self;
  final $Res Function(DbtDeleteResponse) _then;

/// Create a copy of DbtDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<SubmitLovingItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [DbtDeleteResponse].
extension DbtDeleteResponsePatterns on DbtDeleteResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DbtDeleteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DbtDeleteResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DbtDeleteResponse value)  $default,){
final _that = this;
switch (_that) {
case _DbtDeleteResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DbtDeleteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DbtDeleteResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<SubmitLovingItem>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DbtDeleteResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<SubmitLovingItem>? loving)  $default,) {final _that = this;
switch (_that) {
case _DbtDeleteResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<SubmitLovingItem>? loving)?  $default,) {final _that = this;
switch (_that) {
case _DbtDeleteResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DbtDeleteResponse implements DbtDeleteResponse {
  const _DbtDeleteResponse({@JsonKey(name: 'Loving') final  List<SubmitLovingItem>? loving}): _loving = loving;
  factory _DbtDeleteResponse.fromJson(Map<String, dynamic> json) => _$DbtDeleteResponseFromJson(json);

 final  List<SubmitLovingItem>? _loving;
@override@JsonKey(name: 'Loving') List<SubmitLovingItem>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of DbtDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DbtDeleteResponseCopyWith<_DbtDeleteResponse> get copyWith => __$DbtDeleteResponseCopyWithImpl<_DbtDeleteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DbtDeleteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DbtDeleteResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'DbtDeleteResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$DbtDeleteResponseCopyWith<$Res> implements $DbtDeleteResponseCopyWith<$Res> {
  factory _$DbtDeleteResponseCopyWith(_DbtDeleteResponse value, $Res Function(_DbtDeleteResponse) _then) = __$DbtDeleteResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<SubmitLovingItem>? loving
});




}
/// @nodoc
class __$DbtDeleteResponseCopyWithImpl<$Res>
    implements _$DbtDeleteResponseCopyWith<$Res> {
  __$DbtDeleteResponseCopyWithImpl(this._self, this._then);

  final _DbtDeleteResponse _self;
  final $Res Function(_DbtDeleteResponse) _then;

/// Create a copy of DbtDeleteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_DbtDeleteResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<SubmitLovingItem>?,
  ));
}


}


/// @nodoc
mixin _$SummaryResponse {

@JsonKey(name: 'Loving') List<SummaryLovingItem>? get loving;
/// Create a copy of SummaryResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SummaryResponseCopyWith<SummaryResponse> get copyWith => _$SummaryResponseCopyWithImpl<SummaryResponse>(this as SummaryResponse, _$identity);

  /// Serializes this SummaryResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SummaryResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'SummaryResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $SummaryResponseCopyWith<$Res>  {
  factory $SummaryResponseCopyWith(SummaryResponse value, $Res Function(SummaryResponse) _then) = _$SummaryResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<SummaryLovingItem>? loving
});




}
/// @nodoc
class _$SummaryResponseCopyWithImpl<$Res>
    implements $SummaryResponseCopyWith<$Res> {
  _$SummaryResponseCopyWithImpl(this._self, this._then);

  final SummaryResponse _self;
  final $Res Function(SummaryResponse) _then;

/// Create a copy of SummaryResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<SummaryLovingItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [SummaryResponse].
extension SummaryResponsePatterns on SummaryResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SummaryResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SummaryResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SummaryResponse value)  $default,){
final _that = this;
switch (_that) {
case _SummaryResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SummaryResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SummaryResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<SummaryLovingItem>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SummaryResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<SummaryLovingItem>? loving)  $default,) {final _that = this;
switch (_that) {
case _SummaryResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<SummaryLovingItem>? loving)?  $default,) {final _that = this;
switch (_that) {
case _SummaryResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _SummaryResponse implements SummaryResponse {
  const _SummaryResponse({@JsonKey(name: 'Loving') final  List<SummaryLovingItem>? loving}): _loving = loving;
  factory _SummaryResponse.fromJson(Map<String, dynamic> json) => _$SummaryResponseFromJson(json);

 final  List<SummaryLovingItem>? _loving;
@override@JsonKey(name: 'Loving') List<SummaryLovingItem>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of SummaryResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SummaryResponseCopyWith<_SummaryResponse> get copyWith => __$SummaryResponseCopyWithImpl<_SummaryResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SummaryResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SummaryResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'SummaryResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$SummaryResponseCopyWith<$Res> implements $SummaryResponseCopyWith<$Res> {
  factory _$SummaryResponseCopyWith(_SummaryResponse value, $Res Function(_SummaryResponse) _then) = __$SummaryResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<SummaryLovingItem>? loving
});




}
/// @nodoc
class __$SummaryResponseCopyWithImpl<$Res>
    implements _$SummaryResponseCopyWith<$Res> {
  __$SummaryResponseCopyWithImpl(this._self, this._then);

  final _SummaryResponse _self;
  final $Res Function(_SummaryResponse) _then;

/// Create a copy of SummaryResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_SummaryResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<SummaryLovingItem>?,
  ));
}


}


/// @nodoc
mixin _$SummaryLovingItem {

@JsonKey(name: 'Response_Code') List<SummaryCodeItem>? get responseCode;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'ERROR_Code') String? get errorCode;
/// Create a copy of SummaryLovingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SummaryLovingItemCopyWith<SummaryLovingItem> get copyWith => _$SummaryLovingItemCopyWithImpl<SummaryLovingItem>(this as SummaryLovingItem, _$identity);

  /// Serializes this SummaryLovingItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SummaryLovingItem&&const DeepCollectionEquality().equals(other.responseCode, responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(responseCode),result,errorCode);

@override
String toString() {
  return 'SummaryLovingItem(responseCode: $responseCode, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $SummaryLovingItemCopyWith<$Res>  {
  factory $SummaryLovingItemCopyWith(SummaryLovingItem value, $Res Function(SummaryLovingItem) _then) = _$SummaryLovingItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response_Code') List<SummaryCodeItem>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class _$SummaryLovingItemCopyWithImpl<$Res>
    implements $SummaryLovingItemCopyWith<$Res> {
  _$SummaryLovingItemCopyWithImpl(this._self, this._then);

  final SummaryLovingItem _self;
  final $Res Function(SummaryLovingItem) _then;

/// Create a copy of SummaryLovingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_self.copyWith(
responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<SummaryCodeItem>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SummaryLovingItem].
extension SummaryLovingItemPatterns on SummaryLovingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SummaryLovingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SummaryLovingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SummaryLovingItem value)  $default,){
final _that = this;
switch (_that) {
case _SummaryLovingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SummaryLovingItem value)?  $default,){
final _that = this;
switch (_that) {
case _SummaryLovingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<SummaryCodeItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SummaryLovingItem() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<SummaryCodeItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _SummaryLovingItem():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response_Code')  List<SummaryCodeItem>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _SummaryLovingItem() when $default != null:
return $default(_that.responseCode,_that.result,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _SummaryLovingItem implements SummaryLovingItem {
  const _SummaryLovingItem({@JsonKey(name: 'Response_Code') final  List<SummaryCodeItem>? responseCode, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'ERROR_Code') this.errorCode}): _responseCode = responseCode;
  factory _SummaryLovingItem.fromJson(Map<String, dynamic> json) => _$SummaryLovingItemFromJson(json);

 final  List<SummaryCodeItem>? _responseCode;
@override@JsonKey(name: 'Response_Code') List<SummaryCodeItem>? get responseCode {
  final value = _responseCode;
  if (value == null) return null;
  if (_responseCode is EqualUnmodifiableListView) return _responseCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;

/// Create a copy of SummaryLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SummaryLovingItemCopyWith<_SummaryLovingItem> get copyWith => __$SummaryLovingItemCopyWithImpl<_SummaryLovingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SummaryLovingItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SummaryLovingItem&&const DeepCollectionEquality().equals(other._responseCode, _responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_responseCode),result,errorCode);

@override
String toString() {
  return 'SummaryLovingItem(responseCode: $responseCode, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$SummaryLovingItemCopyWith<$Res> implements $SummaryLovingItemCopyWith<$Res> {
  factory _$SummaryLovingItemCopyWith(_SummaryLovingItem value, $Res Function(_SummaryLovingItem) _then) = __$SummaryLovingItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response_Code') List<SummaryCodeItem>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class __$SummaryLovingItemCopyWithImpl<$Res>
    implements _$SummaryLovingItemCopyWith<$Res> {
  __$SummaryLovingItemCopyWithImpl(this._self, this._then);

  final _SummaryLovingItem _self;
  final $Res Function(_SummaryLovingItem) _then;

/// Create a copy of SummaryLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_SummaryLovingItem(
responseCode: freezed == responseCode ? _self._responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<SummaryCodeItem>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SummaryCodeItem {

@JsonKey(name: 'Samples') String? get samples;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'Amount') String? get amount;@JsonKey(name: 'Result') String? get result;
/// Create a copy of SummaryCodeItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SummaryCodeItemCopyWith<SummaryCodeItem> get copyWith => _$SummaryCodeItemCopyWithImpl<SummaryCodeItem>(this as SummaryCodeItem, _$identity);

  /// Serializes this SummaryCodeItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SummaryCodeItem&&(identical(other.samples, samples) || other.samples == samples)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,samples,qty,amount,result);

@override
String toString() {
  return 'SummaryCodeItem(samples: $samples, qty: $qty, amount: $amount, result: $result)';
}


}

/// @nodoc
abstract mixin class $SummaryCodeItemCopyWith<$Res>  {
  factory $SummaryCodeItemCopyWith(SummaryCodeItem value, $Res Function(SummaryCodeItem) _then) = _$SummaryCodeItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Samples') String? samples,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$SummaryCodeItemCopyWithImpl<$Res>
    implements $SummaryCodeItemCopyWith<$Res> {
  _$SummaryCodeItemCopyWithImpl(this._self, this._then);

  final SummaryCodeItem _self;
  final $Res Function(SummaryCodeItem) _then;

/// Create a copy of SummaryCodeItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? samples = freezed,Object? qty = freezed,Object? amount = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
samples: freezed == samples ? _self.samples : samples // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SummaryCodeItem].
extension SummaryCodeItemPatterns on SummaryCodeItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SummaryCodeItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SummaryCodeItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SummaryCodeItem value)  $default,){
final _that = this;
switch (_that) {
case _SummaryCodeItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SummaryCodeItem value)?  $default,){
final _that = this;
switch (_that) {
case _SummaryCodeItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Samples')  String? samples, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SummaryCodeItem() when $default != null:
return $default(_that.samples,_that.qty,_that.amount,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Samples')  String? samples, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _SummaryCodeItem():
return $default(_that.samples,_that.qty,_that.amount,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Samples')  String? samples, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _SummaryCodeItem() when $default != null:
return $default(_that.samples,_that.qty,_that.amount,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _SummaryCodeItem implements SummaryCodeItem {
  const _SummaryCodeItem({@JsonKey(name: 'Samples') this.samples, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'Amount') this.amount, @JsonKey(name: 'Result') this.result});
  factory _SummaryCodeItem.fromJson(Map<String, dynamic> json) => _$SummaryCodeItemFromJson(json);

@override@JsonKey(name: 'Samples') final  String? samples;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'Amount') final  String? amount;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of SummaryCodeItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SummaryCodeItemCopyWith<_SummaryCodeItem> get copyWith => __$SummaryCodeItemCopyWithImpl<_SummaryCodeItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SummaryCodeItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SummaryCodeItem&&(identical(other.samples, samples) || other.samples == samples)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,samples,qty,amount,result);

@override
String toString() {
  return 'SummaryCodeItem(samples: $samples, qty: $qty, amount: $amount, result: $result)';
}


}

/// @nodoc
abstract mixin class _$SummaryCodeItemCopyWith<$Res> implements $SummaryCodeItemCopyWith<$Res> {
  factory _$SummaryCodeItemCopyWith(_SummaryCodeItem value, $Res Function(_SummaryCodeItem) _then) = __$SummaryCodeItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Samples') String? samples,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$SummaryCodeItemCopyWithImpl<$Res>
    implements _$SummaryCodeItemCopyWith<$Res> {
  __$SummaryCodeItemCopyWithImpl(this._self, this._then);

  final _SummaryCodeItem _self;
  final $Res Function(_SummaryCodeItem) _then;

/// Create a copy of SummaryCodeItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? samples = freezed,Object? qty = freezed,Object? amount = freezed,Object? result = freezed,}) {
  return _then(_SummaryCodeItem(
samples: freezed == samples ? _self.samples : samples // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
