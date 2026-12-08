// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LocationResponseData {

@JsonKey(name: 'Loving') List<LovingItem> get loving;
/// Create a copy of LocationResponseData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationResponseDataCopyWith<LocationResponseData> get copyWith => _$LocationResponseDataCopyWithImpl<LocationResponseData>(this as LocationResponseData, _$identity);

  /// Serializes this LocationResponseData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationResponseData&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'LocationResponseData(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $LocationResponseDataCopyWith<$Res>  {
  factory $LocationResponseDataCopyWith(LocationResponseData value, $Res Function(LocationResponseData) _then) = _$LocationResponseDataCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<LovingItem> loving
});




}
/// @nodoc
class _$LocationResponseDataCopyWithImpl<$Res>
    implements $LocationResponseDataCopyWith<$Res> {
  _$LocationResponseDataCopyWithImpl(this._self, this._then);

  final LocationResponseData _self;
  final $Res Function(LocationResponseData) _then;

/// Create a copy of LocationResponseData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = null,}) {
  return _then(_self.copyWith(
loving: null == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<LovingItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationResponseData].
extension LocationResponseDataPatterns on LocationResponseData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationResponseData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationResponseData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationResponseData value)  $default,){
final _that = this;
switch (_that) {
case _LocationResponseData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationResponseData value)?  $default,){
final _that = this;
switch (_that) {
case _LocationResponseData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<LovingItem> loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationResponseData() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<LovingItem> loving)  $default,) {final _that = this;
switch (_that) {
case _LocationResponseData():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<LovingItem> loving)?  $default,) {final _that = this;
switch (_that) {
case _LocationResponseData() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _LocationResponseData implements LocationResponseData {
  const _LocationResponseData({@JsonKey(name: 'Loving') final  List<LovingItem> loving = const []}): _loving = loving;
  factory _LocationResponseData.fromJson(Map<String, dynamic> json) => _$LocationResponseDataFromJson(json);

 final  List<LovingItem> _loving;
@override@JsonKey(name: 'Loving') List<LovingItem> get loving {
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_loving);
}


/// Create a copy of LocationResponseData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationResponseDataCopyWith<_LocationResponseData> get copyWith => __$LocationResponseDataCopyWithImpl<_LocationResponseData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationResponseDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationResponseData&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'LocationResponseData(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$LocationResponseDataCopyWith<$Res> implements $LocationResponseDataCopyWith<$Res> {
  factory _$LocationResponseDataCopyWith(_LocationResponseData value, $Res Function(_LocationResponseData) _then) = __$LocationResponseDataCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<LovingItem> loving
});




}
/// @nodoc
class __$LocationResponseDataCopyWithImpl<$Res>
    implements _$LocationResponseDataCopyWith<$Res> {
  __$LocationResponseDataCopyWithImpl(this._self, this._then);

  final _LocationResponseData _self;
  final $Res Function(_LocationResponseData) _then;

/// Create a copy of LocationResponseData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = null,}) {
  return _then(_LocationResponseData(
loving: null == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<LovingItem>,
  ));
}


}


/// @nodoc
mixin _$LovingItem {

@JsonKey(name: 'Location_Name') String? get locationName;@JsonKey(name: 'code') String? get code;@JsonKey(name: 'Result') String? get result;
/// Create a copy of LovingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LovingItemCopyWith<LovingItem> get copyWith => _$LovingItemCopyWithImpl<LovingItem>(this as LovingItem, _$identity);

  /// Serializes this LovingItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LovingItem&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.code, code) || other.code == code)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,locationName,code,result);

@override
String toString() {
  return 'LovingItem(locationName: $locationName, code: $code, result: $result)';
}


}

/// @nodoc
abstract mixin class $LovingItemCopyWith<$Res>  {
  factory $LovingItemCopyWith(LovingItem value, $Res Function(LovingItem) _then) = _$LovingItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Location_Name') String? locationName,@JsonKey(name: 'code') String? code,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$LovingItemCopyWithImpl<$Res>
    implements $LovingItemCopyWith<$Res> {
  _$LovingItemCopyWithImpl(this._self, this._then);

  final LovingItem _self;
  final $Res Function(LovingItem) _then;

/// Create a copy of LovingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locationName = freezed,Object? code = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LovingItem].
extension LovingItemPatterns on LovingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LovingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LovingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LovingItem value)  $default,){
final _that = this;
switch (_that) {
case _LovingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LovingItem value)?  $default,){
final _that = this;
switch (_that) {
case _LovingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Location_Name')  String? locationName, @JsonKey(name: 'code')  String? code, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LovingItem() when $default != null:
return $default(_that.locationName,_that.code,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Location_Name')  String? locationName, @JsonKey(name: 'code')  String? code, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _LovingItem():
return $default(_that.locationName,_that.code,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Location_Name')  String? locationName, @JsonKey(name: 'code')  String? code, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _LovingItem() when $default != null:
return $default(_that.locationName,_that.code,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _LovingItem implements LovingItem {
  const _LovingItem({@JsonKey(name: 'Location_Name') this.locationName, @JsonKey(name: 'code') this.code, @JsonKey(name: 'Result') this.result});
  factory _LovingItem.fromJson(Map<String, dynamic> json) => _$LovingItemFromJson(json);

@override@JsonKey(name: 'Location_Name') final  String? locationName;
@override@JsonKey(name: 'code') final  String? code;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of LovingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LovingItemCopyWith<_LovingItem> get copyWith => __$LovingItemCopyWithImpl<_LovingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LovingItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LovingItem&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.code, code) || other.code == code)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,locationName,code,result);

@override
String toString() {
  return 'LovingItem(locationName: $locationName, code: $code, result: $result)';
}


}

/// @nodoc
abstract mixin class _$LovingItemCopyWith<$Res> implements $LovingItemCopyWith<$Res> {
  factory _$LovingItemCopyWith(_LovingItem value, $Res Function(_LovingItem) _then) = __$LovingItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Location_Name') String? locationName,@JsonKey(name: 'code') String? code,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$LovingItemCopyWithImpl<$Res>
    implements _$LovingItemCopyWith<$Res> {
  __$LovingItemCopyWithImpl(this._self, this._then);

  final _LovingItem _self;
  final $Res Function(_LovingItem) _then;

/// Create a copy of LovingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locationName = freezed,Object? code = freezed,Object? result = freezed,}) {
  return _then(_LovingItem(
locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
