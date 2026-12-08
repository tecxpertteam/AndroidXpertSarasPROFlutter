// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'farmer_collection_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FarmerCollListResponse {

@JsonKey(name: 'MPGetListWithALL') List<FarmerCollMpItem>? get farmers;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of FarmerCollListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerCollListResponseCopyWith<FarmerCollListResponse> get copyWith => _$FarmerCollListResponseCopyWithImpl<FarmerCollListResponse>(this as FarmerCollListResponse, _$identity);

  /// Serializes this FarmerCollListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerCollListResponse&&const DeepCollectionEquality().equals(other.farmers, farmers)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(farmers),errorMsg);

@override
String toString() {
  return 'FarmerCollListResponse(farmers: $farmers, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $FarmerCollListResponseCopyWith<$Res>  {
  factory $FarmerCollListResponseCopyWith(FarmerCollListResponse value, $Res Function(FarmerCollListResponse) _then) = _$FarmerCollListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPGetListWithALL') List<FarmerCollMpItem>? farmers,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$FarmerCollListResponseCopyWithImpl<$Res>
    implements $FarmerCollListResponseCopyWith<$Res> {
  _$FarmerCollListResponseCopyWithImpl(this._self, this._then);

  final FarmerCollListResponse _self;
  final $Res Function(FarmerCollListResponse) _then;

/// Create a copy of FarmerCollListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? farmers = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
farmers: freezed == farmers ? _self.farmers : farmers // ignore: cast_nullable_to_non_nullable
as List<FarmerCollMpItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerCollListResponse].
extension FarmerCollListResponsePatterns on FarmerCollListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerCollListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerCollListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerCollListResponse value)  $default,){
final _that = this;
switch (_that) {
case _FarmerCollListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerCollListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerCollListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPGetListWithALL')  List<FarmerCollMpItem>? farmers, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerCollListResponse() when $default != null:
return $default(_that.farmers,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPGetListWithALL')  List<FarmerCollMpItem>? farmers, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _FarmerCollListResponse():
return $default(_that.farmers,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPGetListWithALL')  List<FarmerCollMpItem>? farmers, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _FarmerCollListResponse() when $default != null:
return $default(_that.farmers,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerCollListResponse implements FarmerCollListResponse {
  const _FarmerCollListResponse({@JsonKey(name: 'MPGetListWithALL') final  List<FarmerCollMpItem>? farmers, @JsonKey(name: 'Error_Msg') this.errorMsg}): _farmers = farmers;
  factory _FarmerCollListResponse.fromJson(Map<String, dynamic> json) => _$FarmerCollListResponseFromJson(json);

 final  List<FarmerCollMpItem>? _farmers;
@override@JsonKey(name: 'MPGetListWithALL') List<FarmerCollMpItem>? get farmers {
  final value = _farmers;
  if (value == null) return null;
  if (_farmers is EqualUnmodifiableListView) return _farmers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of FarmerCollListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerCollListResponseCopyWith<_FarmerCollListResponse> get copyWith => __$FarmerCollListResponseCopyWithImpl<_FarmerCollListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerCollListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerCollListResponse&&const DeepCollectionEquality().equals(other._farmers, _farmers)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_farmers),errorMsg);

@override
String toString() {
  return 'FarmerCollListResponse(farmers: $farmers, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$FarmerCollListResponseCopyWith<$Res> implements $FarmerCollListResponseCopyWith<$Res> {
  factory _$FarmerCollListResponseCopyWith(_FarmerCollListResponse value, $Res Function(_FarmerCollListResponse) _then) = __$FarmerCollListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPGetListWithALL') List<FarmerCollMpItem>? farmers,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$FarmerCollListResponseCopyWithImpl<$Res>
    implements _$FarmerCollListResponseCopyWith<$Res> {
  __$FarmerCollListResponseCopyWithImpl(this._self, this._then);

  final _FarmerCollListResponse _self;
  final $Res Function(_FarmerCollListResponse) _then;

/// Create a copy of FarmerCollListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? farmers = freezed,Object? errorMsg = freezed,}) {
  return _then(_FarmerCollListResponse(
farmers: freezed == farmers ? _self._farmers : farmers // ignore: cast_nullable_to_non_nullable
as List<FarmerCollMpItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FarmerCollMpItem {

@JsonKey(name: 'MP_Name') String? get mpName;@JsonKey(name: 'MP_Code') String? get mpCode;@JsonKey(name: 'MP_Code_VLC_Uploader') String? get mpCodeVlcUploader;@JsonKey(name: 'Father_Name') String? get fatherName;@JsonKey(name: 'Result') String? get result;
/// Create a copy of FarmerCollMpItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerCollMpItemCopyWith<FarmerCollMpItem> get copyWith => _$FarmerCollMpItemCopyWithImpl<FarmerCollMpItem>(this as FarmerCollMpItem, _$identity);

  /// Serializes this FarmerCollMpItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerCollMpItem&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mpName,mpCode,mpCodeVlcUploader,fatherName,result);

@override
String toString() {
  return 'FarmerCollMpItem(mpName: $mpName, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, fatherName: $fatherName, result: $result)';
}


}

/// @nodoc
abstract mixin class $FarmerCollMpItemCopyWith<$Res>  {
  factory $FarmerCollMpItemCopyWith(FarmerCollMpItem value, $Res Function(FarmerCollMpItem) _then) = _$FarmerCollMpItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Father_Name') String? fatherName,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$FarmerCollMpItemCopyWithImpl<$Res>
    implements $FarmerCollMpItemCopyWith<$Res> {
  _$FarmerCollMpItemCopyWithImpl(this._self, this._then);

  final FarmerCollMpItem _self;
  final $Res Function(FarmerCollMpItem) _then;

/// Create a copy of FarmerCollMpItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mpName = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? fatherName = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerCollMpItem].
extension FarmerCollMpItemPatterns on FarmerCollMpItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerCollMpItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerCollMpItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerCollMpItem value)  $default,){
final _that = this;
switch (_that) {
case _FarmerCollMpItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerCollMpItem value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerCollMpItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerCollMpItem() when $default != null:
return $default(_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.fatherName,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _FarmerCollMpItem():
return $default(_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.fatherName,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _FarmerCollMpItem() when $default != null:
return $default(_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.fatherName,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerCollMpItem implements FarmerCollMpItem {
  const _FarmerCollMpItem({@JsonKey(name: 'MP_Name') this.mpName, @JsonKey(name: 'MP_Code') this.mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader') this.mpCodeVlcUploader, @JsonKey(name: 'Father_Name') this.fatherName, @JsonKey(name: 'Result') this.result});
  factory _FarmerCollMpItem.fromJson(Map<String, dynamic> json) => _$FarmerCollMpItemFromJson(json);

@override@JsonKey(name: 'MP_Name') final  String? mpName;
@override@JsonKey(name: 'MP_Code') final  String? mpCode;
@override@JsonKey(name: 'MP_Code_VLC_Uploader') final  String? mpCodeVlcUploader;
@override@JsonKey(name: 'Father_Name') final  String? fatherName;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of FarmerCollMpItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerCollMpItemCopyWith<_FarmerCollMpItem> get copyWith => __$FarmerCollMpItemCopyWithImpl<_FarmerCollMpItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerCollMpItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerCollMpItem&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mpName,mpCode,mpCodeVlcUploader,fatherName,result);

@override
String toString() {
  return 'FarmerCollMpItem(mpName: $mpName, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, fatherName: $fatherName, result: $result)';
}


}

/// @nodoc
abstract mixin class _$FarmerCollMpItemCopyWith<$Res> implements $FarmerCollMpItemCopyWith<$Res> {
  factory _$FarmerCollMpItemCopyWith(_FarmerCollMpItem value, $Res Function(_FarmerCollMpItem) _then) = __$FarmerCollMpItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Father_Name') String? fatherName,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$FarmerCollMpItemCopyWithImpl<$Res>
    implements _$FarmerCollMpItemCopyWith<$Res> {
  __$FarmerCollMpItemCopyWithImpl(this._self, this._then);

  final _FarmerCollMpItem _self;
  final $Res Function(_FarmerCollMpItem) _then;

/// Create a copy of FarmerCollMpItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mpName = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? fatherName = freezed,Object? result = freezed,}) {
  return _then(_FarmerCollMpItem(
mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FarmerCollLedgerResponse {

@JsonKey(name: 'MPGetLedger') List<FarmerCollLedgerRow>? get rows;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of FarmerCollLedgerResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerCollLedgerResponseCopyWith<FarmerCollLedgerResponse> get copyWith => _$FarmerCollLedgerResponseCopyWithImpl<FarmerCollLedgerResponse>(this as FarmerCollLedgerResponse, _$identity);

  /// Serializes this FarmerCollLedgerResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerCollLedgerResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),errorMsg);

@override
String toString() {
  return 'FarmerCollLedgerResponse(rows: $rows, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $FarmerCollLedgerResponseCopyWith<$Res>  {
  factory $FarmerCollLedgerResponseCopyWith(FarmerCollLedgerResponse value, $Res Function(FarmerCollLedgerResponse) _then) = _$FarmerCollLedgerResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPGetLedger') List<FarmerCollLedgerRow>? rows,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$FarmerCollLedgerResponseCopyWithImpl<$Res>
    implements $FarmerCollLedgerResponseCopyWith<$Res> {
  _$FarmerCollLedgerResponseCopyWithImpl(this._self, this._then);

  final FarmerCollLedgerResponse _self;
  final $Res Function(FarmerCollLedgerResponse) _then;

/// Create a copy of FarmerCollLedgerResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<FarmerCollLedgerRow>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerCollLedgerResponse].
extension FarmerCollLedgerResponsePatterns on FarmerCollLedgerResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerCollLedgerResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerCollLedgerResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerCollLedgerResponse value)  $default,){
final _that = this;
switch (_that) {
case _FarmerCollLedgerResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerCollLedgerResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerCollLedgerResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPGetLedger')  List<FarmerCollLedgerRow>? rows, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerCollLedgerResponse() when $default != null:
return $default(_that.rows,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPGetLedger')  List<FarmerCollLedgerRow>? rows, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _FarmerCollLedgerResponse():
return $default(_that.rows,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPGetLedger')  List<FarmerCollLedgerRow>? rows, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _FarmerCollLedgerResponse() when $default != null:
return $default(_that.rows,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerCollLedgerResponse implements FarmerCollLedgerResponse {
  const _FarmerCollLedgerResponse({@JsonKey(name: 'MPGetLedger') final  List<FarmerCollLedgerRow>? rows, @JsonKey(name: 'Error_Msg') this.errorMsg}): _rows = rows;
  factory _FarmerCollLedgerResponse.fromJson(Map<String, dynamic> json) => _$FarmerCollLedgerResponseFromJson(json);

 final  List<FarmerCollLedgerRow>? _rows;
@override@JsonKey(name: 'MPGetLedger') List<FarmerCollLedgerRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of FarmerCollLedgerResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerCollLedgerResponseCopyWith<_FarmerCollLedgerResponse> get copyWith => __$FarmerCollLedgerResponseCopyWithImpl<_FarmerCollLedgerResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerCollLedgerResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerCollLedgerResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),errorMsg);

@override
String toString() {
  return 'FarmerCollLedgerResponse(rows: $rows, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$FarmerCollLedgerResponseCopyWith<$Res> implements $FarmerCollLedgerResponseCopyWith<$Res> {
  factory _$FarmerCollLedgerResponseCopyWith(_FarmerCollLedgerResponse value, $Res Function(_FarmerCollLedgerResponse) _then) = __$FarmerCollLedgerResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPGetLedger') List<FarmerCollLedgerRow>? rows,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$FarmerCollLedgerResponseCopyWithImpl<$Res>
    implements _$FarmerCollLedgerResponseCopyWith<$Res> {
  __$FarmerCollLedgerResponseCopyWithImpl(this._self, this._then);

  final _FarmerCollLedgerResponse _self;
  final $Res Function(_FarmerCollLedgerResponse) _then;

/// Create a copy of FarmerCollLedgerResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? errorMsg = freezed,}) {
  return _then(_FarmerCollLedgerResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<FarmerCollLedgerRow>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FarmerCollLedgerRow {

@JsonKey(name: 'Date') String? get date;@JsonKey(name: 'Shift') String? get shift;@JsonKey(name: 'MP_CODE') String? get mpCode;@JsonKey(name: 'UOM') String? get uom;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'FAT(%)') String? get fatPct;@JsonKey(name: 'SNF(%)') String? get snfPct;@JsonKey(name: 'Amount') String? get amount;@JsonKey(name: 'Incentive_Rate') String? get incentiveRate;@JsonKey(name: 'Incentive_Amt') String? get incentiveAmt;@JsonKey(name: 'FATKG') String? get fatKg;@JsonKey(name: 'SNFKG') String? get snfKg;@JsonKey(name: 'Result') String? get result;
/// Create a copy of FarmerCollLedgerRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerCollLedgerRowCopyWith<FarmerCollLedgerRow> get copyWith => _$FarmerCollLedgerRowCopyWithImpl<FarmerCollLedgerRow>(this as FarmerCollLedgerRow, _$identity);

  /// Serializes this FarmerCollLedgerRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerCollLedgerRow&&(identical(other.date, date) || other.date == date)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.uom, uom) || other.uom == uom)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fatPct, fatPct) || other.fatPct == fatPct)&&(identical(other.snfPct, snfPct) || other.snfPct == snfPct)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.incentiveRate, incentiveRate) || other.incentiveRate == incentiveRate)&&(identical(other.incentiveAmt, incentiveAmt) || other.incentiveAmt == incentiveAmt)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,shift,mpCode,uom,qty,fatPct,snfPct,amount,incentiveRate,incentiveAmt,fatKg,snfKg,result);

@override
String toString() {
  return 'FarmerCollLedgerRow(date: $date, shift: $shift, mpCode: $mpCode, uom: $uom, qty: $qty, fatPct: $fatPct, snfPct: $snfPct, amount: $amount, incentiveRate: $incentiveRate, incentiveAmt: $incentiveAmt, fatKg: $fatKg, snfKg: $snfKg, result: $result)';
}


}

/// @nodoc
abstract mixin class $FarmerCollLedgerRowCopyWith<$Res>  {
  factory $FarmerCollLedgerRowCopyWith(FarmerCollLedgerRow value, $Res Function(FarmerCollLedgerRow) _then) = _$FarmerCollLedgerRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Date') String? date,@JsonKey(name: 'Shift') String? shift,@JsonKey(name: 'MP_CODE') String? mpCode,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT(%)') String? fatPct,@JsonKey(name: 'SNF(%)') String? snfPct,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Incentive_Rate') String? incentiveRate,@JsonKey(name: 'Incentive_Amt') String? incentiveAmt,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$FarmerCollLedgerRowCopyWithImpl<$Res>
    implements $FarmerCollLedgerRowCopyWith<$Res> {
  _$FarmerCollLedgerRowCopyWithImpl(this._self, this._then);

  final FarmerCollLedgerRow _self;
  final $Res Function(FarmerCollLedgerRow) _then;

/// Create a copy of FarmerCollLedgerRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = freezed,Object? shift = freezed,Object? mpCode = freezed,Object? uom = freezed,Object? qty = freezed,Object? fatPct = freezed,Object? snfPct = freezed,Object? amount = freezed,Object? incentiveRate = freezed,Object? incentiveAmt = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fatPct: freezed == fatPct ? _self.fatPct : fatPct // ignore: cast_nullable_to_non_nullable
as String?,snfPct: freezed == snfPct ? _self.snfPct : snfPct // ignore: cast_nullable_to_non_nullable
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


/// Adds pattern-matching-related methods to [FarmerCollLedgerRow].
extension FarmerCollLedgerRowPatterns on FarmerCollLedgerRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerCollLedgerRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerCollLedgerRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerCollLedgerRow value)  $default,){
final _that = this;
switch (_that) {
case _FarmerCollLedgerRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerCollLedgerRow value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerCollLedgerRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Date')  String? date, @JsonKey(name: 'Shift')  String? shift, @JsonKey(name: 'MP_CODE')  String? mpCode, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT(%)')  String? fatPct, @JsonKey(name: 'SNF(%)')  String? snfPct, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Incentive_Rate')  String? incentiveRate, @JsonKey(name: 'Incentive_Amt')  String? incentiveAmt, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerCollLedgerRow() when $default != null:
return $default(_that.date,_that.shift,_that.mpCode,_that.uom,_that.qty,_that.fatPct,_that.snfPct,_that.amount,_that.incentiveRate,_that.incentiveAmt,_that.fatKg,_that.snfKg,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Date')  String? date, @JsonKey(name: 'Shift')  String? shift, @JsonKey(name: 'MP_CODE')  String? mpCode, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT(%)')  String? fatPct, @JsonKey(name: 'SNF(%)')  String? snfPct, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Incentive_Rate')  String? incentiveRate, @JsonKey(name: 'Incentive_Amt')  String? incentiveAmt, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _FarmerCollLedgerRow():
return $default(_that.date,_that.shift,_that.mpCode,_that.uom,_that.qty,_that.fatPct,_that.snfPct,_that.amount,_that.incentiveRate,_that.incentiveAmt,_that.fatKg,_that.snfKg,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Date')  String? date, @JsonKey(name: 'Shift')  String? shift, @JsonKey(name: 'MP_CODE')  String? mpCode, @JsonKey(name: 'UOM')  String? uom, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT(%)')  String? fatPct, @JsonKey(name: 'SNF(%)')  String? snfPct, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Incentive_Rate')  String? incentiveRate, @JsonKey(name: 'Incentive_Amt')  String? incentiveAmt, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _FarmerCollLedgerRow() when $default != null:
return $default(_that.date,_that.shift,_that.mpCode,_that.uom,_that.qty,_that.fatPct,_that.snfPct,_that.amount,_that.incentiveRate,_that.incentiveAmt,_that.fatKg,_that.snfKg,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerCollLedgerRow implements FarmerCollLedgerRow {
  const _FarmerCollLedgerRow({@JsonKey(name: 'Date') this.date, @JsonKey(name: 'Shift') this.shift, @JsonKey(name: 'MP_CODE') this.mpCode, @JsonKey(name: 'UOM') this.uom, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'FAT(%)') this.fatPct, @JsonKey(name: 'SNF(%)') this.snfPct, @JsonKey(name: 'Amount') this.amount, @JsonKey(name: 'Incentive_Rate') this.incentiveRate, @JsonKey(name: 'Incentive_Amt') this.incentiveAmt, @JsonKey(name: 'FATKG') this.fatKg, @JsonKey(name: 'SNFKG') this.snfKg, @JsonKey(name: 'Result') this.result});
  factory _FarmerCollLedgerRow.fromJson(Map<String, dynamic> json) => _$FarmerCollLedgerRowFromJson(json);

@override@JsonKey(name: 'Date') final  String? date;
@override@JsonKey(name: 'Shift') final  String? shift;
@override@JsonKey(name: 'MP_CODE') final  String? mpCode;
@override@JsonKey(name: 'UOM') final  String? uom;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'FAT(%)') final  String? fatPct;
@override@JsonKey(name: 'SNF(%)') final  String? snfPct;
@override@JsonKey(name: 'Amount') final  String? amount;
@override@JsonKey(name: 'Incentive_Rate') final  String? incentiveRate;
@override@JsonKey(name: 'Incentive_Amt') final  String? incentiveAmt;
@override@JsonKey(name: 'FATKG') final  String? fatKg;
@override@JsonKey(name: 'SNFKG') final  String? snfKg;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of FarmerCollLedgerRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerCollLedgerRowCopyWith<_FarmerCollLedgerRow> get copyWith => __$FarmerCollLedgerRowCopyWithImpl<_FarmerCollLedgerRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerCollLedgerRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerCollLedgerRow&&(identical(other.date, date) || other.date == date)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.uom, uom) || other.uom == uom)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fatPct, fatPct) || other.fatPct == fatPct)&&(identical(other.snfPct, snfPct) || other.snfPct == snfPct)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.incentiveRate, incentiveRate) || other.incentiveRate == incentiveRate)&&(identical(other.incentiveAmt, incentiveAmt) || other.incentiveAmt == incentiveAmt)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,shift,mpCode,uom,qty,fatPct,snfPct,amount,incentiveRate,incentiveAmt,fatKg,snfKg,result);

@override
String toString() {
  return 'FarmerCollLedgerRow(date: $date, shift: $shift, mpCode: $mpCode, uom: $uom, qty: $qty, fatPct: $fatPct, snfPct: $snfPct, amount: $amount, incentiveRate: $incentiveRate, incentiveAmt: $incentiveAmt, fatKg: $fatKg, snfKg: $snfKg, result: $result)';
}


}

/// @nodoc
abstract mixin class _$FarmerCollLedgerRowCopyWith<$Res> implements $FarmerCollLedgerRowCopyWith<$Res> {
  factory _$FarmerCollLedgerRowCopyWith(_FarmerCollLedgerRow value, $Res Function(_FarmerCollLedgerRow) _then) = __$FarmerCollLedgerRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Date') String? date,@JsonKey(name: 'Shift') String? shift,@JsonKey(name: 'MP_CODE') String? mpCode,@JsonKey(name: 'UOM') String? uom,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT(%)') String? fatPct,@JsonKey(name: 'SNF(%)') String? snfPct,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Incentive_Rate') String? incentiveRate,@JsonKey(name: 'Incentive_Amt') String? incentiveAmt,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$FarmerCollLedgerRowCopyWithImpl<$Res>
    implements _$FarmerCollLedgerRowCopyWith<$Res> {
  __$FarmerCollLedgerRowCopyWithImpl(this._self, this._then);

  final _FarmerCollLedgerRow _self;
  final $Res Function(_FarmerCollLedgerRow) _then;

/// Create a copy of FarmerCollLedgerRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = freezed,Object? shift = freezed,Object? mpCode = freezed,Object? uom = freezed,Object? qty = freezed,Object? fatPct = freezed,Object? snfPct = freezed,Object? amount = freezed,Object? incentiveRate = freezed,Object? incentiveAmt = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? result = freezed,}) {
  return _then(_FarmerCollLedgerRow(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,uom: freezed == uom ? _self.uom : uom // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fatPct: freezed == fatPct ? _self.fatPct : fatPct // ignore: cast_nullable_to_non_nullable
as String?,snfPct: freezed == snfPct ? _self.snfPct : snfPct // ignore: cast_nullable_to_non_nullable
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

// dart format on
