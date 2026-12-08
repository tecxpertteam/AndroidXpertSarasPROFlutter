// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'common_api_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommonApiResponse {

@JsonKey(name: 'GetFixedParameter') List<GetFixedParameterItem>? get getFixedParameter;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of CommonApiResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommonApiResponseCopyWith<CommonApiResponse> get copyWith => _$CommonApiResponseCopyWithImpl<CommonApiResponse>(this as CommonApiResponse, _$identity);

  /// Serializes this CommonApiResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommonApiResponse&&const DeepCollectionEquality().equals(other.getFixedParameter, getFixedParameter)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(getFixedParameter),errorMsg);

@override
String toString() {
  return 'CommonApiResponse(getFixedParameter: $getFixedParameter, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $CommonApiResponseCopyWith<$Res>  {
  factory $CommonApiResponseCopyWith(CommonApiResponse value, $Res Function(CommonApiResponse) _then) = _$CommonApiResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetFixedParameter') List<GetFixedParameterItem>? getFixedParameter,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$CommonApiResponseCopyWithImpl<$Res>
    implements $CommonApiResponseCopyWith<$Res> {
  _$CommonApiResponseCopyWithImpl(this._self, this._then);

  final CommonApiResponse _self;
  final $Res Function(CommonApiResponse) _then;

/// Create a copy of CommonApiResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? getFixedParameter = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
getFixedParameter: freezed == getFixedParameter ? _self.getFixedParameter : getFixedParameter // ignore: cast_nullable_to_non_nullable
as List<GetFixedParameterItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommonApiResponse].
extension CommonApiResponsePatterns on CommonApiResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommonApiResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommonApiResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommonApiResponse value)  $default,){
final _that = this;
switch (_that) {
case _CommonApiResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommonApiResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CommonApiResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetFixedParameter')  List<GetFixedParameterItem>? getFixedParameter, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommonApiResponse() when $default != null:
return $default(_that.getFixedParameter,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetFixedParameter')  List<GetFixedParameterItem>? getFixedParameter, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _CommonApiResponse():
return $default(_that.getFixedParameter,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetFixedParameter')  List<GetFixedParameterItem>? getFixedParameter, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _CommonApiResponse() when $default != null:
return $default(_that.getFixedParameter,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _CommonApiResponse implements CommonApiResponse {
  const _CommonApiResponse({@JsonKey(name: 'GetFixedParameter') final  List<GetFixedParameterItem>? getFixedParameter, @JsonKey(name: 'Error_Msg') this.errorMsg}): _getFixedParameter = getFixedParameter;
  factory _CommonApiResponse.fromJson(Map<String, dynamic> json) => _$CommonApiResponseFromJson(json);

 final  List<GetFixedParameterItem>? _getFixedParameter;
@override@JsonKey(name: 'GetFixedParameter') List<GetFixedParameterItem>? get getFixedParameter {
  final value = _getFixedParameter;
  if (value == null) return null;
  if (_getFixedParameter is EqualUnmodifiableListView) return _getFixedParameter;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of CommonApiResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommonApiResponseCopyWith<_CommonApiResponse> get copyWith => __$CommonApiResponseCopyWithImpl<_CommonApiResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommonApiResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommonApiResponse&&const DeepCollectionEquality().equals(other._getFixedParameter, _getFixedParameter)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_getFixedParameter),errorMsg);

@override
String toString() {
  return 'CommonApiResponse(getFixedParameter: $getFixedParameter, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$CommonApiResponseCopyWith<$Res> implements $CommonApiResponseCopyWith<$Res> {
  factory _$CommonApiResponseCopyWith(_CommonApiResponse value, $Res Function(_CommonApiResponse) _then) = __$CommonApiResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetFixedParameter') List<GetFixedParameterItem>? getFixedParameter,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$CommonApiResponseCopyWithImpl<$Res>
    implements _$CommonApiResponseCopyWith<$Res> {
  __$CommonApiResponseCopyWithImpl(this._self, this._then);

  final _CommonApiResponse _self;
  final $Res Function(_CommonApiResponse) _then;

/// Create a copy of CommonApiResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? getFixedParameter = freezed,Object? errorMsg = freezed,}) {
  return _then(_CommonApiResponse(
getFixedParameter: freezed == getFixedParameter ? _self._getFixedParameter : getFixedParameter // ignore: cast_nullable_to_non_nullable
as List<GetFixedParameterItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$GetFixedParameterItem {

@JsonKey(name: 'Description') String? get description;@JsonKey(name: 'Specification') String? get specification;@JsonKey(name: 'Result') String? get result;
/// Create a copy of GetFixedParameterItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetFixedParameterItemCopyWith<GetFixedParameterItem> get copyWith => _$GetFixedParameterItemCopyWithImpl<GetFixedParameterItem>(this as GetFixedParameterItem, _$identity);

  /// Serializes this GetFixedParameterItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetFixedParameterItem&&(identical(other.description, description) || other.description == description)&&(identical(other.specification, specification) || other.specification == specification)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,description,specification,result);

@override
String toString() {
  return 'GetFixedParameterItem(description: $description, specification: $specification, result: $result)';
}


}

/// @nodoc
abstract mixin class $GetFixedParameterItemCopyWith<$Res>  {
  factory $GetFixedParameterItemCopyWith(GetFixedParameterItem value, $Res Function(GetFixedParameterItem) _then) = _$GetFixedParameterItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Specification') String? specification,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$GetFixedParameterItemCopyWithImpl<$Res>
    implements $GetFixedParameterItemCopyWith<$Res> {
  _$GetFixedParameterItemCopyWithImpl(this._self, this._then);

  final GetFixedParameterItem _self;
  final $Res Function(GetFixedParameterItem) _then;

/// Create a copy of GetFixedParameterItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? description = freezed,Object? specification = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,specification: freezed == specification ? _self.specification : specification // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GetFixedParameterItem].
extension GetFixedParameterItemPatterns on GetFixedParameterItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetFixedParameterItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetFixedParameterItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetFixedParameterItem value)  $default,){
final _that = this;
switch (_that) {
case _GetFixedParameterItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetFixedParameterItem value)?  $default,){
final _that = this;
switch (_that) {
case _GetFixedParameterItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Specification')  String? specification, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetFixedParameterItem() when $default != null:
return $default(_that.description,_that.specification,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Specification')  String? specification, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _GetFixedParameterItem():
return $default(_that.description,_that.specification,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Specification')  String? specification, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _GetFixedParameterItem() when $default != null:
return $default(_that.description,_that.specification,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _GetFixedParameterItem implements GetFixedParameterItem {
  const _GetFixedParameterItem({@JsonKey(name: 'Description') this.description, @JsonKey(name: 'Specification') this.specification, @JsonKey(name: 'Result') this.result});
  factory _GetFixedParameterItem.fromJson(Map<String, dynamic> json) => _$GetFixedParameterItemFromJson(json);

@override@JsonKey(name: 'Description') final  String? description;
@override@JsonKey(name: 'Specification') final  String? specification;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of GetFixedParameterItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetFixedParameterItemCopyWith<_GetFixedParameterItem> get copyWith => __$GetFixedParameterItemCopyWithImpl<_GetFixedParameterItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetFixedParameterItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetFixedParameterItem&&(identical(other.description, description) || other.description == description)&&(identical(other.specification, specification) || other.specification == specification)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,description,specification,result);

@override
String toString() {
  return 'GetFixedParameterItem(description: $description, specification: $specification, result: $result)';
}


}

/// @nodoc
abstract mixin class _$GetFixedParameterItemCopyWith<$Res> implements $GetFixedParameterItemCopyWith<$Res> {
  factory _$GetFixedParameterItemCopyWith(_GetFixedParameterItem value, $Res Function(_GetFixedParameterItem) _then) = __$GetFixedParameterItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Specification') String? specification,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$GetFixedParameterItemCopyWithImpl<$Res>
    implements _$GetFixedParameterItemCopyWith<$Res> {
  __$GetFixedParameterItemCopyWithImpl(this._self, this._then);

  final _GetFixedParameterItem _self;
  final $Res Function(_GetFixedParameterItem) _then;

/// Create a copy of GetFixedParameterItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? description = freezed,Object? specification = freezed,Object? result = freezed,}) {
  return _then(_GetFixedParameterItem(
description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,specification: freezed == specification ? _self.specification : specification // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
