// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dbt_photo_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImageSuccessResponse {

@JsonKey(name: 'result') String? get result;@JsonKey(name: 'data') List<ImageResponseDataItem>? get data;
/// Create a copy of ImageSuccessResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageSuccessResponseCopyWith<ImageSuccessResponse> get copyWith => _$ImageSuccessResponseCopyWithImpl<ImageSuccessResponse>(this as ImageSuccessResponse, _$identity);

  /// Serializes this ImageSuccessResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageSuccessResponse&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ImageSuccessResponse(result: $result, data: $data)';
}


}

/// @nodoc
abstract mixin class $ImageSuccessResponseCopyWith<$Res>  {
  factory $ImageSuccessResponseCopyWith(ImageSuccessResponse value, $Res Function(ImageSuccessResponse) _then) = _$ImageSuccessResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'result') String? result,@JsonKey(name: 'data') List<ImageResponseDataItem>? data
});




}
/// @nodoc
class _$ImageSuccessResponseCopyWithImpl<$Res>
    implements $ImageSuccessResponseCopyWith<$Res> {
  _$ImageSuccessResponseCopyWithImpl(this._self, this._then);

  final ImageSuccessResponse _self;
  final $Res Function(ImageSuccessResponse) _then;

/// Create a copy of ImageSuccessResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? data = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<ImageResponseDataItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageSuccessResponse].
extension ImageSuccessResponsePatterns on ImageSuccessResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageSuccessResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageSuccessResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageSuccessResponse value)  $default,){
final _that = this;
switch (_that) {
case _ImageSuccessResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageSuccessResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ImageSuccessResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'result')  String? result, @JsonKey(name: 'data')  List<ImageResponseDataItem>? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageSuccessResponse() when $default != null:
return $default(_that.result,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'result')  String? result, @JsonKey(name: 'data')  List<ImageResponseDataItem>? data)  $default,) {final _that = this;
switch (_that) {
case _ImageSuccessResponse():
return $default(_that.result,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'result')  String? result, @JsonKey(name: 'data')  List<ImageResponseDataItem>? data)?  $default,) {final _that = this;
switch (_that) {
case _ImageSuccessResponse() when $default != null:
return $default(_that.result,_that.data);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ImageSuccessResponse implements ImageSuccessResponse {
  const _ImageSuccessResponse({@JsonKey(name: 'result') this.result, @JsonKey(name: 'data') final  List<ImageResponseDataItem>? data}): _data = data;
  factory _ImageSuccessResponse.fromJson(Map<String, dynamic> json) => _$ImageSuccessResponseFromJson(json);

@override@JsonKey(name: 'result') final  String? result;
 final  List<ImageResponseDataItem>? _data;
@override@JsonKey(name: 'data') List<ImageResponseDataItem>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ImageSuccessResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageSuccessResponseCopyWith<_ImageSuccessResponse> get copyWith => __$ImageSuccessResponseCopyWithImpl<_ImageSuccessResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageSuccessResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageSuccessResponse&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'ImageSuccessResponse(result: $result, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ImageSuccessResponseCopyWith<$Res> implements $ImageSuccessResponseCopyWith<$Res> {
  factory _$ImageSuccessResponseCopyWith(_ImageSuccessResponse value, $Res Function(_ImageSuccessResponse) _then) = __$ImageSuccessResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'result') String? result,@JsonKey(name: 'data') List<ImageResponseDataItem>? data
});




}
/// @nodoc
class __$ImageSuccessResponseCopyWithImpl<$Res>
    implements _$ImageSuccessResponseCopyWith<$Res> {
  __$ImageSuccessResponseCopyWithImpl(this._self, this._then);

  final _ImageSuccessResponse _self;
  final $Res Function(_ImageSuccessResponse) _then;

/// Create a copy of ImageSuccessResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? data = freezed,}) {
  return _then(_ImageSuccessResponse(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<ImageResponseDataItem>?,
  ));
}


}


/// @nodoc
mixin _$ImageResponseDataItem {

@JsonKey(name: 'Message') String? get message;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ImageResponseDataItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageResponseDataItemCopyWith<ImageResponseDataItem> get copyWith => _$ImageResponseDataItemCopyWithImpl<ImageResponseDataItem>(this as ImageResponseDataItem, _$identity);

  /// Serializes this ImageResponseDataItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageResponseDataItem&&(identical(other.message, message) || other.message == message)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,result);

@override
String toString() {
  return 'ImageResponseDataItem(message: $message, result: $result)';
}


}

/// @nodoc
abstract mixin class $ImageResponseDataItemCopyWith<$Res>  {
  factory $ImageResponseDataItemCopyWith(ImageResponseDataItem value, $Res Function(ImageResponseDataItem) _then) = _$ImageResponseDataItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Message') String? message,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ImageResponseDataItemCopyWithImpl<$Res>
    implements $ImageResponseDataItemCopyWith<$Res> {
  _$ImageResponseDataItemCopyWithImpl(this._self, this._then);

  final ImageResponseDataItem _self;
  final $Res Function(ImageResponseDataItem) _then;

/// Create a copy of ImageResponseDataItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageResponseDataItem].
extension ImageResponseDataItemPatterns on ImageResponseDataItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageResponseDataItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageResponseDataItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageResponseDataItem value)  $default,){
final _that = this;
switch (_that) {
case _ImageResponseDataItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageResponseDataItem value)?  $default,){
final _that = this;
switch (_that) {
case _ImageResponseDataItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Message')  String? message, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageResponseDataItem() when $default != null:
return $default(_that.message,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Message')  String? message, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ImageResponseDataItem():
return $default(_that.message,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Message')  String? message, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ImageResponseDataItem() when $default != null:
return $default(_that.message,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ImageResponseDataItem implements ImageResponseDataItem {
  const _ImageResponseDataItem({@JsonKey(name: 'Message') this.message, @JsonKey(name: 'Result') this.result});
  factory _ImageResponseDataItem.fromJson(Map<String, dynamic> json) => _$ImageResponseDataItemFromJson(json);

@override@JsonKey(name: 'Message') final  String? message;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ImageResponseDataItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageResponseDataItemCopyWith<_ImageResponseDataItem> get copyWith => __$ImageResponseDataItemCopyWithImpl<_ImageResponseDataItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageResponseDataItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageResponseDataItem&&(identical(other.message, message) || other.message == message)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,result);

@override
String toString() {
  return 'ImageResponseDataItem(message: $message, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ImageResponseDataItemCopyWith<$Res> implements $ImageResponseDataItemCopyWith<$Res> {
  factory _$ImageResponseDataItemCopyWith(_ImageResponseDataItem value, $Res Function(_ImageResponseDataItem) _then) = __$ImageResponseDataItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Message') String? message,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ImageResponseDataItemCopyWithImpl<$Res>
    implements _$ImageResponseDataItemCopyWith<$Res> {
  __$ImageResponseDataItemCopyWithImpl(this._self, this._then);

  final _ImageResponseDataItem _self;
  final $Res Function(_ImageResponseDataItem) _then;

/// Create a copy of ImageResponseDataItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = freezed,Object? result = freezed,}) {
  return _then(_ImageResponseDataItem(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PostImageResponse {

@JsonKey(name: 'Loving') List<PostImageLovingItem>? get loving;
/// Create a copy of PostImageResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostImageResponseCopyWith<PostImageResponse> get copyWith => _$PostImageResponseCopyWithImpl<PostImageResponse>(this as PostImageResponse, _$identity);

  /// Serializes this PostImageResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostImageResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'PostImageResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $PostImageResponseCopyWith<$Res>  {
  factory $PostImageResponseCopyWith(PostImageResponse value, $Res Function(PostImageResponse) _then) = _$PostImageResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<PostImageLovingItem>? loving
});




}
/// @nodoc
class _$PostImageResponseCopyWithImpl<$Res>
    implements $PostImageResponseCopyWith<$Res> {
  _$PostImageResponseCopyWithImpl(this._self, this._then);

  final PostImageResponse _self;
  final $Res Function(PostImageResponse) _then;

/// Create a copy of PostImageResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<PostImageLovingItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [PostImageResponse].
extension PostImageResponsePatterns on PostImageResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostImageResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostImageResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostImageResponse value)  $default,){
final _that = this;
switch (_that) {
case _PostImageResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostImageResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PostImageResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<PostImageLovingItem>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostImageResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<PostImageLovingItem>? loving)  $default,) {final _that = this;
switch (_that) {
case _PostImageResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<PostImageLovingItem>? loving)?  $default,) {final _that = this;
switch (_that) {
case _PostImageResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _PostImageResponse implements PostImageResponse {
  const _PostImageResponse({@JsonKey(name: 'Loving') final  List<PostImageLovingItem>? loving}): _loving = loving;
  factory _PostImageResponse.fromJson(Map<String, dynamic> json) => _$PostImageResponseFromJson(json);

 final  List<PostImageLovingItem>? _loving;
@override@JsonKey(name: 'Loving') List<PostImageLovingItem>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of PostImageResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostImageResponseCopyWith<_PostImageResponse> get copyWith => __$PostImageResponseCopyWithImpl<_PostImageResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PostImageResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostImageResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'PostImageResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$PostImageResponseCopyWith<$Res> implements $PostImageResponseCopyWith<$Res> {
  factory _$PostImageResponseCopyWith(_PostImageResponse value, $Res Function(_PostImageResponse) _then) = __$PostImageResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<PostImageLovingItem>? loving
});




}
/// @nodoc
class __$PostImageResponseCopyWithImpl<$Res>
    implements _$PostImageResponseCopyWith<$Res> {
  __$PostImageResponseCopyWithImpl(this._self, this._then);

  final _PostImageResponse _self;
  final $Res Function(_PostImageResponse) _then;

/// Create a copy of PostImageResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_PostImageResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<PostImageLovingItem>?,
  ));
}


}


/// @nodoc
mixin _$PostImageLovingItem {

@JsonKey(name: 'Error_Msg') String? get errorMsg;@JsonKey(name: 'Result') String? get result;
/// Create a copy of PostImageLovingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostImageLovingItemCopyWith<PostImageLovingItem> get copyWith => _$PostImageLovingItemCopyWithImpl<PostImageLovingItem>(this as PostImageLovingItem, _$identity);

  /// Serializes this PostImageLovingItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostImageLovingItem&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,errorMsg,result);

@override
String toString() {
  return 'PostImageLovingItem(errorMsg: $errorMsg, result: $result)';
}


}

/// @nodoc
abstract mixin class $PostImageLovingItemCopyWith<$Res>  {
  factory $PostImageLovingItemCopyWith(PostImageLovingItem value, $Res Function(PostImageLovingItem) _then) = _$PostImageLovingItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Error_Msg') String? errorMsg,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$PostImageLovingItemCopyWithImpl<$Res>
    implements $PostImageLovingItemCopyWith<$Res> {
  _$PostImageLovingItemCopyWithImpl(this._self, this._then);

  final PostImageLovingItem _self;
  final $Res Function(PostImageLovingItem) _then;

/// Create a copy of PostImageLovingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? errorMsg = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PostImageLovingItem].
extension PostImageLovingItemPatterns on PostImageLovingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostImageLovingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostImageLovingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostImageLovingItem value)  $default,){
final _that = this;
switch (_that) {
case _PostImageLovingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostImageLovingItem value)?  $default,){
final _that = this;
switch (_that) {
case _PostImageLovingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Error_Msg')  String? errorMsg, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostImageLovingItem() when $default != null:
return $default(_that.errorMsg,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Error_Msg')  String? errorMsg, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _PostImageLovingItem():
return $default(_that.errorMsg,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Error_Msg')  String? errorMsg, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _PostImageLovingItem() when $default != null:
return $default(_that.errorMsg,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _PostImageLovingItem implements PostImageLovingItem {
  const _PostImageLovingItem({@JsonKey(name: 'Error_Msg') this.errorMsg, @JsonKey(name: 'Result') this.result});
  factory _PostImageLovingItem.fromJson(Map<String, dynamic> json) => _$PostImageLovingItemFromJson(json);

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of PostImageLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostImageLovingItemCopyWith<_PostImageLovingItem> get copyWith => __$PostImageLovingItemCopyWithImpl<_PostImageLovingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PostImageLovingItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostImageLovingItem&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,errorMsg,result);

@override
String toString() {
  return 'PostImageLovingItem(errorMsg: $errorMsg, result: $result)';
}


}

/// @nodoc
abstract mixin class _$PostImageLovingItemCopyWith<$Res> implements $PostImageLovingItemCopyWith<$Res> {
  factory _$PostImageLovingItemCopyWith(_PostImageLovingItem value, $Res Function(_PostImageLovingItem) _then) = __$PostImageLovingItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Error_Msg') String? errorMsg,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$PostImageLovingItemCopyWithImpl<$Res>
    implements _$PostImageLovingItemCopyWith<$Res> {
  __$PostImageLovingItemCopyWithImpl(this._self, this._then);

  final _PostImageLovingItem _self;
  final $Res Function(_PostImageLovingItem) _then;

/// Create a copy of PostImageLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? errorMsg = freezed,Object? result = freezed,}) {
  return _then(_PostImageLovingItem(
errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
