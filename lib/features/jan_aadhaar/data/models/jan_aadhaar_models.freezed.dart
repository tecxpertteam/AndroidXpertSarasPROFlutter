// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'jan_aadhaar_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JanMemberListResponse {

@JsonKey(name: 'response') JanMemberListBody? get response;
/// Create a copy of JanMemberListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JanMemberListResponseCopyWith<JanMemberListResponse> get copyWith => _$JanMemberListResponseCopyWithImpl<JanMemberListResponse>(this as JanMemberListResponse, _$identity);

  /// Serializes this JanMemberListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JanMemberListResponse&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'JanMemberListResponse(response: $response)';
}


}

/// @nodoc
abstract mixin class $JanMemberListResponseCopyWith<$Res>  {
  factory $JanMemberListResponseCopyWith(JanMemberListResponse value, $Res Function(JanMemberListResponse) _then) = _$JanMemberListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'response') JanMemberListBody? response
});


$JanMemberListBodyCopyWith<$Res>? get response;

}
/// @nodoc
class _$JanMemberListResponseCopyWithImpl<$Res>
    implements $JanMemberListResponseCopyWith<$Res> {
  _$JanMemberListResponseCopyWithImpl(this._self, this._then);

  final JanMemberListResponse _self;
  final $Res Function(JanMemberListResponse) _then;

/// Create a copy of JanMemberListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as JanMemberListBody?,
  ));
}
/// Create a copy of JanMemberListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JanMemberListBodyCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $JanMemberListBodyCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [JanMemberListResponse].
extension JanMemberListResponsePatterns on JanMemberListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JanMemberListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JanMemberListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JanMemberListResponse value)  $default,){
final _that = this;
switch (_that) {
case _JanMemberListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JanMemberListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _JanMemberListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'response')  JanMemberListBody? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JanMemberListResponse() when $default != null:
return $default(_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'response')  JanMemberListBody? response)  $default,) {final _that = this;
switch (_that) {
case _JanMemberListResponse():
return $default(_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'response')  JanMemberListBody? response)?  $default,) {final _that = this;
switch (_that) {
case _JanMemberListResponse() when $default != null:
return $default(_that.response);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _JanMemberListResponse implements JanMemberListResponse {
  const _JanMemberListResponse({@JsonKey(name: 'response') this.response});
  factory _JanMemberListResponse.fromJson(Map<String, dynamic> json) => _$JanMemberListResponseFromJson(json);

@override@JsonKey(name: 'response') final  JanMemberListBody? response;

/// Create a copy of JanMemberListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JanMemberListResponseCopyWith<_JanMemberListResponse> get copyWith => __$JanMemberListResponseCopyWithImpl<_JanMemberListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JanMemberListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JanMemberListResponse&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'JanMemberListResponse(response: $response)';
}


}

/// @nodoc
abstract mixin class _$JanMemberListResponseCopyWith<$Res> implements $JanMemberListResponseCopyWith<$Res> {
  factory _$JanMemberListResponseCopyWith(_JanMemberListResponse value, $Res Function(_JanMemberListResponse) _then) = __$JanMemberListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'response') JanMemberListBody? response
});


@override $JanMemberListBodyCopyWith<$Res>? get response;

}
/// @nodoc
class __$JanMemberListResponseCopyWithImpl<$Res>
    implements _$JanMemberListResponseCopyWith<$Res> {
  __$JanMemberListResponseCopyWithImpl(this._self, this._then);

  final _JanMemberListResponse _self;
  final $Res Function(_JanMemberListResponse) _then;

/// Create a copy of JanMemberListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,}) {
  return _then(_JanMemberListResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as JanMemberListBody?,
  ));
}

/// Create a copy of JanMemberListResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JanMemberListBodyCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $JanMemberListBodyCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// @nodoc
mixin _$JanMemberListBody {

@JsonKey(name: 'data') List<JanMemberItem>? get data;@JsonKey(name: 'message') String? get message;@JsonKey(name: 'transactionId') String? get transactionId;@JsonKey(name: 'tid') String? get tid;@JsonKey(name: 'status') String? get status;
/// Create a copy of JanMemberListBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JanMemberListBodyCopyWith<JanMemberListBody> get copyWith => _$JanMemberListBodyCopyWithImpl<JanMemberListBody>(this as JanMemberListBody, _$identity);

  /// Serializes this JanMemberListBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JanMemberListBody&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.message, message) || other.message == message)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.tid, tid) || other.tid == tid)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),message,transactionId,tid,status);

@override
String toString() {
  return 'JanMemberListBody(data: $data, message: $message, transactionId: $transactionId, tid: $tid, status: $status)';
}


}

/// @nodoc
abstract mixin class $JanMemberListBodyCopyWith<$Res>  {
  factory $JanMemberListBodyCopyWith(JanMemberListBody value, $Res Function(JanMemberListBody) _then) = _$JanMemberListBodyCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'data') List<JanMemberItem>? data,@JsonKey(name: 'message') String? message,@JsonKey(name: 'transactionId') String? transactionId,@JsonKey(name: 'tid') String? tid,@JsonKey(name: 'status') String? status
});




}
/// @nodoc
class _$JanMemberListBodyCopyWithImpl<$Res>
    implements $JanMemberListBodyCopyWith<$Res> {
  _$JanMemberListBodyCopyWithImpl(this._self, this._then);

  final JanMemberListBody _self;
  final $Res Function(JanMemberListBody) _then;

/// Create a copy of JanMemberListBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? message = freezed,Object? transactionId = freezed,Object? tid = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<JanMemberItem>?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,tid: freezed == tid ? _self.tid : tid // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [JanMemberListBody].
extension JanMemberListBodyPatterns on JanMemberListBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JanMemberListBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JanMemberListBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JanMemberListBody value)  $default,){
final _that = this;
switch (_that) {
case _JanMemberListBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JanMemberListBody value)?  $default,){
final _that = this;
switch (_that) {
case _JanMemberListBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'data')  List<JanMemberItem>? data, @JsonKey(name: 'message')  String? message, @JsonKey(name: 'transactionId')  String? transactionId, @JsonKey(name: 'tid')  String? tid, @JsonKey(name: 'status')  String? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JanMemberListBody() when $default != null:
return $default(_that.data,_that.message,_that.transactionId,_that.tid,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'data')  List<JanMemberItem>? data, @JsonKey(name: 'message')  String? message, @JsonKey(name: 'transactionId')  String? transactionId, @JsonKey(name: 'tid')  String? tid, @JsonKey(name: 'status')  String? status)  $default,) {final _that = this;
switch (_that) {
case _JanMemberListBody():
return $default(_that.data,_that.message,_that.transactionId,_that.tid,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'data')  List<JanMemberItem>? data, @JsonKey(name: 'message')  String? message, @JsonKey(name: 'transactionId')  String? transactionId, @JsonKey(name: 'tid')  String? tid, @JsonKey(name: 'status')  String? status)?  $default,) {final _that = this;
switch (_that) {
case _JanMemberListBody() when $default != null:
return $default(_that.data,_that.message,_that.transactionId,_that.tid,_that.status);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _JanMemberListBody implements JanMemberListBody {
  const _JanMemberListBody({@JsonKey(name: 'data') final  List<JanMemberItem>? data, @JsonKey(name: 'message') this.message, @JsonKey(name: 'transactionId') this.transactionId, @JsonKey(name: 'tid') this.tid, @JsonKey(name: 'status') this.status}): _data = data;
  factory _JanMemberListBody.fromJson(Map<String, dynamic> json) => _$JanMemberListBodyFromJson(json);

 final  List<JanMemberItem>? _data;
@override@JsonKey(name: 'data') List<JanMemberItem>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'message') final  String? message;
@override@JsonKey(name: 'transactionId') final  String? transactionId;
@override@JsonKey(name: 'tid') final  String? tid;
@override@JsonKey(name: 'status') final  String? status;

/// Create a copy of JanMemberListBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JanMemberListBodyCopyWith<_JanMemberListBody> get copyWith => __$JanMemberListBodyCopyWithImpl<_JanMemberListBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JanMemberListBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JanMemberListBody&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.message, message) || other.message == message)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.tid, tid) || other.tid == tid)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),message,transactionId,tid,status);

@override
String toString() {
  return 'JanMemberListBody(data: $data, message: $message, transactionId: $transactionId, tid: $tid, status: $status)';
}


}

/// @nodoc
abstract mixin class _$JanMemberListBodyCopyWith<$Res> implements $JanMemberListBodyCopyWith<$Res> {
  factory _$JanMemberListBodyCopyWith(_JanMemberListBody value, $Res Function(_JanMemberListBody) _then) = __$JanMemberListBodyCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'data') List<JanMemberItem>? data,@JsonKey(name: 'message') String? message,@JsonKey(name: 'transactionId') String? transactionId,@JsonKey(name: 'tid') String? tid,@JsonKey(name: 'status') String? status
});




}
/// @nodoc
class __$JanMemberListBodyCopyWithImpl<$Res>
    implements _$JanMemberListBodyCopyWith<$Res> {
  __$JanMemberListBodyCopyWithImpl(this._self, this._then);

  final _JanMemberListBody _self;
  final $Res Function(_JanMemberListBody) _then;

/// Create a copy of JanMemberListBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? message = freezed,Object? transactionId = freezed,Object? tid = freezed,Object? status = freezed,}) {
  return _then(_JanMemberListBody(
data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<JanMemberItem>?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,tid: freezed == tid ? _self.tid : tid // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$JanMemberItem {

@JsonKey(name: 'NAME_EN') String? get nameEn;@JsonKey(name: 'MEMBER_ID') String? get memberId;@JsonKey(name: 'MEMBER_TYPE') String? get memberType;
/// Create a copy of JanMemberItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JanMemberItemCopyWith<JanMemberItem> get copyWith => _$JanMemberItemCopyWithImpl<JanMemberItem>(this as JanMemberItem, _$identity);

  /// Serializes this JanMemberItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JanMemberItem&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.memberType, memberType) || other.memberType == memberType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nameEn,memberId,memberType);

@override
String toString() {
  return 'JanMemberItem(nameEn: $nameEn, memberId: $memberId, memberType: $memberType)';
}


}

/// @nodoc
abstract mixin class $JanMemberItemCopyWith<$Res>  {
  factory $JanMemberItemCopyWith(JanMemberItem value, $Res Function(JanMemberItem) _then) = _$JanMemberItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'NAME_EN') String? nameEn,@JsonKey(name: 'MEMBER_ID') String? memberId,@JsonKey(name: 'MEMBER_TYPE') String? memberType
});




}
/// @nodoc
class _$JanMemberItemCopyWithImpl<$Res>
    implements $JanMemberItemCopyWith<$Res> {
  _$JanMemberItemCopyWithImpl(this._self, this._then);

  final JanMemberItem _self;
  final $Res Function(JanMemberItem) _then;

/// Create a copy of JanMemberItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nameEn = freezed,Object? memberId = freezed,Object? memberType = freezed,}) {
  return _then(_self.copyWith(
nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,memberType: freezed == memberType ? _self.memberType : memberType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [JanMemberItem].
extension JanMemberItemPatterns on JanMemberItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JanMemberItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JanMemberItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JanMemberItem value)  $default,){
final _that = this;
switch (_that) {
case _JanMemberItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JanMemberItem value)?  $default,){
final _that = this;
switch (_that) {
case _JanMemberItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'NAME_EN')  String? nameEn, @JsonKey(name: 'MEMBER_ID')  String? memberId, @JsonKey(name: 'MEMBER_TYPE')  String? memberType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JanMemberItem() when $default != null:
return $default(_that.nameEn,_that.memberId,_that.memberType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'NAME_EN')  String? nameEn, @JsonKey(name: 'MEMBER_ID')  String? memberId, @JsonKey(name: 'MEMBER_TYPE')  String? memberType)  $default,) {final _that = this;
switch (_that) {
case _JanMemberItem():
return $default(_that.nameEn,_that.memberId,_that.memberType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'NAME_EN')  String? nameEn, @JsonKey(name: 'MEMBER_ID')  String? memberId, @JsonKey(name: 'MEMBER_TYPE')  String? memberType)?  $default,) {final _that = this;
switch (_that) {
case _JanMemberItem() when $default != null:
return $default(_that.nameEn,_that.memberId,_that.memberType);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _JanMemberItem implements JanMemberItem {
  const _JanMemberItem({@JsonKey(name: 'NAME_EN') this.nameEn, @JsonKey(name: 'MEMBER_ID') this.memberId, @JsonKey(name: 'MEMBER_TYPE') this.memberType});
  factory _JanMemberItem.fromJson(Map<String, dynamic> json) => _$JanMemberItemFromJson(json);

@override@JsonKey(name: 'NAME_EN') final  String? nameEn;
@override@JsonKey(name: 'MEMBER_ID') final  String? memberId;
@override@JsonKey(name: 'MEMBER_TYPE') final  String? memberType;

/// Create a copy of JanMemberItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JanMemberItemCopyWith<_JanMemberItem> get copyWith => __$JanMemberItemCopyWithImpl<_JanMemberItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JanMemberItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JanMemberItem&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.memberType, memberType) || other.memberType == memberType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nameEn,memberId,memberType);

@override
String toString() {
  return 'JanMemberItem(nameEn: $nameEn, memberId: $memberId, memberType: $memberType)';
}


}

/// @nodoc
abstract mixin class _$JanMemberItemCopyWith<$Res> implements $JanMemberItemCopyWith<$Res> {
  factory _$JanMemberItemCopyWith(_JanMemberItem value, $Res Function(_JanMemberItem) _then) = __$JanMemberItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'NAME_EN') String? nameEn,@JsonKey(name: 'MEMBER_ID') String? memberId,@JsonKey(name: 'MEMBER_TYPE') String? memberType
});




}
/// @nodoc
class __$JanMemberItemCopyWithImpl<$Res>
    implements _$JanMemberItemCopyWith<$Res> {
  __$JanMemberItemCopyWithImpl(this._self, this._then);

  final _JanMemberItem _self;
  final $Res Function(_JanMemberItem) _then;

/// Create a copy of JanMemberItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nameEn = freezed,Object? memberId = freezed,Object? memberType = freezed,}) {
  return _then(_JanMemberItem(
nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,memberType: freezed == memberType ? _self.memberType : memberType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$JanOtpResponse {

@JsonKey(name: 'response') JanOtpBody? get response;
/// Create a copy of JanOtpResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JanOtpResponseCopyWith<JanOtpResponse> get copyWith => _$JanOtpResponseCopyWithImpl<JanOtpResponse>(this as JanOtpResponse, _$identity);

  /// Serializes this JanOtpResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JanOtpResponse&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'JanOtpResponse(response: $response)';
}


}

/// @nodoc
abstract mixin class $JanOtpResponseCopyWith<$Res>  {
  factory $JanOtpResponseCopyWith(JanOtpResponse value, $Res Function(JanOtpResponse) _then) = _$JanOtpResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'response') JanOtpBody? response
});


$JanOtpBodyCopyWith<$Res>? get response;

}
/// @nodoc
class _$JanOtpResponseCopyWithImpl<$Res>
    implements $JanOtpResponseCopyWith<$Res> {
  _$JanOtpResponseCopyWithImpl(this._self, this._then);

  final JanOtpResponse _self;
  final $Res Function(JanOtpResponse) _then;

/// Create a copy of JanOtpResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as JanOtpBody?,
  ));
}
/// Create a copy of JanOtpResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JanOtpBodyCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $JanOtpBodyCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [JanOtpResponse].
extension JanOtpResponsePatterns on JanOtpResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JanOtpResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JanOtpResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JanOtpResponse value)  $default,){
final _that = this;
switch (_that) {
case _JanOtpResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JanOtpResponse value)?  $default,){
final _that = this;
switch (_that) {
case _JanOtpResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'response')  JanOtpBody? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JanOtpResponse() when $default != null:
return $default(_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'response')  JanOtpBody? response)  $default,) {final _that = this;
switch (_that) {
case _JanOtpResponse():
return $default(_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'response')  JanOtpBody? response)?  $default,) {final _that = this;
switch (_that) {
case _JanOtpResponse() when $default != null:
return $default(_that.response);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _JanOtpResponse implements JanOtpResponse {
  const _JanOtpResponse({@JsonKey(name: 'response') this.response});
  factory _JanOtpResponse.fromJson(Map<String, dynamic> json) => _$JanOtpResponseFromJson(json);

@override@JsonKey(name: 'response') final  JanOtpBody? response;

/// Create a copy of JanOtpResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JanOtpResponseCopyWith<_JanOtpResponse> get copyWith => __$JanOtpResponseCopyWithImpl<_JanOtpResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JanOtpResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JanOtpResponse&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'JanOtpResponse(response: $response)';
}


}

/// @nodoc
abstract mixin class _$JanOtpResponseCopyWith<$Res> implements $JanOtpResponseCopyWith<$Res> {
  factory _$JanOtpResponseCopyWith(_JanOtpResponse value, $Res Function(_JanOtpResponse) _then) = __$JanOtpResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'response') JanOtpBody? response
});


@override $JanOtpBodyCopyWith<$Res>? get response;

}
/// @nodoc
class __$JanOtpResponseCopyWithImpl<$Res>
    implements _$JanOtpResponseCopyWith<$Res> {
  __$JanOtpResponseCopyWithImpl(this._self, this._then);

  final _JanOtpResponse _self;
  final $Res Function(_JanOtpResponse) _then;

/// Create a copy of JanOtpResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,}) {
  return _then(_JanOtpResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as JanOtpBody?,
  ));
}

/// Create a copy of JanOtpResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JanOtpBodyCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $JanOtpBodyCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// @nodoc
mixin _$JanOtpBody {

@JsonKey(name: 'message') String? get message;@JsonKey(name: 'transactionId') String? get transactionId;@JsonKey(name: 'tid') String? get tid;@JsonKey(name: 'status') bool? get status;
/// Create a copy of JanOtpBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JanOtpBodyCopyWith<JanOtpBody> get copyWith => _$JanOtpBodyCopyWithImpl<JanOtpBody>(this as JanOtpBody, _$identity);

  /// Serializes this JanOtpBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JanOtpBody&&(identical(other.message, message) || other.message == message)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.tid, tid) || other.tid == tid)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,transactionId,tid,status);

@override
String toString() {
  return 'JanOtpBody(message: $message, transactionId: $transactionId, tid: $tid, status: $status)';
}


}

/// @nodoc
abstract mixin class $JanOtpBodyCopyWith<$Res>  {
  factory $JanOtpBodyCopyWith(JanOtpBody value, $Res Function(JanOtpBody) _then) = _$JanOtpBodyCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'message') String? message,@JsonKey(name: 'transactionId') String? transactionId,@JsonKey(name: 'tid') String? tid,@JsonKey(name: 'status') bool? status
});




}
/// @nodoc
class _$JanOtpBodyCopyWithImpl<$Res>
    implements $JanOtpBodyCopyWith<$Res> {
  _$JanOtpBodyCopyWithImpl(this._self, this._then);

  final JanOtpBody _self;
  final $Res Function(JanOtpBody) _then;

/// Create a copy of JanOtpBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = freezed,Object? transactionId = freezed,Object? tid = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,tid: freezed == tid ? _self.tid : tid // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [JanOtpBody].
extension JanOtpBodyPatterns on JanOtpBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JanOtpBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JanOtpBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JanOtpBody value)  $default,){
final _that = this;
switch (_that) {
case _JanOtpBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JanOtpBody value)?  $default,){
final _that = this;
switch (_that) {
case _JanOtpBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'message')  String? message, @JsonKey(name: 'transactionId')  String? transactionId, @JsonKey(name: 'tid')  String? tid, @JsonKey(name: 'status')  bool? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JanOtpBody() when $default != null:
return $default(_that.message,_that.transactionId,_that.tid,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'message')  String? message, @JsonKey(name: 'transactionId')  String? transactionId, @JsonKey(name: 'tid')  String? tid, @JsonKey(name: 'status')  bool? status)  $default,) {final _that = this;
switch (_that) {
case _JanOtpBody():
return $default(_that.message,_that.transactionId,_that.tid,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'message')  String? message, @JsonKey(name: 'transactionId')  String? transactionId, @JsonKey(name: 'tid')  String? tid, @JsonKey(name: 'status')  bool? status)?  $default,) {final _that = this;
switch (_that) {
case _JanOtpBody() when $default != null:
return $default(_that.message,_that.transactionId,_that.tid,_that.status);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _JanOtpBody implements JanOtpBody {
  const _JanOtpBody({@JsonKey(name: 'message') this.message, @JsonKey(name: 'transactionId') this.transactionId, @JsonKey(name: 'tid') this.tid, @JsonKey(name: 'status') this.status});
  factory _JanOtpBody.fromJson(Map<String, dynamic> json) => _$JanOtpBodyFromJson(json);

@override@JsonKey(name: 'message') final  String? message;
@override@JsonKey(name: 'transactionId') final  String? transactionId;
@override@JsonKey(name: 'tid') final  String? tid;
@override@JsonKey(name: 'status') final  bool? status;

/// Create a copy of JanOtpBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JanOtpBodyCopyWith<_JanOtpBody> get copyWith => __$JanOtpBodyCopyWithImpl<_JanOtpBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JanOtpBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JanOtpBody&&(identical(other.message, message) || other.message == message)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.tid, tid) || other.tid == tid)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,transactionId,tid,status);

@override
String toString() {
  return 'JanOtpBody(message: $message, transactionId: $transactionId, tid: $tid, status: $status)';
}


}

/// @nodoc
abstract mixin class _$JanOtpBodyCopyWith<$Res> implements $JanOtpBodyCopyWith<$Res> {
  factory _$JanOtpBodyCopyWith(_JanOtpBody value, $Res Function(_JanOtpBody) _then) = __$JanOtpBodyCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'message') String? message,@JsonKey(name: 'transactionId') String? transactionId,@JsonKey(name: 'tid') String? tid,@JsonKey(name: 'status') bool? status
});




}
/// @nodoc
class __$JanOtpBodyCopyWithImpl<$Res>
    implements _$JanOtpBodyCopyWith<$Res> {
  __$JanOtpBodyCopyWithImpl(this._self, this._then);

  final _JanOtpBody _self;
  final $Res Function(_JanOtpBody) _then;

/// Create a copy of JanOtpBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = freezed,Object? transactionId = freezed,Object? tid = freezed,Object? status = freezed,}) {
  return _then(_JanOtpBody(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,transactionId: freezed == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String?,tid: freezed == tid ? _self.tid : tid // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$JanValidateOtpResponse {

@JsonKey(name: 'response') JanValidateOtpBody? get response;
/// Create a copy of JanValidateOtpResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JanValidateOtpResponseCopyWith<JanValidateOtpResponse> get copyWith => _$JanValidateOtpResponseCopyWithImpl<JanValidateOtpResponse>(this as JanValidateOtpResponse, _$identity);

  /// Serializes this JanValidateOtpResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JanValidateOtpResponse&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'JanValidateOtpResponse(response: $response)';
}


}

/// @nodoc
abstract mixin class $JanValidateOtpResponseCopyWith<$Res>  {
  factory $JanValidateOtpResponseCopyWith(JanValidateOtpResponse value, $Res Function(JanValidateOtpResponse) _then) = _$JanValidateOtpResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'response') JanValidateOtpBody? response
});


$JanValidateOtpBodyCopyWith<$Res>? get response;

}
/// @nodoc
class _$JanValidateOtpResponseCopyWithImpl<$Res>
    implements $JanValidateOtpResponseCopyWith<$Res> {
  _$JanValidateOtpResponseCopyWithImpl(this._self, this._then);

  final JanValidateOtpResponse _self;
  final $Res Function(JanValidateOtpResponse) _then;

/// Create a copy of JanValidateOtpResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as JanValidateOtpBody?,
  ));
}
/// Create a copy of JanValidateOtpResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JanValidateOtpBodyCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $JanValidateOtpBodyCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// Adds pattern-matching-related methods to [JanValidateOtpResponse].
extension JanValidateOtpResponsePatterns on JanValidateOtpResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JanValidateOtpResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JanValidateOtpResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JanValidateOtpResponse value)  $default,){
final _that = this;
switch (_that) {
case _JanValidateOtpResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JanValidateOtpResponse value)?  $default,){
final _that = this;
switch (_that) {
case _JanValidateOtpResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'response')  JanValidateOtpBody? response)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JanValidateOtpResponse() when $default != null:
return $default(_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'response')  JanValidateOtpBody? response)  $default,) {final _that = this;
switch (_that) {
case _JanValidateOtpResponse():
return $default(_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'response')  JanValidateOtpBody? response)?  $default,) {final _that = this;
switch (_that) {
case _JanValidateOtpResponse() when $default != null:
return $default(_that.response);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _JanValidateOtpResponse implements JanValidateOtpResponse {
  const _JanValidateOtpResponse({@JsonKey(name: 'response') this.response});
  factory _JanValidateOtpResponse.fromJson(Map<String, dynamic> json) => _$JanValidateOtpResponseFromJson(json);

@override@JsonKey(name: 'response') final  JanValidateOtpBody? response;

/// Create a copy of JanValidateOtpResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JanValidateOtpResponseCopyWith<_JanValidateOtpResponse> get copyWith => __$JanValidateOtpResponseCopyWithImpl<_JanValidateOtpResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JanValidateOtpResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JanValidateOtpResponse&&(identical(other.response, response) || other.response == response));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'JanValidateOtpResponse(response: $response)';
}


}

/// @nodoc
abstract mixin class _$JanValidateOtpResponseCopyWith<$Res> implements $JanValidateOtpResponseCopyWith<$Res> {
  factory _$JanValidateOtpResponseCopyWith(_JanValidateOtpResponse value, $Res Function(_JanValidateOtpResponse) _then) = __$JanValidateOtpResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'response') JanValidateOtpBody? response
});


@override $JanValidateOtpBodyCopyWith<$Res>? get response;

}
/// @nodoc
class __$JanValidateOtpResponseCopyWithImpl<$Res>
    implements _$JanValidateOtpResponseCopyWith<$Res> {
  __$JanValidateOtpResponseCopyWithImpl(this._self, this._then);

  final _JanValidateOtpResponse _self;
  final $Res Function(_JanValidateOtpResponse) _then;

/// Create a copy of JanValidateOtpResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,}) {
  return _then(_JanValidateOtpResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as JanValidateOtpBody?,
  ));
}

/// Create a copy of JanValidateOtpResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JanValidateOtpBodyCopyWith<$Res>? get response {
    if (_self.response == null) {
    return null;
  }

  return $JanValidateOtpBodyCopyWith<$Res>(_self.response!, (value) {
    return _then(_self.copyWith(response: value));
  });
}
}


/// @nodoc
mixin _$JanValidateOtpBody {

@JsonKey(name: 'data') List<JanVerifiedMember>? get data;@JsonKey(name: 'message') String? get message;@JsonKey(name: 'status') bool? get status;
/// Create a copy of JanValidateOtpBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JanValidateOtpBodyCopyWith<JanValidateOtpBody> get copyWith => _$JanValidateOtpBodyCopyWithImpl<JanValidateOtpBody>(this as JanValidateOtpBody, _$identity);

  /// Serializes this JanValidateOtpBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JanValidateOtpBody&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),message,status);

@override
String toString() {
  return 'JanValidateOtpBody(data: $data, message: $message, status: $status)';
}


}

/// @nodoc
abstract mixin class $JanValidateOtpBodyCopyWith<$Res>  {
  factory $JanValidateOtpBodyCopyWith(JanValidateOtpBody value, $Res Function(JanValidateOtpBody) _then) = _$JanValidateOtpBodyCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'data') List<JanVerifiedMember>? data,@JsonKey(name: 'message') String? message,@JsonKey(name: 'status') bool? status
});




}
/// @nodoc
class _$JanValidateOtpBodyCopyWithImpl<$Res>
    implements $JanValidateOtpBodyCopyWith<$Res> {
  _$JanValidateOtpBodyCopyWithImpl(this._self, this._then);

  final JanValidateOtpBody _self;
  final $Res Function(JanValidateOtpBody) _then;

/// Create a copy of JanValidateOtpBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? message = freezed,Object? status = freezed,}) {
  return _then(_self.copyWith(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<JanVerifiedMember>?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [JanValidateOtpBody].
extension JanValidateOtpBodyPatterns on JanValidateOtpBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JanValidateOtpBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JanValidateOtpBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JanValidateOtpBody value)  $default,){
final _that = this;
switch (_that) {
case _JanValidateOtpBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JanValidateOtpBody value)?  $default,){
final _that = this;
switch (_that) {
case _JanValidateOtpBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'data')  List<JanVerifiedMember>? data, @JsonKey(name: 'message')  String? message, @JsonKey(name: 'status')  bool? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JanValidateOtpBody() when $default != null:
return $default(_that.data,_that.message,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'data')  List<JanVerifiedMember>? data, @JsonKey(name: 'message')  String? message, @JsonKey(name: 'status')  bool? status)  $default,) {final _that = this;
switch (_that) {
case _JanValidateOtpBody():
return $default(_that.data,_that.message,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'data')  List<JanVerifiedMember>? data, @JsonKey(name: 'message')  String? message, @JsonKey(name: 'status')  bool? status)?  $default,) {final _that = this;
switch (_that) {
case _JanValidateOtpBody() when $default != null:
return $default(_that.data,_that.message,_that.status);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _JanValidateOtpBody implements JanValidateOtpBody {
  const _JanValidateOtpBody({@JsonKey(name: 'data') final  List<JanVerifiedMember>? data, @JsonKey(name: 'message') this.message, @JsonKey(name: 'status') this.status}): _data = data;
  factory _JanValidateOtpBody.fromJson(Map<String, dynamic> json) => _$JanValidateOtpBodyFromJson(json);

 final  List<JanVerifiedMember>? _data;
@override@JsonKey(name: 'data') List<JanVerifiedMember>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'message') final  String? message;
@override@JsonKey(name: 'status') final  bool? status;

/// Create a copy of JanValidateOtpBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JanValidateOtpBodyCopyWith<_JanValidateOtpBody> get copyWith => __$JanValidateOtpBodyCopyWithImpl<_JanValidateOtpBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JanValidateOtpBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JanValidateOtpBody&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),message,status);

@override
String toString() {
  return 'JanValidateOtpBody(data: $data, message: $message, status: $status)';
}


}

/// @nodoc
abstract mixin class _$JanValidateOtpBodyCopyWith<$Res> implements $JanValidateOtpBodyCopyWith<$Res> {
  factory _$JanValidateOtpBodyCopyWith(_JanValidateOtpBody value, $Res Function(_JanValidateOtpBody) _then) = __$JanValidateOtpBodyCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'data') List<JanVerifiedMember>? data,@JsonKey(name: 'message') String? message,@JsonKey(name: 'status') bool? status
});




}
/// @nodoc
class __$JanValidateOtpBodyCopyWithImpl<$Res>
    implements _$JanValidateOtpBodyCopyWith<$Res> {
  __$JanValidateOtpBodyCopyWithImpl(this._self, this._then);

  final _JanValidateOtpBody _self;
  final $Res Function(_JanValidateOtpBody) _then;

/// Create a copy of JanValidateOtpBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? message = freezed,Object? status = freezed,}) {
  return _then(_JanValidateOtpBody(
data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<JanVerifiedMember>?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$JanVerifiedMember {

@JsonKey(name: 'NAME_EN') String? get nameEn;@JsonKey(name: 'NAME_LL') String? get nameLl;@JsonKey(name: 'SRDR_MID') String? get srdrMid;@JsonKey(name: 'FATHER_NAME_EN') String? get fatherNameEn;@JsonKey(name: 'FATHER_NAME_LL') String? get fatherNameLl;@JsonKey(name: 'DOB') String? get dob;@JsonKey(name: 'MOTHER_NAME_EN') String? get motherNameEn;@JsonKey(name: 'MOTHER_NAME_LL') String? get motherNameLl;@JsonKey(name: 'CAST') String? get caste;@JsonKey(name: 'GENDER') String? get gender;@JsonKey(name: 'MARITAL_STATUS') String? get maritalStatus;@JsonKey(name: 'SPOUCE_NAME_EN') String? get spouseNameEn;@JsonKey(name: 'SPOUCE_NAME_LL') String? get spouseNameLl;@JsonKey(name: 'MOBILE_NO') String? get mobileNo;@JsonKey(name: 'EMAIL') String? get email;@JsonKey(name: 'IS_ORPHAN') String? get isOrphan;@JsonKey(name: 'BANK') String? get bank;@JsonKey(name: 'ACCOUNT_NO') String? get accountNo;@JsonKey(name: 'IFSC_CODE') String? get ifscCode;@JsonKey(name: 'REL_WITH_HOF') String? get relWithHof;@JsonKey(name: 'PAN_NO') String? get panNo;@JsonKey(name: 'OCCUPATION') String? get occupation;@JsonKey(name: 'EDUCATION') String? get education;@JsonKey(name: 'RGHS_NO') String? get rghsNo;@JsonKey(name: 'BANK_BRANCH') String? get bankBranch;@JsonKey(name: 'AADHAR_REF_ID') String? get aadharRefId;@JsonKey(name: 'CATEGORY_DESC_ENG') String? get categoryDescEng;@JsonKey(name: 'ENR_ID') String? get enrId;@JsonKey(name: 'MICR') String? get micr;@JsonKey(name: 'DISABILITY_TYPE') String? get disabilityType;@JsonKey(name: 'DISABILITY_PERCENTAGE') String? get disabilityPercentage;@JsonKey(name: 'AGE') String? get age;@JsonKey(name: 'IS_DISABILITY') String? get isDisability;@JsonKey(name: 'FAMILY_INCOME_VALUE') String? get familyIncome;@JsonKey(name: 'JAN_AADHAR') String? get janAadhar;
/// Create a copy of JanVerifiedMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JanVerifiedMemberCopyWith<JanVerifiedMember> get copyWith => _$JanVerifiedMemberCopyWithImpl<JanVerifiedMember>(this as JanVerifiedMember, _$identity);

  /// Serializes this JanVerifiedMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JanVerifiedMember&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameLl, nameLl) || other.nameLl == nameLl)&&(identical(other.srdrMid, srdrMid) || other.srdrMid == srdrMid)&&(identical(other.fatherNameEn, fatherNameEn) || other.fatherNameEn == fatherNameEn)&&(identical(other.fatherNameLl, fatherNameLl) || other.fatherNameLl == fatherNameLl)&&(identical(other.dob, dob) || other.dob == dob)&&(identical(other.motherNameEn, motherNameEn) || other.motherNameEn == motherNameEn)&&(identical(other.motherNameLl, motherNameLl) || other.motherNameLl == motherNameLl)&&(identical(other.caste, caste) || other.caste == caste)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.maritalStatus, maritalStatus) || other.maritalStatus == maritalStatus)&&(identical(other.spouseNameEn, spouseNameEn) || other.spouseNameEn == spouseNameEn)&&(identical(other.spouseNameLl, spouseNameLl) || other.spouseNameLl == spouseNameLl)&&(identical(other.mobileNo, mobileNo) || other.mobileNo == mobileNo)&&(identical(other.email, email) || other.email == email)&&(identical(other.isOrphan, isOrphan) || other.isOrphan == isOrphan)&&(identical(other.bank, bank) || other.bank == bank)&&(identical(other.accountNo, accountNo) || other.accountNo == accountNo)&&(identical(other.ifscCode, ifscCode) || other.ifscCode == ifscCode)&&(identical(other.relWithHof, relWithHof) || other.relWithHof == relWithHof)&&(identical(other.panNo, panNo) || other.panNo == panNo)&&(identical(other.occupation, occupation) || other.occupation == occupation)&&(identical(other.education, education) || other.education == education)&&(identical(other.rghsNo, rghsNo) || other.rghsNo == rghsNo)&&(identical(other.bankBranch, bankBranch) || other.bankBranch == bankBranch)&&(identical(other.aadharRefId, aadharRefId) || other.aadharRefId == aadharRefId)&&(identical(other.categoryDescEng, categoryDescEng) || other.categoryDescEng == categoryDescEng)&&(identical(other.enrId, enrId) || other.enrId == enrId)&&(identical(other.micr, micr) || other.micr == micr)&&(identical(other.disabilityType, disabilityType) || other.disabilityType == disabilityType)&&(identical(other.disabilityPercentage, disabilityPercentage) || other.disabilityPercentage == disabilityPercentage)&&(identical(other.age, age) || other.age == age)&&(identical(other.isDisability, isDisability) || other.isDisability == isDisability)&&(identical(other.familyIncome, familyIncome) || other.familyIncome == familyIncome)&&(identical(other.janAadhar, janAadhar) || other.janAadhar == janAadhar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,nameEn,nameLl,srdrMid,fatherNameEn,fatherNameLl,dob,motherNameEn,motherNameLl,caste,gender,maritalStatus,spouseNameEn,spouseNameLl,mobileNo,email,isOrphan,bank,accountNo,ifscCode,relWithHof,panNo,occupation,education,rghsNo,bankBranch,aadharRefId,categoryDescEng,enrId,micr,disabilityType,disabilityPercentage,age,isDisability,familyIncome,janAadhar]);

@override
String toString() {
  return 'JanVerifiedMember(nameEn: $nameEn, nameLl: $nameLl, srdrMid: $srdrMid, fatherNameEn: $fatherNameEn, fatherNameLl: $fatherNameLl, dob: $dob, motherNameEn: $motherNameEn, motherNameLl: $motherNameLl, caste: $caste, gender: $gender, maritalStatus: $maritalStatus, spouseNameEn: $spouseNameEn, spouseNameLl: $spouseNameLl, mobileNo: $mobileNo, email: $email, isOrphan: $isOrphan, bank: $bank, accountNo: $accountNo, ifscCode: $ifscCode, relWithHof: $relWithHof, panNo: $panNo, occupation: $occupation, education: $education, rghsNo: $rghsNo, bankBranch: $bankBranch, aadharRefId: $aadharRefId, categoryDescEng: $categoryDescEng, enrId: $enrId, micr: $micr, disabilityType: $disabilityType, disabilityPercentage: $disabilityPercentage, age: $age, isDisability: $isDisability, familyIncome: $familyIncome, janAadhar: $janAadhar)';
}


}

/// @nodoc
abstract mixin class $JanVerifiedMemberCopyWith<$Res>  {
  factory $JanVerifiedMemberCopyWith(JanVerifiedMember value, $Res Function(JanVerifiedMember) _then) = _$JanVerifiedMemberCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'NAME_EN') String? nameEn,@JsonKey(name: 'NAME_LL') String? nameLl,@JsonKey(name: 'SRDR_MID') String? srdrMid,@JsonKey(name: 'FATHER_NAME_EN') String? fatherNameEn,@JsonKey(name: 'FATHER_NAME_LL') String? fatherNameLl,@JsonKey(name: 'DOB') String? dob,@JsonKey(name: 'MOTHER_NAME_EN') String? motherNameEn,@JsonKey(name: 'MOTHER_NAME_LL') String? motherNameLl,@JsonKey(name: 'CAST') String? caste,@JsonKey(name: 'GENDER') String? gender,@JsonKey(name: 'MARITAL_STATUS') String? maritalStatus,@JsonKey(name: 'SPOUCE_NAME_EN') String? spouseNameEn,@JsonKey(name: 'SPOUCE_NAME_LL') String? spouseNameLl,@JsonKey(name: 'MOBILE_NO') String? mobileNo,@JsonKey(name: 'EMAIL') String? email,@JsonKey(name: 'IS_ORPHAN') String? isOrphan,@JsonKey(name: 'BANK') String? bank,@JsonKey(name: 'ACCOUNT_NO') String? accountNo,@JsonKey(name: 'IFSC_CODE') String? ifscCode,@JsonKey(name: 'REL_WITH_HOF') String? relWithHof,@JsonKey(name: 'PAN_NO') String? panNo,@JsonKey(name: 'OCCUPATION') String? occupation,@JsonKey(name: 'EDUCATION') String? education,@JsonKey(name: 'RGHS_NO') String? rghsNo,@JsonKey(name: 'BANK_BRANCH') String? bankBranch,@JsonKey(name: 'AADHAR_REF_ID') String? aadharRefId,@JsonKey(name: 'CATEGORY_DESC_ENG') String? categoryDescEng,@JsonKey(name: 'ENR_ID') String? enrId,@JsonKey(name: 'MICR') String? micr,@JsonKey(name: 'DISABILITY_TYPE') String? disabilityType,@JsonKey(name: 'DISABILITY_PERCENTAGE') String? disabilityPercentage,@JsonKey(name: 'AGE') String? age,@JsonKey(name: 'IS_DISABILITY') String? isDisability,@JsonKey(name: 'FAMILY_INCOME_VALUE') String? familyIncome,@JsonKey(name: 'JAN_AADHAR') String? janAadhar
});




}
/// @nodoc
class _$JanVerifiedMemberCopyWithImpl<$Res>
    implements $JanVerifiedMemberCopyWith<$Res> {
  _$JanVerifiedMemberCopyWithImpl(this._self, this._then);

  final JanVerifiedMember _self;
  final $Res Function(JanVerifiedMember) _then;

/// Create a copy of JanVerifiedMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nameEn = freezed,Object? nameLl = freezed,Object? srdrMid = freezed,Object? fatherNameEn = freezed,Object? fatherNameLl = freezed,Object? dob = freezed,Object? motherNameEn = freezed,Object? motherNameLl = freezed,Object? caste = freezed,Object? gender = freezed,Object? maritalStatus = freezed,Object? spouseNameEn = freezed,Object? spouseNameLl = freezed,Object? mobileNo = freezed,Object? email = freezed,Object? isOrphan = freezed,Object? bank = freezed,Object? accountNo = freezed,Object? ifscCode = freezed,Object? relWithHof = freezed,Object? panNo = freezed,Object? occupation = freezed,Object? education = freezed,Object? rghsNo = freezed,Object? bankBranch = freezed,Object? aadharRefId = freezed,Object? categoryDescEng = freezed,Object? enrId = freezed,Object? micr = freezed,Object? disabilityType = freezed,Object? disabilityPercentage = freezed,Object? age = freezed,Object? isDisability = freezed,Object? familyIncome = freezed,Object? janAadhar = freezed,}) {
  return _then(_self.copyWith(
nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,nameLl: freezed == nameLl ? _self.nameLl : nameLl // ignore: cast_nullable_to_non_nullable
as String?,srdrMid: freezed == srdrMid ? _self.srdrMid : srdrMid // ignore: cast_nullable_to_non_nullable
as String?,fatherNameEn: freezed == fatherNameEn ? _self.fatherNameEn : fatherNameEn // ignore: cast_nullable_to_non_nullable
as String?,fatherNameLl: freezed == fatherNameLl ? _self.fatherNameLl : fatherNameLl // ignore: cast_nullable_to_non_nullable
as String?,dob: freezed == dob ? _self.dob : dob // ignore: cast_nullable_to_non_nullable
as String?,motherNameEn: freezed == motherNameEn ? _self.motherNameEn : motherNameEn // ignore: cast_nullable_to_non_nullable
as String?,motherNameLl: freezed == motherNameLl ? _self.motherNameLl : motherNameLl // ignore: cast_nullable_to_non_nullable
as String?,caste: freezed == caste ? _self.caste : caste // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,maritalStatus: freezed == maritalStatus ? _self.maritalStatus : maritalStatus // ignore: cast_nullable_to_non_nullable
as String?,spouseNameEn: freezed == spouseNameEn ? _self.spouseNameEn : spouseNameEn // ignore: cast_nullable_to_non_nullable
as String?,spouseNameLl: freezed == spouseNameLl ? _self.spouseNameLl : spouseNameLl // ignore: cast_nullable_to_non_nullable
as String?,mobileNo: freezed == mobileNo ? _self.mobileNo : mobileNo // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,isOrphan: freezed == isOrphan ? _self.isOrphan : isOrphan // ignore: cast_nullable_to_non_nullable
as String?,bank: freezed == bank ? _self.bank : bank // ignore: cast_nullable_to_non_nullable
as String?,accountNo: freezed == accountNo ? _self.accountNo : accountNo // ignore: cast_nullable_to_non_nullable
as String?,ifscCode: freezed == ifscCode ? _self.ifscCode : ifscCode // ignore: cast_nullable_to_non_nullable
as String?,relWithHof: freezed == relWithHof ? _self.relWithHof : relWithHof // ignore: cast_nullable_to_non_nullable
as String?,panNo: freezed == panNo ? _self.panNo : panNo // ignore: cast_nullable_to_non_nullable
as String?,occupation: freezed == occupation ? _self.occupation : occupation // ignore: cast_nullable_to_non_nullable
as String?,education: freezed == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as String?,rghsNo: freezed == rghsNo ? _self.rghsNo : rghsNo // ignore: cast_nullable_to_non_nullable
as String?,bankBranch: freezed == bankBranch ? _self.bankBranch : bankBranch // ignore: cast_nullable_to_non_nullable
as String?,aadharRefId: freezed == aadharRefId ? _self.aadharRefId : aadharRefId // ignore: cast_nullable_to_non_nullable
as String?,categoryDescEng: freezed == categoryDescEng ? _self.categoryDescEng : categoryDescEng // ignore: cast_nullable_to_non_nullable
as String?,enrId: freezed == enrId ? _self.enrId : enrId // ignore: cast_nullable_to_non_nullable
as String?,micr: freezed == micr ? _self.micr : micr // ignore: cast_nullable_to_non_nullable
as String?,disabilityType: freezed == disabilityType ? _self.disabilityType : disabilityType // ignore: cast_nullable_to_non_nullable
as String?,disabilityPercentage: freezed == disabilityPercentage ? _self.disabilityPercentage : disabilityPercentage // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as String?,isDisability: freezed == isDisability ? _self.isDisability : isDisability // ignore: cast_nullable_to_non_nullable
as String?,familyIncome: freezed == familyIncome ? _self.familyIncome : familyIncome // ignore: cast_nullable_to_non_nullable
as String?,janAadhar: freezed == janAadhar ? _self.janAadhar : janAadhar // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [JanVerifiedMember].
extension JanVerifiedMemberPatterns on JanVerifiedMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JanVerifiedMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JanVerifiedMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JanVerifiedMember value)  $default,){
final _that = this;
switch (_that) {
case _JanVerifiedMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JanVerifiedMember value)?  $default,){
final _that = this;
switch (_that) {
case _JanVerifiedMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'NAME_EN')  String? nameEn, @JsonKey(name: 'NAME_LL')  String? nameLl, @JsonKey(name: 'SRDR_MID')  String? srdrMid, @JsonKey(name: 'FATHER_NAME_EN')  String? fatherNameEn, @JsonKey(name: 'FATHER_NAME_LL')  String? fatherNameLl, @JsonKey(name: 'DOB')  String? dob, @JsonKey(name: 'MOTHER_NAME_EN')  String? motherNameEn, @JsonKey(name: 'MOTHER_NAME_LL')  String? motherNameLl, @JsonKey(name: 'CAST')  String? caste, @JsonKey(name: 'GENDER')  String? gender, @JsonKey(name: 'MARITAL_STATUS')  String? maritalStatus, @JsonKey(name: 'SPOUCE_NAME_EN')  String? spouseNameEn, @JsonKey(name: 'SPOUCE_NAME_LL')  String? spouseNameLl, @JsonKey(name: 'MOBILE_NO')  String? mobileNo, @JsonKey(name: 'EMAIL')  String? email, @JsonKey(name: 'IS_ORPHAN')  String? isOrphan, @JsonKey(name: 'BANK')  String? bank, @JsonKey(name: 'ACCOUNT_NO')  String? accountNo, @JsonKey(name: 'IFSC_CODE')  String? ifscCode, @JsonKey(name: 'REL_WITH_HOF')  String? relWithHof, @JsonKey(name: 'PAN_NO')  String? panNo, @JsonKey(name: 'OCCUPATION')  String? occupation, @JsonKey(name: 'EDUCATION')  String? education, @JsonKey(name: 'RGHS_NO')  String? rghsNo, @JsonKey(name: 'BANK_BRANCH')  String? bankBranch, @JsonKey(name: 'AADHAR_REF_ID')  String? aadharRefId, @JsonKey(name: 'CATEGORY_DESC_ENG')  String? categoryDescEng, @JsonKey(name: 'ENR_ID')  String? enrId, @JsonKey(name: 'MICR')  String? micr, @JsonKey(name: 'DISABILITY_TYPE')  String? disabilityType, @JsonKey(name: 'DISABILITY_PERCENTAGE')  String? disabilityPercentage, @JsonKey(name: 'AGE')  String? age, @JsonKey(name: 'IS_DISABILITY')  String? isDisability, @JsonKey(name: 'FAMILY_INCOME_VALUE')  String? familyIncome, @JsonKey(name: 'JAN_AADHAR')  String? janAadhar)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JanVerifiedMember() when $default != null:
return $default(_that.nameEn,_that.nameLl,_that.srdrMid,_that.fatherNameEn,_that.fatherNameLl,_that.dob,_that.motherNameEn,_that.motherNameLl,_that.caste,_that.gender,_that.maritalStatus,_that.spouseNameEn,_that.spouseNameLl,_that.mobileNo,_that.email,_that.isOrphan,_that.bank,_that.accountNo,_that.ifscCode,_that.relWithHof,_that.panNo,_that.occupation,_that.education,_that.rghsNo,_that.bankBranch,_that.aadharRefId,_that.categoryDescEng,_that.enrId,_that.micr,_that.disabilityType,_that.disabilityPercentage,_that.age,_that.isDisability,_that.familyIncome,_that.janAadhar);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'NAME_EN')  String? nameEn, @JsonKey(name: 'NAME_LL')  String? nameLl, @JsonKey(name: 'SRDR_MID')  String? srdrMid, @JsonKey(name: 'FATHER_NAME_EN')  String? fatherNameEn, @JsonKey(name: 'FATHER_NAME_LL')  String? fatherNameLl, @JsonKey(name: 'DOB')  String? dob, @JsonKey(name: 'MOTHER_NAME_EN')  String? motherNameEn, @JsonKey(name: 'MOTHER_NAME_LL')  String? motherNameLl, @JsonKey(name: 'CAST')  String? caste, @JsonKey(name: 'GENDER')  String? gender, @JsonKey(name: 'MARITAL_STATUS')  String? maritalStatus, @JsonKey(name: 'SPOUCE_NAME_EN')  String? spouseNameEn, @JsonKey(name: 'SPOUCE_NAME_LL')  String? spouseNameLl, @JsonKey(name: 'MOBILE_NO')  String? mobileNo, @JsonKey(name: 'EMAIL')  String? email, @JsonKey(name: 'IS_ORPHAN')  String? isOrphan, @JsonKey(name: 'BANK')  String? bank, @JsonKey(name: 'ACCOUNT_NO')  String? accountNo, @JsonKey(name: 'IFSC_CODE')  String? ifscCode, @JsonKey(name: 'REL_WITH_HOF')  String? relWithHof, @JsonKey(name: 'PAN_NO')  String? panNo, @JsonKey(name: 'OCCUPATION')  String? occupation, @JsonKey(name: 'EDUCATION')  String? education, @JsonKey(name: 'RGHS_NO')  String? rghsNo, @JsonKey(name: 'BANK_BRANCH')  String? bankBranch, @JsonKey(name: 'AADHAR_REF_ID')  String? aadharRefId, @JsonKey(name: 'CATEGORY_DESC_ENG')  String? categoryDescEng, @JsonKey(name: 'ENR_ID')  String? enrId, @JsonKey(name: 'MICR')  String? micr, @JsonKey(name: 'DISABILITY_TYPE')  String? disabilityType, @JsonKey(name: 'DISABILITY_PERCENTAGE')  String? disabilityPercentage, @JsonKey(name: 'AGE')  String? age, @JsonKey(name: 'IS_DISABILITY')  String? isDisability, @JsonKey(name: 'FAMILY_INCOME_VALUE')  String? familyIncome, @JsonKey(name: 'JAN_AADHAR')  String? janAadhar)  $default,) {final _that = this;
switch (_that) {
case _JanVerifiedMember():
return $default(_that.nameEn,_that.nameLl,_that.srdrMid,_that.fatherNameEn,_that.fatherNameLl,_that.dob,_that.motherNameEn,_that.motherNameLl,_that.caste,_that.gender,_that.maritalStatus,_that.spouseNameEn,_that.spouseNameLl,_that.mobileNo,_that.email,_that.isOrphan,_that.bank,_that.accountNo,_that.ifscCode,_that.relWithHof,_that.panNo,_that.occupation,_that.education,_that.rghsNo,_that.bankBranch,_that.aadharRefId,_that.categoryDescEng,_that.enrId,_that.micr,_that.disabilityType,_that.disabilityPercentage,_that.age,_that.isDisability,_that.familyIncome,_that.janAadhar);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'NAME_EN')  String? nameEn, @JsonKey(name: 'NAME_LL')  String? nameLl, @JsonKey(name: 'SRDR_MID')  String? srdrMid, @JsonKey(name: 'FATHER_NAME_EN')  String? fatherNameEn, @JsonKey(name: 'FATHER_NAME_LL')  String? fatherNameLl, @JsonKey(name: 'DOB')  String? dob, @JsonKey(name: 'MOTHER_NAME_EN')  String? motherNameEn, @JsonKey(name: 'MOTHER_NAME_LL')  String? motherNameLl, @JsonKey(name: 'CAST')  String? caste, @JsonKey(name: 'GENDER')  String? gender, @JsonKey(name: 'MARITAL_STATUS')  String? maritalStatus, @JsonKey(name: 'SPOUCE_NAME_EN')  String? spouseNameEn, @JsonKey(name: 'SPOUCE_NAME_LL')  String? spouseNameLl, @JsonKey(name: 'MOBILE_NO')  String? mobileNo, @JsonKey(name: 'EMAIL')  String? email, @JsonKey(name: 'IS_ORPHAN')  String? isOrphan, @JsonKey(name: 'BANK')  String? bank, @JsonKey(name: 'ACCOUNT_NO')  String? accountNo, @JsonKey(name: 'IFSC_CODE')  String? ifscCode, @JsonKey(name: 'REL_WITH_HOF')  String? relWithHof, @JsonKey(name: 'PAN_NO')  String? panNo, @JsonKey(name: 'OCCUPATION')  String? occupation, @JsonKey(name: 'EDUCATION')  String? education, @JsonKey(name: 'RGHS_NO')  String? rghsNo, @JsonKey(name: 'BANK_BRANCH')  String? bankBranch, @JsonKey(name: 'AADHAR_REF_ID')  String? aadharRefId, @JsonKey(name: 'CATEGORY_DESC_ENG')  String? categoryDescEng, @JsonKey(name: 'ENR_ID')  String? enrId, @JsonKey(name: 'MICR')  String? micr, @JsonKey(name: 'DISABILITY_TYPE')  String? disabilityType, @JsonKey(name: 'DISABILITY_PERCENTAGE')  String? disabilityPercentage, @JsonKey(name: 'AGE')  String? age, @JsonKey(name: 'IS_DISABILITY')  String? isDisability, @JsonKey(name: 'FAMILY_INCOME_VALUE')  String? familyIncome, @JsonKey(name: 'JAN_AADHAR')  String? janAadhar)?  $default,) {final _that = this;
switch (_that) {
case _JanVerifiedMember() when $default != null:
return $default(_that.nameEn,_that.nameLl,_that.srdrMid,_that.fatherNameEn,_that.fatherNameLl,_that.dob,_that.motherNameEn,_that.motherNameLl,_that.caste,_that.gender,_that.maritalStatus,_that.spouseNameEn,_that.spouseNameLl,_that.mobileNo,_that.email,_that.isOrphan,_that.bank,_that.accountNo,_that.ifscCode,_that.relWithHof,_that.panNo,_that.occupation,_that.education,_that.rghsNo,_that.bankBranch,_that.aadharRefId,_that.categoryDescEng,_that.enrId,_that.micr,_that.disabilityType,_that.disabilityPercentage,_that.age,_that.isDisability,_that.familyIncome,_that.janAadhar);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _JanVerifiedMember implements JanVerifiedMember {
  const _JanVerifiedMember({@JsonKey(name: 'NAME_EN') this.nameEn, @JsonKey(name: 'NAME_LL') this.nameLl, @JsonKey(name: 'SRDR_MID') this.srdrMid, @JsonKey(name: 'FATHER_NAME_EN') this.fatherNameEn, @JsonKey(name: 'FATHER_NAME_LL') this.fatherNameLl, @JsonKey(name: 'DOB') this.dob, @JsonKey(name: 'MOTHER_NAME_EN') this.motherNameEn, @JsonKey(name: 'MOTHER_NAME_LL') this.motherNameLl, @JsonKey(name: 'CAST') this.caste, @JsonKey(name: 'GENDER') this.gender, @JsonKey(name: 'MARITAL_STATUS') this.maritalStatus, @JsonKey(name: 'SPOUCE_NAME_EN') this.spouseNameEn, @JsonKey(name: 'SPOUCE_NAME_LL') this.spouseNameLl, @JsonKey(name: 'MOBILE_NO') this.mobileNo, @JsonKey(name: 'EMAIL') this.email, @JsonKey(name: 'IS_ORPHAN') this.isOrphan, @JsonKey(name: 'BANK') this.bank, @JsonKey(name: 'ACCOUNT_NO') this.accountNo, @JsonKey(name: 'IFSC_CODE') this.ifscCode, @JsonKey(name: 'REL_WITH_HOF') this.relWithHof, @JsonKey(name: 'PAN_NO') this.panNo, @JsonKey(name: 'OCCUPATION') this.occupation, @JsonKey(name: 'EDUCATION') this.education, @JsonKey(name: 'RGHS_NO') this.rghsNo, @JsonKey(name: 'BANK_BRANCH') this.bankBranch, @JsonKey(name: 'AADHAR_REF_ID') this.aadharRefId, @JsonKey(name: 'CATEGORY_DESC_ENG') this.categoryDescEng, @JsonKey(name: 'ENR_ID') this.enrId, @JsonKey(name: 'MICR') this.micr, @JsonKey(name: 'DISABILITY_TYPE') this.disabilityType, @JsonKey(name: 'DISABILITY_PERCENTAGE') this.disabilityPercentage, @JsonKey(name: 'AGE') this.age, @JsonKey(name: 'IS_DISABILITY') this.isDisability, @JsonKey(name: 'FAMILY_INCOME_VALUE') this.familyIncome, @JsonKey(name: 'JAN_AADHAR') this.janAadhar});
  factory _JanVerifiedMember.fromJson(Map<String, dynamic> json) => _$JanVerifiedMemberFromJson(json);

@override@JsonKey(name: 'NAME_EN') final  String? nameEn;
@override@JsonKey(name: 'NAME_LL') final  String? nameLl;
@override@JsonKey(name: 'SRDR_MID') final  String? srdrMid;
@override@JsonKey(name: 'FATHER_NAME_EN') final  String? fatherNameEn;
@override@JsonKey(name: 'FATHER_NAME_LL') final  String? fatherNameLl;
@override@JsonKey(name: 'DOB') final  String? dob;
@override@JsonKey(name: 'MOTHER_NAME_EN') final  String? motherNameEn;
@override@JsonKey(name: 'MOTHER_NAME_LL') final  String? motherNameLl;
@override@JsonKey(name: 'CAST') final  String? caste;
@override@JsonKey(name: 'GENDER') final  String? gender;
@override@JsonKey(name: 'MARITAL_STATUS') final  String? maritalStatus;
@override@JsonKey(name: 'SPOUCE_NAME_EN') final  String? spouseNameEn;
@override@JsonKey(name: 'SPOUCE_NAME_LL') final  String? spouseNameLl;
@override@JsonKey(name: 'MOBILE_NO') final  String? mobileNo;
@override@JsonKey(name: 'EMAIL') final  String? email;
@override@JsonKey(name: 'IS_ORPHAN') final  String? isOrphan;
@override@JsonKey(name: 'BANK') final  String? bank;
@override@JsonKey(name: 'ACCOUNT_NO') final  String? accountNo;
@override@JsonKey(name: 'IFSC_CODE') final  String? ifscCode;
@override@JsonKey(name: 'REL_WITH_HOF') final  String? relWithHof;
@override@JsonKey(name: 'PAN_NO') final  String? panNo;
@override@JsonKey(name: 'OCCUPATION') final  String? occupation;
@override@JsonKey(name: 'EDUCATION') final  String? education;
@override@JsonKey(name: 'RGHS_NO') final  String? rghsNo;
@override@JsonKey(name: 'BANK_BRANCH') final  String? bankBranch;
@override@JsonKey(name: 'AADHAR_REF_ID') final  String? aadharRefId;
@override@JsonKey(name: 'CATEGORY_DESC_ENG') final  String? categoryDescEng;
@override@JsonKey(name: 'ENR_ID') final  String? enrId;
@override@JsonKey(name: 'MICR') final  String? micr;
@override@JsonKey(name: 'DISABILITY_TYPE') final  String? disabilityType;
@override@JsonKey(name: 'DISABILITY_PERCENTAGE') final  String? disabilityPercentage;
@override@JsonKey(name: 'AGE') final  String? age;
@override@JsonKey(name: 'IS_DISABILITY') final  String? isDisability;
@override@JsonKey(name: 'FAMILY_INCOME_VALUE') final  String? familyIncome;
@override@JsonKey(name: 'JAN_AADHAR') final  String? janAadhar;

/// Create a copy of JanVerifiedMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JanVerifiedMemberCopyWith<_JanVerifiedMember> get copyWith => __$JanVerifiedMemberCopyWithImpl<_JanVerifiedMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JanVerifiedMemberToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JanVerifiedMember&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameLl, nameLl) || other.nameLl == nameLl)&&(identical(other.srdrMid, srdrMid) || other.srdrMid == srdrMid)&&(identical(other.fatherNameEn, fatherNameEn) || other.fatherNameEn == fatherNameEn)&&(identical(other.fatherNameLl, fatherNameLl) || other.fatherNameLl == fatherNameLl)&&(identical(other.dob, dob) || other.dob == dob)&&(identical(other.motherNameEn, motherNameEn) || other.motherNameEn == motherNameEn)&&(identical(other.motherNameLl, motherNameLl) || other.motherNameLl == motherNameLl)&&(identical(other.caste, caste) || other.caste == caste)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.maritalStatus, maritalStatus) || other.maritalStatus == maritalStatus)&&(identical(other.spouseNameEn, spouseNameEn) || other.spouseNameEn == spouseNameEn)&&(identical(other.spouseNameLl, spouseNameLl) || other.spouseNameLl == spouseNameLl)&&(identical(other.mobileNo, mobileNo) || other.mobileNo == mobileNo)&&(identical(other.email, email) || other.email == email)&&(identical(other.isOrphan, isOrphan) || other.isOrphan == isOrphan)&&(identical(other.bank, bank) || other.bank == bank)&&(identical(other.accountNo, accountNo) || other.accountNo == accountNo)&&(identical(other.ifscCode, ifscCode) || other.ifscCode == ifscCode)&&(identical(other.relWithHof, relWithHof) || other.relWithHof == relWithHof)&&(identical(other.panNo, panNo) || other.panNo == panNo)&&(identical(other.occupation, occupation) || other.occupation == occupation)&&(identical(other.education, education) || other.education == education)&&(identical(other.rghsNo, rghsNo) || other.rghsNo == rghsNo)&&(identical(other.bankBranch, bankBranch) || other.bankBranch == bankBranch)&&(identical(other.aadharRefId, aadharRefId) || other.aadharRefId == aadharRefId)&&(identical(other.categoryDescEng, categoryDescEng) || other.categoryDescEng == categoryDescEng)&&(identical(other.enrId, enrId) || other.enrId == enrId)&&(identical(other.micr, micr) || other.micr == micr)&&(identical(other.disabilityType, disabilityType) || other.disabilityType == disabilityType)&&(identical(other.disabilityPercentage, disabilityPercentage) || other.disabilityPercentage == disabilityPercentage)&&(identical(other.age, age) || other.age == age)&&(identical(other.isDisability, isDisability) || other.isDisability == isDisability)&&(identical(other.familyIncome, familyIncome) || other.familyIncome == familyIncome)&&(identical(other.janAadhar, janAadhar) || other.janAadhar == janAadhar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,nameEn,nameLl,srdrMid,fatherNameEn,fatherNameLl,dob,motherNameEn,motherNameLl,caste,gender,maritalStatus,spouseNameEn,spouseNameLl,mobileNo,email,isOrphan,bank,accountNo,ifscCode,relWithHof,panNo,occupation,education,rghsNo,bankBranch,aadharRefId,categoryDescEng,enrId,micr,disabilityType,disabilityPercentage,age,isDisability,familyIncome,janAadhar]);

@override
String toString() {
  return 'JanVerifiedMember(nameEn: $nameEn, nameLl: $nameLl, srdrMid: $srdrMid, fatherNameEn: $fatherNameEn, fatherNameLl: $fatherNameLl, dob: $dob, motherNameEn: $motherNameEn, motherNameLl: $motherNameLl, caste: $caste, gender: $gender, maritalStatus: $maritalStatus, spouseNameEn: $spouseNameEn, spouseNameLl: $spouseNameLl, mobileNo: $mobileNo, email: $email, isOrphan: $isOrphan, bank: $bank, accountNo: $accountNo, ifscCode: $ifscCode, relWithHof: $relWithHof, panNo: $panNo, occupation: $occupation, education: $education, rghsNo: $rghsNo, bankBranch: $bankBranch, aadharRefId: $aadharRefId, categoryDescEng: $categoryDescEng, enrId: $enrId, micr: $micr, disabilityType: $disabilityType, disabilityPercentage: $disabilityPercentage, age: $age, isDisability: $isDisability, familyIncome: $familyIncome, janAadhar: $janAadhar)';
}


}

/// @nodoc
abstract mixin class _$JanVerifiedMemberCopyWith<$Res> implements $JanVerifiedMemberCopyWith<$Res> {
  factory _$JanVerifiedMemberCopyWith(_JanVerifiedMember value, $Res Function(_JanVerifiedMember) _then) = __$JanVerifiedMemberCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'NAME_EN') String? nameEn,@JsonKey(name: 'NAME_LL') String? nameLl,@JsonKey(name: 'SRDR_MID') String? srdrMid,@JsonKey(name: 'FATHER_NAME_EN') String? fatherNameEn,@JsonKey(name: 'FATHER_NAME_LL') String? fatherNameLl,@JsonKey(name: 'DOB') String? dob,@JsonKey(name: 'MOTHER_NAME_EN') String? motherNameEn,@JsonKey(name: 'MOTHER_NAME_LL') String? motherNameLl,@JsonKey(name: 'CAST') String? caste,@JsonKey(name: 'GENDER') String? gender,@JsonKey(name: 'MARITAL_STATUS') String? maritalStatus,@JsonKey(name: 'SPOUCE_NAME_EN') String? spouseNameEn,@JsonKey(name: 'SPOUCE_NAME_LL') String? spouseNameLl,@JsonKey(name: 'MOBILE_NO') String? mobileNo,@JsonKey(name: 'EMAIL') String? email,@JsonKey(name: 'IS_ORPHAN') String? isOrphan,@JsonKey(name: 'BANK') String? bank,@JsonKey(name: 'ACCOUNT_NO') String? accountNo,@JsonKey(name: 'IFSC_CODE') String? ifscCode,@JsonKey(name: 'REL_WITH_HOF') String? relWithHof,@JsonKey(name: 'PAN_NO') String? panNo,@JsonKey(name: 'OCCUPATION') String? occupation,@JsonKey(name: 'EDUCATION') String? education,@JsonKey(name: 'RGHS_NO') String? rghsNo,@JsonKey(name: 'BANK_BRANCH') String? bankBranch,@JsonKey(name: 'AADHAR_REF_ID') String? aadharRefId,@JsonKey(name: 'CATEGORY_DESC_ENG') String? categoryDescEng,@JsonKey(name: 'ENR_ID') String? enrId,@JsonKey(name: 'MICR') String? micr,@JsonKey(name: 'DISABILITY_TYPE') String? disabilityType,@JsonKey(name: 'DISABILITY_PERCENTAGE') String? disabilityPercentage,@JsonKey(name: 'AGE') String? age,@JsonKey(name: 'IS_DISABILITY') String? isDisability,@JsonKey(name: 'FAMILY_INCOME_VALUE') String? familyIncome,@JsonKey(name: 'JAN_AADHAR') String? janAadhar
});




}
/// @nodoc
class __$JanVerifiedMemberCopyWithImpl<$Res>
    implements _$JanVerifiedMemberCopyWith<$Res> {
  __$JanVerifiedMemberCopyWithImpl(this._self, this._then);

  final _JanVerifiedMember _self;
  final $Res Function(_JanVerifiedMember) _then;

/// Create a copy of JanVerifiedMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nameEn = freezed,Object? nameLl = freezed,Object? srdrMid = freezed,Object? fatherNameEn = freezed,Object? fatherNameLl = freezed,Object? dob = freezed,Object? motherNameEn = freezed,Object? motherNameLl = freezed,Object? caste = freezed,Object? gender = freezed,Object? maritalStatus = freezed,Object? spouseNameEn = freezed,Object? spouseNameLl = freezed,Object? mobileNo = freezed,Object? email = freezed,Object? isOrphan = freezed,Object? bank = freezed,Object? accountNo = freezed,Object? ifscCode = freezed,Object? relWithHof = freezed,Object? panNo = freezed,Object? occupation = freezed,Object? education = freezed,Object? rghsNo = freezed,Object? bankBranch = freezed,Object? aadharRefId = freezed,Object? categoryDescEng = freezed,Object? enrId = freezed,Object? micr = freezed,Object? disabilityType = freezed,Object? disabilityPercentage = freezed,Object? age = freezed,Object? isDisability = freezed,Object? familyIncome = freezed,Object? janAadhar = freezed,}) {
  return _then(_JanVerifiedMember(
nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,nameLl: freezed == nameLl ? _self.nameLl : nameLl // ignore: cast_nullable_to_non_nullable
as String?,srdrMid: freezed == srdrMid ? _self.srdrMid : srdrMid // ignore: cast_nullable_to_non_nullable
as String?,fatherNameEn: freezed == fatherNameEn ? _self.fatherNameEn : fatherNameEn // ignore: cast_nullable_to_non_nullable
as String?,fatherNameLl: freezed == fatherNameLl ? _self.fatherNameLl : fatherNameLl // ignore: cast_nullable_to_non_nullable
as String?,dob: freezed == dob ? _self.dob : dob // ignore: cast_nullable_to_non_nullable
as String?,motherNameEn: freezed == motherNameEn ? _self.motherNameEn : motherNameEn // ignore: cast_nullable_to_non_nullable
as String?,motherNameLl: freezed == motherNameLl ? _self.motherNameLl : motherNameLl // ignore: cast_nullable_to_non_nullable
as String?,caste: freezed == caste ? _self.caste : caste // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,maritalStatus: freezed == maritalStatus ? _self.maritalStatus : maritalStatus // ignore: cast_nullable_to_non_nullable
as String?,spouseNameEn: freezed == spouseNameEn ? _self.spouseNameEn : spouseNameEn // ignore: cast_nullable_to_non_nullable
as String?,spouseNameLl: freezed == spouseNameLl ? _self.spouseNameLl : spouseNameLl // ignore: cast_nullable_to_non_nullable
as String?,mobileNo: freezed == mobileNo ? _self.mobileNo : mobileNo // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,isOrphan: freezed == isOrphan ? _self.isOrphan : isOrphan // ignore: cast_nullable_to_non_nullable
as String?,bank: freezed == bank ? _self.bank : bank // ignore: cast_nullable_to_non_nullable
as String?,accountNo: freezed == accountNo ? _self.accountNo : accountNo // ignore: cast_nullable_to_non_nullable
as String?,ifscCode: freezed == ifscCode ? _self.ifscCode : ifscCode // ignore: cast_nullable_to_non_nullable
as String?,relWithHof: freezed == relWithHof ? _self.relWithHof : relWithHof // ignore: cast_nullable_to_non_nullable
as String?,panNo: freezed == panNo ? _self.panNo : panNo // ignore: cast_nullable_to_non_nullable
as String?,occupation: freezed == occupation ? _self.occupation : occupation // ignore: cast_nullable_to_non_nullable
as String?,education: freezed == education ? _self.education : education // ignore: cast_nullable_to_non_nullable
as String?,rghsNo: freezed == rghsNo ? _self.rghsNo : rghsNo // ignore: cast_nullable_to_non_nullable
as String?,bankBranch: freezed == bankBranch ? _self.bankBranch : bankBranch // ignore: cast_nullable_to_non_nullable
as String?,aadharRefId: freezed == aadharRefId ? _self.aadharRefId : aadharRefId // ignore: cast_nullable_to_non_nullable
as String?,categoryDescEng: freezed == categoryDescEng ? _self.categoryDescEng : categoryDescEng // ignore: cast_nullable_to_non_nullable
as String?,enrId: freezed == enrId ? _self.enrId : enrId // ignore: cast_nullable_to_non_nullable
as String?,micr: freezed == micr ? _self.micr : micr // ignore: cast_nullable_to_non_nullable
as String?,disabilityType: freezed == disabilityType ? _self.disabilityType : disabilityType // ignore: cast_nullable_to_non_nullable
as String?,disabilityPercentage: freezed == disabilityPercentage ? _self.disabilityPercentage : disabilityPercentage // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as String?,isDisability: freezed == isDisability ? _self.isDisability : isDisability // ignore: cast_nullable_to_non_nullable
as String?,familyIncome: freezed == familyIncome ? _self.familyIncome : familyIncome // ignore: cast_nullable_to_non_nullable
as String?,janAadhar: freezed == janAadhar ? _self.janAadhar : janAadhar // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$JanSaveResponse {

@JsonKey(name: 'Response') String? get response;@JsonKey(name: 'Error') String? get error;
/// Create a copy of JanSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JanSaveResponseCopyWith<JanSaveResponse> get copyWith => _$JanSaveResponseCopyWithImpl<JanSaveResponse>(this as JanSaveResponse, _$identity);

  /// Serializes this JanSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JanSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'JanSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $JanSaveResponseCopyWith<$Res>  {
  factory $JanSaveResponseCopyWith(JanSaveResponse value, $Res Function(JanSaveResponse) _then) = _$JanSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$JanSaveResponseCopyWithImpl<$Res>
    implements $JanSaveResponseCopyWith<$Res> {
  _$JanSaveResponseCopyWithImpl(this._self, this._then);

  final JanSaveResponse _self;
  final $Res Function(JanSaveResponse) _then;

/// Create a copy of JanSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [JanSaveResponse].
extension JanSaveResponsePatterns on JanSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JanSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JanSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JanSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _JanSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JanSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _JanSaveResponse() when $default != null:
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
case _JanSaveResponse() when $default != null:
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
case _JanSaveResponse():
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
case _JanSaveResponse() when $default != null:
return $default(_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _JanSaveResponse implements JanSaveResponse {
  const _JanSaveResponse({@JsonKey(name: 'Response') this.response, @JsonKey(name: 'Error') this.error});
  factory _JanSaveResponse.fromJson(Map<String, dynamic> json) => _$JanSaveResponseFromJson(json);

@override@JsonKey(name: 'Response') final  String? response;
@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of JanSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JanSaveResponseCopyWith<_JanSaveResponse> get copyWith => __$JanSaveResponseCopyWithImpl<_JanSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JanSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JanSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'JanSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$JanSaveResponseCopyWith<$Res> implements $JanSaveResponseCopyWith<$Res> {
  factory _$JanSaveResponseCopyWith(_JanSaveResponse value, $Res Function(_JanSaveResponse) _then) = __$JanSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$JanSaveResponseCopyWithImpl<$Res>
    implements _$JanSaveResponseCopyWith<$Res> {
  __$JanSaveResponseCopyWithImpl(this._self, this._then);

  final _JanSaveResponse _self;
  final $Res Function(_JanSaveResponse) _then;

/// Create a copy of JanSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_JanSaveResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
