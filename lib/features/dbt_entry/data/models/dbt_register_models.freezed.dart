// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dbt_register_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DbtGetSummaryResponse {

@JsonKey(name: 'Loving') List<DbtSummaryLovingItem>? get loving;
/// Create a copy of DbtGetSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DbtGetSummaryResponseCopyWith<DbtGetSummaryResponse> get copyWith => _$DbtGetSummaryResponseCopyWithImpl<DbtGetSummaryResponse>(this as DbtGetSummaryResponse, _$identity);

  /// Serializes this DbtGetSummaryResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DbtGetSummaryResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'DbtGetSummaryResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $DbtGetSummaryResponseCopyWith<$Res>  {
  factory $DbtGetSummaryResponseCopyWith(DbtGetSummaryResponse value, $Res Function(DbtGetSummaryResponse) _then) = _$DbtGetSummaryResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<DbtSummaryLovingItem>? loving
});




}
/// @nodoc
class _$DbtGetSummaryResponseCopyWithImpl<$Res>
    implements $DbtGetSummaryResponseCopyWith<$Res> {
  _$DbtGetSummaryResponseCopyWithImpl(this._self, this._then);

  final DbtGetSummaryResponse _self;
  final $Res Function(DbtGetSummaryResponse) _then;

/// Create a copy of DbtGetSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<DbtSummaryLovingItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [DbtGetSummaryResponse].
extension DbtGetSummaryResponsePatterns on DbtGetSummaryResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DbtGetSummaryResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DbtGetSummaryResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DbtGetSummaryResponse value)  $default,){
final _that = this;
switch (_that) {
case _DbtGetSummaryResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DbtGetSummaryResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DbtGetSummaryResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DbtSummaryLovingItem>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DbtGetSummaryResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DbtSummaryLovingItem>? loving)  $default,) {final _that = this;
switch (_that) {
case _DbtGetSummaryResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<DbtSummaryLovingItem>? loving)?  $default,) {final _that = this;
switch (_that) {
case _DbtGetSummaryResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DbtGetSummaryResponse implements DbtGetSummaryResponse {
  const _DbtGetSummaryResponse({@JsonKey(name: 'Loving') final  List<DbtSummaryLovingItem>? loving}): _loving = loving;
  factory _DbtGetSummaryResponse.fromJson(Map<String, dynamic> json) => _$DbtGetSummaryResponseFromJson(json);

 final  List<DbtSummaryLovingItem>? _loving;
@override@JsonKey(name: 'Loving') List<DbtSummaryLovingItem>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of DbtGetSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DbtGetSummaryResponseCopyWith<_DbtGetSummaryResponse> get copyWith => __$DbtGetSummaryResponseCopyWithImpl<_DbtGetSummaryResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DbtGetSummaryResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DbtGetSummaryResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'DbtGetSummaryResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$DbtGetSummaryResponseCopyWith<$Res> implements $DbtGetSummaryResponseCopyWith<$Res> {
  factory _$DbtGetSummaryResponseCopyWith(_DbtGetSummaryResponse value, $Res Function(_DbtGetSummaryResponse) _then) = __$DbtGetSummaryResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<DbtSummaryLovingItem>? loving
});




}
/// @nodoc
class __$DbtGetSummaryResponseCopyWithImpl<$Res>
    implements _$DbtGetSummaryResponseCopyWith<$Res> {
  __$DbtGetSummaryResponseCopyWithImpl(this._self, this._then);

  final _DbtGetSummaryResponse _self;
  final $Res Function(_DbtGetSummaryResponse) _then;

/// Create a copy of DbtGetSummaryResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_DbtGetSummaryResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<DbtSummaryLovingItem>?,
  ));
}


}


/// @nodoc
mixin _$DbtSummaryLovingItem {

@JsonKey(name: 'Response_Code') List<DbtSummaryRow>? get responseCode;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'ERROR_Code') String? get errorCode;
/// Create a copy of DbtSummaryLovingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DbtSummaryLovingItemCopyWith<DbtSummaryLovingItem> get copyWith => _$DbtSummaryLovingItemCopyWithImpl<DbtSummaryLovingItem>(this as DbtSummaryLovingItem, _$identity);

  /// Serializes this DbtSummaryLovingItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DbtSummaryLovingItem&&const DeepCollectionEquality().equals(other.responseCode, responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(responseCode),result,errorCode);

@override
String toString() {
  return 'DbtSummaryLovingItem(responseCode: $responseCode, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $DbtSummaryLovingItemCopyWith<$Res>  {
  factory $DbtSummaryLovingItemCopyWith(DbtSummaryLovingItem value, $Res Function(DbtSummaryLovingItem) _then) = _$DbtSummaryLovingItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response_Code') List<DbtSummaryRow>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class _$DbtSummaryLovingItemCopyWithImpl<$Res>
    implements $DbtSummaryLovingItemCopyWith<$Res> {
  _$DbtSummaryLovingItemCopyWithImpl(this._self, this._then);

  final DbtSummaryLovingItem _self;
  final $Res Function(DbtSummaryLovingItem) _then;

/// Create a copy of DbtSummaryLovingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_self.copyWith(
responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<DbtSummaryRow>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DbtSummaryLovingItem].
extension DbtSummaryLovingItemPatterns on DbtSummaryLovingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DbtSummaryLovingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DbtSummaryLovingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DbtSummaryLovingItem value)  $default,){
final _that = this;
switch (_that) {
case _DbtSummaryLovingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DbtSummaryLovingItem value)?  $default,){
final _that = this;
switch (_that) {
case _DbtSummaryLovingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<DbtSummaryRow>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DbtSummaryLovingItem() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<DbtSummaryRow>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _DbtSummaryLovingItem():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response_Code')  List<DbtSummaryRow>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _DbtSummaryLovingItem() when $default != null:
return $default(_that.responseCode,_that.result,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DbtSummaryLovingItem implements DbtSummaryLovingItem {
  const _DbtSummaryLovingItem({@JsonKey(name: 'Response_Code') final  List<DbtSummaryRow>? responseCode, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'ERROR_Code') this.errorCode}): _responseCode = responseCode;
  factory _DbtSummaryLovingItem.fromJson(Map<String, dynamic> json) => _$DbtSummaryLovingItemFromJson(json);

 final  List<DbtSummaryRow>? _responseCode;
@override@JsonKey(name: 'Response_Code') List<DbtSummaryRow>? get responseCode {
  final value = _responseCode;
  if (value == null) return null;
  if (_responseCode is EqualUnmodifiableListView) return _responseCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;

/// Create a copy of DbtSummaryLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DbtSummaryLovingItemCopyWith<_DbtSummaryLovingItem> get copyWith => __$DbtSummaryLovingItemCopyWithImpl<_DbtSummaryLovingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DbtSummaryLovingItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DbtSummaryLovingItem&&const DeepCollectionEquality().equals(other._responseCode, _responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_responseCode),result,errorCode);

@override
String toString() {
  return 'DbtSummaryLovingItem(responseCode: $responseCode, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$DbtSummaryLovingItemCopyWith<$Res> implements $DbtSummaryLovingItemCopyWith<$Res> {
  factory _$DbtSummaryLovingItemCopyWith(_DbtSummaryLovingItem value, $Res Function(_DbtSummaryLovingItem) _then) = __$DbtSummaryLovingItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response_Code') List<DbtSummaryRow>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class __$DbtSummaryLovingItemCopyWithImpl<$Res>
    implements _$DbtSummaryLovingItemCopyWith<$Res> {
  __$DbtSummaryLovingItemCopyWithImpl(this._self, this._then);

  final _DbtSummaryLovingItem _self;
  final $Res Function(_DbtSummaryLovingItem) _then;

/// Create a copy of DbtSummaryLovingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_DbtSummaryLovingItem(
responseCode: freezed == responseCode ? _self._responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<DbtSummaryRow>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DbtSummaryRow {

@JsonKey(name: 'Status') String? get status;@JsonKey(name: 'MP_IFSC_No') String? get mpIfscNo;@JsonKey(name: 'MP_Name') String? get mpName;@JsonKey(name: 'MP_Bank') String? get mpBank;@JsonKey(name: 'Amount') String? get amount;@JsonKey(name: 'MP_Code_VLC_Uploader') String? get mpCodeVlcUploader;@JsonKey(name: 'VLC_Name') String? get vlcName;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'VLC_Code') String? get vlcCode;@JsonKey(name: 'PK_Id') String? get pkId;@JsonKey(name: 'VLC_Code_VLC_Uploader') String? get vlcCodeUploader;@JsonKey(name: 'MP_Account_No') String? get mpAccountNo;@JsonKey(name: 'MP_Code') String? get mpCode;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'Father_Name') String? get fatherName;
/// Create a copy of DbtSummaryRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DbtSummaryRowCopyWith<DbtSummaryRow> get copyWith => _$DbtSummaryRowCopyWithImpl<DbtSummaryRow>(this as DbtSummaryRow, _$identity);

  /// Serializes this DbtSummaryRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DbtSummaryRow&&(identical(other.status, status) || other.status == status)&&(identical(other.mpIfscNo, mpIfscNo) || other.mpIfscNo == mpIfscNo)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpBank, mpBank) || other.mpBank == mpBank)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.result, result) || other.result == result)&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.mpAccountNo, mpAccountNo) || other.mpAccountNo == mpAccountNo)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,mpIfscNo,mpName,mpBank,amount,mpCodeVlcUploader,vlcName,result,vlcCode,pkId,vlcCodeUploader,mpAccountNo,mpCode,qty,fatherName);

@override
String toString() {
  return 'DbtSummaryRow(status: $status, mpIfscNo: $mpIfscNo, mpName: $mpName, mpBank: $mpBank, amount: $amount, mpCodeVlcUploader: $mpCodeVlcUploader, vlcName: $vlcName, result: $result, vlcCode: $vlcCode, pkId: $pkId, vlcCodeUploader: $vlcCodeUploader, mpAccountNo: $mpAccountNo, mpCode: $mpCode, qty: $qty, fatherName: $fatherName)';
}


}

/// @nodoc
abstract mixin class $DbtSummaryRowCopyWith<$Res>  {
  factory $DbtSummaryRowCopyWith(DbtSummaryRow value, $Res Function(DbtSummaryRow) _then) = _$DbtSummaryRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Status') String? status,@JsonKey(name: 'MP_IFSC_No') String? mpIfscNo,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Bank') String? mpBank,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'PK_Id') String? pkId,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'MP_Account_No') String? mpAccountNo,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Father_Name') String? fatherName
});




}
/// @nodoc
class _$DbtSummaryRowCopyWithImpl<$Res>
    implements $DbtSummaryRowCopyWith<$Res> {
  _$DbtSummaryRowCopyWithImpl(this._self, this._then);

  final DbtSummaryRow _self;
  final $Res Function(DbtSummaryRow) _then;

/// Create a copy of DbtSummaryRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? mpIfscNo = freezed,Object? mpName = freezed,Object? mpBank = freezed,Object? amount = freezed,Object? mpCodeVlcUploader = freezed,Object? vlcName = freezed,Object? result = freezed,Object? vlcCode = freezed,Object? pkId = freezed,Object? vlcCodeUploader = freezed,Object? mpAccountNo = freezed,Object? mpCode = freezed,Object? qty = freezed,Object? fatherName = freezed,}) {
  return _then(_self.copyWith(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,mpIfscNo: freezed == mpIfscNo ? _self.mpIfscNo : mpIfscNo // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpBank: freezed == mpBank ? _self.mpBank : mpBank // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,mpAccountNo: freezed == mpAccountNo ? _self.mpAccountNo : mpAccountNo // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DbtSummaryRow].
extension DbtSummaryRowPatterns on DbtSummaryRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DbtSummaryRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DbtSummaryRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DbtSummaryRow value)  $default,){
final _that = this;
switch (_that) {
case _DbtSummaryRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DbtSummaryRow value)?  $default,){
final _that = this;
switch (_that) {
case _DbtSummaryRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_IFSC_No')  String? mpIfscNo, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Bank')  String? mpBank, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'PK_Id')  String? pkId, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'MP_Account_No')  String? mpAccountNo, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Father_Name')  String? fatherName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DbtSummaryRow() when $default != null:
return $default(_that.status,_that.mpIfscNo,_that.mpName,_that.mpBank,_that.amount,_that.mpCodeVlcUploader,_that.vlcName,_that.result,_that.vlcCode,_that.pkId,_that.vlcCodeUploader,_that.mpAccountNo,_that.mpCode,_that.qty,_that.fatherName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_IFSC_No')  String? mpIfscNo, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Bank')  String? mpBank, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'PK_Id')  String? pkId, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'MP_Account_No')  String? mpAccountNo, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Father_Name')  String? fatherName)  $default,) {final _that = this;
switch (_that) {
case _DbtSummaryRow():
return $default(_that.status,_that.mpIfscNo,_that.mpName,_that.mpBank,_that.amount,_that.mpCodeVlcUploader,_that.vlcName,_that.result,_that.vlcCode,_that.pkId,_that.vlcCodeUploader,_that.mpAccountNo,_that.mpCode,_that.qty,_that.fatherName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_IFSC_No')  String? mpIfscNo, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Bank')  String? mpBank, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'PK_Id')  String? pkId, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'MP_Account_No')  String? mpAccountNo, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Father_Name')  String? fatherName)?  $default,) {final _that = this;
switch (_that) {
case _DbtSummaryRow() when $default != null:
return $default(_that.status,_that.mpIfscNo,_that.mpName,_that.mpBank,_that.amount,_that.mpCodeVlcUploader,_that.vlcName,_that.result,_that.vlcCode,_that.pkId,_that.vlcCodeUploader,_that.mpAccountNo,_that.mpCode,_that.qty,_that.fatherName);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DbtSummaryRow implements DbtSummaryRow {
  const _DbtSummaryRow({@JsonKey(name: 'Status') this.status, @JsonKey(name: 'MP_IFSC_No') this.mpIfscNo, @JsonKey(name: 'MP_Name') this.mpName, @JsonKey(name: 'MP_Bank') this.mpBank, @JsonKey(name: 'Amount') this.amount, @JsonKey(name: 'MP_Code_VLC_Uploader') this.mpCodeVlcUploader, @JsonKey(name: 'VLC_Name') this.vlcName, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'VLC_Code') this.vlcCode, @JsonKey(name: 'PK_Id') this.pkId, @JsonKey(name: 'VLC_Code_VLC_Uploader') this.vlcCodeUploader, @JsonKey(name: 'MP_Account_No') this.mpAccountNo, @JsonKey(name: 'MP_Code') this.mpCode, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'Father_Name') this.fatherName});
  factory _DbtSummaryRow.fromJson(Map<String, dynamic> json) => _$DbtSummaryRowFromJson(json);

@override@JsonKey(name: 'Status') final  String? status;
@override@JsonKey(name: 'MP_IFSC_No') final  String? mpIfscNo;
@override@JsonKey(name: 'MP_Name') final  String? mpName;
@override@JsonKey(name: 'MP_Bank') final  String? mpBank;
@override@JsonKey(name: 'Amount') final  String? amount;
@override@JsonKey(name: 'MP_Code_VLC_Uploader') final  String? mpCodeVlcUploader;
@override@JsonKey(name: 'VLC_Name') final  String? vlcName;
@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'VLC_Code') final  String? vlcCode;
@override@JsonKey(name: 'PK_Id') final  String? pkId;
@override@JsonKey(name: 'VLC_Code_VLC_Uploader') final  String? vlcCodeUploader;
@override@JsonKey(name: 'MP_Account_No') final  String? mpAccountNo;
@override@JsonKey(name: 'MP_Code') final  String? mpCode;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'Father_Name') final  String? fatherName;

/// Create a copy of DbtSummaryRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DbtSummaryRowCopyWith<_DbtSummaryRow> get copyWith => __$DbtSummaryRowCopyWithImpl<_DbtSummaryRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DbtSummaryRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DbtSummaryRow&&(identical(other.status, status) || other.status == status)&&(identical(other.mpIfscNo, mpIfscNo) || other.mpIfscNo == mpIfscNo)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpBank, mpBank) || other.mpBank == mpBank)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.result, result) || other.result == result)&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.mpAccountNo, mpAccountNo) || other.mpAccountNo == mpAccountNo)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,mpIfscNo,mpName,mpBank,amount,mpCodeVlcUploader,vlcName,result,vlcCode,pkId,vlcCodeUploader,mpAccountNo,mpCode,qty,fatherName);

@override
String toString() {
  return 'DbtSummaryRow(status: $status, mpIfscNo: $mpIfscNo, mpName: $mpName, mpBank: $mpBank, amount: $amount, mpCodeVlcUploader: $mpCodeVlcUploader, vlcName: $vlcName, result: $result, vlcCode: $vlcCode, pkId: $pkId, vlcCodeUploader: $vlcCodeUploader, mpAccountNo: $mpAccountNo, mpCode: $mpCode, qty: $qty, fatherName: $fatherName)';
}


}

/// @nodoc
abstract mixin class _$DbtSummaryRowCopyWith<$Res> implements $DbtSummaryRowCopyWith<$Res> {
  factory _$DbtSummaryRowCopyWith(_DbtSummaryRow value, $Res Function(_DbtSummaryRow) _then) = __$DbtSummaryRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Status') String? status,@JsonKey(name: 'MP_IFSC_No') String? mpIfscNo,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Bank') String? mpBank,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'PK_Id') String? pkId,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'MP_Account_No') String? mpAccountNo,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Father_Name') String? fatherName
});




}
/// @nodoc
class __$DbtSummaryRowCopyWithImpl<$Res>
    implements _$DbtSummaryRowCopyWith<$Res> {
  __$DbtSummaryRowCopyWithImpl(this._self, this._then);

  final _DbtSummaryRow _self;
  final $Res Function(_DbtSummaryRow) _then;

/// Create a copy of DbtSummaryRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? mpIfscNo = freezed,Object? mpName = freezed,Object? mpBank = freezed,Object? amount = freezed,Object? mpCodeVlcUploader = freezed,Object? vlcName = freezed,Object? result = freezed,Object? vlcCode = freezed,Object? pkId = freezed,Object? vlcCodeUploader = freezed,Object? mpAccountNo = freezed,Object? mpCode = freezed,Object? qty = freezed,Object? fatherName = freezed,}) {
  return _then(_DbtSummaryRow(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,mpIfscNo: freezed == mpIfscNo ? _self.mpIfscNo : mpIfscNo // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpBank: freezed == mpBank ? _self.mpBank : mpBank // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,mpAccountNo: freezed == mpAccountNo ? _self.mpAccountNo : mpAccountNo // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DbtMonthlyResponse {

@JsonKey(name: 'DbtMonthFarmerMilkPurchaseRegisterData') List<DbtMonthlyItem>? get dataList;@JsonKey(name: 'Error') String? get error;
/// Create a copy of DbtMonthlyResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DbtMonthlyResponseCopyWith<DbtMonthlyResponse> get copyWith => _$DbtMonthlyResponseCopyWithImpl<DbtMonthlyResponse>(this as DbtMonthlyResponse, _$identity);

  /// Serializes this DbtMonthlyResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DbtMonthlyResponse&&const DeepCollectionEquality().equals(other.dataList, dataList)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(dataList),error);

@override
String toString() {
  return 'DbtMonthlyResponse(dataList: $dataList, error: $error)';
}


}

/// @nodoc
abstract mixin class $DbtMonthlyResponseCopyWith<$Res>  {
  factory $DbtMonthlyResponseCopyWith(DbtMonthlyResponse value, $Res Function(DbtMonthlyResponse) _then) = _$DbtMonthlyResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'DbtMonthFarmerMilkPurchaseRegisterData') List<DbtMonthlyItem>? dataList,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$DbtMonthlyResponseCopyWithImpl<$Res>
    implements $DbtMonthlyResponseCopyWith<$Res> {
  _$DbtMonthlyResponseCopyWithImpl(this._self, this._then);

  final DbtMonthlyResponse _self;
  final $Res Function(DbtMonthlyResponse) _then;

/// Create a copy of DbtMonthlyResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dataList = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
dataList: freezed == dataList ? _self.dataList : dataList // ignore: cast_nullable_to_non_nullable
as List<DbtMonthlyItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DbtMonthlyResponse].
extension DbtMonthlyResponsePatterns on DbtMonthlyResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DbtMonthlyResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DbtMonthlyResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DbtMonthlyResponse value)  $default,){
final _that = this;
switch (_that) {
case _DbtMonthlyResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DbtMonthlyResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DbtMonthlyResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'DbtMonthFarmerMilkPurchaseRegisterData')  List<DbtMonthlyItem>? dataList, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DbtMonthlyResponse() when $default != null:
return $default(_that.dataList,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'DbtMonthFarmerMilkPurchaseRegisterData')  List<DbtMonthlyItem>? dataList, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _DbtMonthlyResponse():
return $default(_that.dataList,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'DbtMonthFarmerMilkPurchaseRegisterData')  List<DbtMonthlyItem>? dataList, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _DbtMonthlyResponse() when $default != null:
return $default(_that.dataList,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DbtMonthlyResponse implements DbtMonthlyResponse {
  const _DbtMonthlyResponse({@JsonKey(name: 'DbtMonthFarmerMilkPurchaseRegisterData') final  List<DbtMonthlyItem>? dataList, @JsonKey(name: 'Error') this.error}): _dataList = dataList;
  factory _DbtMonthlyResponse.fromJson(Map<String, dynamic> json) => _$DbtMonthlyResponseFromJson(json);

 final  List<DbtMonthlyItem>? _dataList;
@override@JsonKey(name: 'DbtMonthFarmerMilkPurchaseRegisterData') List<DbtMonthlyItem>? get dataList {
  final value = _dataList;
  if (value == null) return null;
  if (_dataList is EqualUnmodifiableListView) return _dataList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of DbtMonthlyResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DbtMonthlyResponseCopyWith<_DbtMonthlyResponse> get copyWith => __$DbtMonthlyResponseCopyWithImpl<_DbtMonthlyResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DbtMonthlyResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DbtMonthlyResponse&&const DeepCollectionEquality().equals(other._dataList, _dataList)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_dataList),error);

@override
String toString() {
  return 'DbtMonthlyResponse(dataList: $dataList, error: $error)';
}


}

/// @nodoc
abstract mixin class _$DbtMonthlyResponseCopyWith<$Res> implements $DbtMonthlyResponseCopyWith<$Res> {
  factory _$DbtMonthlyResponseCopyWith(_DbtMonthlyResponse value, $Res Function(_DbtMonthlyResponse) _then) = __$DbtMonthlyResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'DbtMonthFarmerMilkPurchaseRegisterData') List<DbtMonthlyItem>? dataList,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$DbtMonthlyResponseCopyWithImpl<$Res>
    implements _$DbtMonthlyResponseCopyWith<$Res> {
  __$DbtMonthlyResponseCopyWithImpl(this._self, this._then);

  final _DbtMonthlyResponse _self;
  final $Res Function(_DbtMonthlyResponse) _then;

/// Create a copy of DbtMonthlyResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dataList = freezed,Object? error = freezed,}) {
  return _then(_DbtMonthlyResponse(
dataList: freezed == dataList ? _self._dataList : dataList // ignore: cast_nullable_to_non_nullable
as List<DbtMonthlyItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DbtMonthlyItem {

@JsonKey(name: 'Month') String? get month;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'amount') String? get amount;@JsonKey(name: 'Status') String? get status;@JsonKey(name: 'Farmer Code') String? get farmerCode;
/// Create a copy of DbtMonthlyItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DbtMonthlyItemCopyWith<DbtMonthlyItem> get copyWith => _$DbtMonthlyItemCopyWithImpl<DbtMonthlyItem>(this as DbtMonthlyItem, _$identity);

  /// Serializes this DbtMonthlyItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DbtMonthlyItem&&(identical(other.month, month) || other.month == month)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.farmerCode, farmerCode) || other.farmerCode == farmerCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,month,qty,amount,status,farmerCode);

@override
String toString() {
  return 'DbtMonthlyItem(month: $month, qty: $qty, amount: $amount, status: $status, farmerCode: $farmerCode)';
}


}

/// @nodoc
abstract mixin class $DbtMonthlyItemCopyWith<$Res>  {
  factory $DbtMonthlyItemCopyWith(DbtMonthlyItem value, $Res Function(DbtMonthlyItem) _then) = _$DbtMonthlyItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Month') String? month,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'amount') String? amount,@JsonKey(name: 'Status') String? status,@JsonKey(name: 'Farmer Code') String? farmerCode
});




}
/// @nodoc
class _$DbtMonthlyItemCopyWithImpl<$Res>
    implements $DbtMonthlyItemCopyWith<$Res> {
  _$DbtMonthlyItemCopyWithImpl(this._self, this._then);

  final DbtMonthlyItem _self;
  final $Res Function(DbtMonthlyItem) _then;

/// Create a copy of DbtMonthlyItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = freezed,Object? qty = freezed,Object? amount = freezed,Object? status = freezed,Object? farmerCode = freezed,}) {
  return _then(_self.copyWith(
month: freezed == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,farmerCode: freezed == farmerCode ? _self.farmerCode : farmerCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DbtMonthlyItem].
extension DbtMonthlyItemPatterns on DbtMonthlyItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DbtMonthlyItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DbtMonthlyItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DbtMonthlyItem value)  $default,){
final _that = this;
switch (_that) {
case _DbtMonthlyItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DbtMonthlyItem value)?  $default,){
final _that = this;
switch (_that) {
case _DbtMonthlyItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Month')  String? month, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'amount')  String? amount, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'Farmer Code')  String? farmerCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DbtMonthlyItem() when $default != null:
return $default(_that.month,_that.qty,_that.amount,_that.status,_that.farmerCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Month')  String? month, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'amount')  String? amount, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'Farmer Code')  String? farmerCode)  $default,) {final _that = this;
switch (_that) {
case _DbtMonthlyItem():
return $default(_that.month,_that.qty,_that.amount,_that.status,_that.farmerCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Month')  String? month, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'amount')  String? amount, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'Farmer Code')  String? farmerCode)?  $default,) {final _that = this;
switch (_that) {
case _DbtMonthlyItem() when $default != null:
return $default(_that.month,_that.qty,_that.amount,_that.status,_that.farmerCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DbtMonthlyItem implements DbtMonthlyItem {
  const _DbtMonthlyItem({@JsonKey(name: 'Month') this.month, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'amount') this.amount, @JsonKey(name: 'Status') this.status, @JsonKey(name: 'Farmer Code') this.farmerCode});
  factory _DbtMonthlyItem.fromJson(Map<String, dynamic> json) => _$DbtMonthlyItemFromJson(json);

@override@JsonKey(name: 'Month') final  String? month;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'amount') final  String? amount;
@override@JsonKey(name: 'Status') final  String? status;
@override@JsonKey(name: 'Farmer Code') final  String? farmerCode;

/// Create a copy of DbtMonthlyItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DbtMonthlyItemCopyWith<_DbtMonthlyItem> get copyWith => __$DbtMonthlyItemCopyWithImpl<_DbtMonthlyItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DbtMonthlyItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DbtMonthlyItem&&(identical(other.month, month) || other.month == month)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.farmerCode, farmerCode) || other.farmerCode == farmerCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,month,qty,amount,status,farmerCode);

@override
String toString() {
  return 'DbtMonthlyItem(month: $month, qty: $qty, amount: $amount, status: $status, farmerCode: $farmerCode)';
}


}

/// @nodoc
abstract mixin class _$DbtMonthlyItemCopyWith<$Res> implements $DbtMonthlyItemCopyWith<$Res> {
  factory _$DbtMonthlyItemCopyWith(_DbtMonthlyItem value, $Res Function(_DbtMonthlyItem) _then) = __$DbtMonthlyItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Month') String? month,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'amount') String? amount,@JsonKey(name: 'Status') String? status,@JsonKey(name: 'Farmer Code') String? farmerCode
});




}
/// @nodoc
class __$DbtMonthlyItemCopyWithImpl<$Res>
    implements _$DbtMonthlyItemCopyWith<$Res> {
  __$DbtMonthlyItemCopyWithImpl(this._self, this._then);

  final _DbtMonthlyItem _self;
  final $Res Function(_DbtMonthlyItem) _then;

/// Create a copy of DbtMonthlyItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = freezed,Object? qty = freezed,Object? amount = freezed,Object? status = freezed,Object? farmerCode = freezed,}) {
  return _then(_DbtMonthlyItem(
month: freezed == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,farmerCode: freezed == farmerCode ? _self.farmerCode : farmerCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
