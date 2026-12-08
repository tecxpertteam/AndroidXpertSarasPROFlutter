// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'approved_dbt_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApproveBulkResponse {

@JsonKey(name: 'MPIncentiveEntryGetDataBulk') List<BulkFarmerItem>? get farmers;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of ApproveBulkResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApproveBulkResponseCopyWith<ApproveBulkResponse> get copyWith => _$ApproveBulkResponseCopyWithImpl<ApproveBulkResponse>(this as ApproveBulkResponse, _$identity);

  /// Serializes this ApproveBulkResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApproveBulkResponse&&const DeepCollectionEquality().equals(other.farmers, farmers)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(farmers),errorMsg);

@override
String toString() {
  return 'ApproveBulkResponse(farmers: $farmers, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $ApproveBulkResponseCopyWith<$Res>  {
  factory $ApproveBulkResponseCopyWith(ApproveBulkResponse value, $Res Function(ApproveBulkResponse) _then) = _$ApproveBulkResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPIncentiveEntryGetDataBulk') List<BulkFarmerItem>? farmers,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$ApproveBulkResponseCopyWithImpl<$Res>
    implements $ApproveBulkResponseCopyWith<$Res> {
  _$ApproveBulkResponseCopyWithImpl(this._self, this._then);

  final ApproveBulkResponse _self;
  final $Res Function(ApproveBulkResponse) _then;

/// Create a copy of ApproveBulkResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? farmers = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
farmers: freezed == farmers ? _self.farmers : farmers // ignore: cast_nullable_to_non_nullable
as List<BulkFarmerItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApproveBulkResponse].
extension ApproveBulkResponsePatterns on ApproveBulkResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApproveBulkResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApproveBulkResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApproveBulkResponse value)  $default,){
final _that = this;
switch (_that) {
case _ApproveBulkResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApproveBulkResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ApproveBulkResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPIncentiveEntryGetDataBulk')  List<BulkFarmerItem>? farmers, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApproveBulkResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPIncentiveEntryGetDataBulk')  List<BulkFarmerItem>? farmers, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _ApproveBulkResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPIncentiveEntryGetDataBulk')  List<BulkFarmerItem>? farmers, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _ApproveBulkResponse() when $default != null:
return $default(_that.farmers,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ApproveBulkResponse implements ApproveBulkResponse {
  const _ApproveBulkResponse({@JsonKey(name: 'MPIncentiveEntryGetDataBulk') final  List<BulkFarmerItem>? farmers, @JsonKey(name: 'Error_Msg') this.errorMsg}): _farmers = farmers;
  factory _ApproveBulkResponse.fromJson(Map<String, dynamic> json) => _$ApproveBulkResponseFromJson(json);

 final  List<BulkFarmerItem>? _farmers;
@override@JsonKey(name: 'MPIncentiveEntryGetDataBulk') List<BulkFarmerItem>? get farmers {
  final value = _farmers;
  if (value == null) return null;
  if (_farmers is EqualUnmodifiableListView) return _farmers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of ApproveBulkResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApproveBulkResponseCopyWith<_ApproveBulkResponse> get copyWith => __$ApproveBulkResponseCopyWithImpl<_ApproveBulkResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApproveBulkResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApproveBulkResponse&&const DeepCollectionEquality().equals(other._farmers, _farmers)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_farmers),errorMsg);

@override
String toString() {
  return 'ApproveBulkResponse(farmers: $farmers, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$ApproveBulkResponseCopyWith<$Res> implements $ApproveBulkResponseCopyWith<$Res> {
  factory _$ApproveBulkResponseCopyWith(_ApproveBulkResponse value, $Res Function(_ApproveBulkResponse) _then) = __$ApproveBulkResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPIncentiveEntryGetDataBulk') List<BulkFarmerItem>? farmers,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$ApproveBulkResponseCopyWithImpl<$Res>
    implements _$ApproveBulkResponseCopyWith<$Res> {
  __$ApproveBulkResponseCopyWithImpl(this._self, this._then);

  final _ApproveBulkResponse _self;
  final $Res Function(_ApproveBulkResponse) _then;

/// Create a copy of ApproveBulkResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? farmers = freezed,Object? errorMsg = freezed,}) {
  return _then(_ApproveBulkResponse(
farmers: freezed == farmers ? _self._farmers : farmers // ignore: cast_nullable_to_non_nullable
as List<BulkFarmerItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BulkFarmerItem {

@JsonKey(name: 'Status') String? get status;@JsonKey(name: 'MP_Name') String? get mpName;@JsonKey(name: 'MP_Code') String? get mpCode;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'ActualQty') String? get actualQty;@JsonKey(name: 'Father_Name') String? get fatherName;@JsonKey(name: 'Jan_Aadhar_No') String? get janAadharNo;@JsonKey(name: 'MP_Code_VLC_Uploader') String? get mpCodeVlcUploader;@JsonKey(name: 'Gender') String? get gender;@JsonKey(name: 'Telphone') String? get telephone;@JsonKey(name: 'Result') String? get result;
/// Create a copy of BulkFarmerItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BulkFarmerItemCopyWith<BulkFarmerItem> get copyWith => _$BulkFarmerItemCopyWithImpl<BulkFarmerItem>(this as BulkFarmerItem, _$identity);

  /// Serializes this BulkFarmerItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BulkFarmerItem&&(identical(other.status, status) || other.status == status)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.actualQty, actualQty) || other.actualQty == actualQty)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName)&&(identical(other.janAadharNo, janAadharNo) || other.janAadharNo == janAadharNo)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.telephone, telephone) || other.telephone == telephone)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,mpName,mpCode,qty,actualQty,fatherName,janAadharNo,mpCodeVlcUploader,gender,telephone,result);

@override
String toString() {
  return 'BulkFarmerItem(status: $status, mpName: $mpName, mpCode: $mpCode, qty: $qty, actualQty: $actualQty, fatherName: $fatherName, janAadharNo: $janAadharNo, mpCodeVlcUploader: $mpCodeVlcUploader, gender: $gender, telephone: $telephone, result: $result)';
}


}

/// @nodoc
abstract mixin class $BulkFarmerItemCopyWith<$Res>  {
  factory $BulkFarmerItemCopyWith(BulkFarmerItem value, $Res Function(BulkFarmerItem) _then) = _$BulkFarmerItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Status') String? status,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'ActualQty') String? actualQty,@JsonKey(name: 'Father_Name') String? fatherName,@JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Telphone') String? telephone,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$BulkFarmerItemCopyWithImpl<$Res>
    implements $BulkFarmerItemCopyWith<$Res> {
  _$BulkFarmerItemCopyWithImpl(this._self, this._then);

  final BulkFarmerItem _self;
  final $Res Function(BulkFarmerItem) _then;

/// Create a copy of BulkFarmerItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? qty = freezed,Object? actualQty = freezed,Object? fatherName = freezed,Object? janAadharNo = freezed,Object? mpCodeVlcUploader = freezed,Object? gender = freezed,Object? telephone = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,actualQty: freezed == actualQty ? _self.actualQty : actualQty // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,janAadharNo: freezed == janAadharNo ? _self.janAadharNo : janAadharNo // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,telephone: freezed == telephone ? _self.telephone : telephone // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BulkFarmerItem].
extension BulkFarmerItemPatterns on BulkFarmerItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BulkFarmerItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BulkFarmerItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BulkFarmerItem value)  $default,){
final _that = this;
switch (_that) {
case _BulkFarmerItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BulkFarmerItem value)?  $default,){
final _that = this;
switch (_that) {
case _BulkFarmerItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'ActualQty')  String? actualQty, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telephone, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BulkFarmerItem() when $default != null:
return $default(_that.status,_that.mpName,_that.mpCode,_that.qty,_that.actualQty,_that.fatherName,_that.janAadharNo,_that.mpCodeVlcUploader,_that.gender,_that.telephone,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'ActualQty')  String? actualQty, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telephone, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _BulkFarmerItem():
return $default(_that.status,_that.mpName,_that.mpCode,_that.qty,_that.actualQty,_that.fatherName,_that.janAadharNo,_that.mpCodeVlcUploader,_that.gender,_that.telephone,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'ActualQty')  String? actualQty, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telephone, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _BulkFarmerItem() when $default != null:
return $default(_that.status,_that.mpName,_that.mpCode,_that.qty,_that.actualQty,_that.fatherName,_that.janAadharNo,_that.mpCodeVlcUploader,_that.gender,_that.telephone,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BulkFarmerItem implements BulkFarmerItem {
  const _BulkFarmerItem({@JsonKey(name: 'Status') this.status, @JsonKey(name: 'MP_Name') this.mpName, @JsonKey(name: 'MP_Code') this.mpCode, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'ActualQty') this.actualQty, @JsonKey(name: 'Father_Name') this.fatherName, @JsonKey(name: 'Jan_Aadhar_No') this.janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader') this.mpCodeVlcUploader, @JsonKey(name: 'Gender') this.gender, @JsonKey(name: 'Telphone') this.telephone, @JsonKey(name: 'Result') this.result});
  factory _BulkFarmerItem.fromJson(Map<String, dynamic> json) => _$BulkFarmerItemFromJson(json);

@override@JsonKey(name: 'Status') final  String? status;
@override@JsonKey(name: 'MP_Name') final  String? mpName;
@override@JsonKey(name: 'MP_Code') final  String? mpCode;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'ActualQty') final  String? actualQty;
@override@JsonKey(name: 'Father_Name') final  String? fatherName;
@override@JsonKey(name: 'Jan_Aadhar_No') final  String? janAadharNo;
@override@JsonKey(name: 'MP_Code_VLC_Uploader') final  String? mpCodeVlcUploader;
@override@JsonKey(name: 'Gender') final  String? gender;
@override@JsonKey(name: 'Telphone') final  String? telephone;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of BulkFarmerItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BulkFarmerItemCopyWith<_BulkFarmerItem> get copyWith => __$BulkFarmerItemCopyWithImpl<_BulkFarmerItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BulkFarmerItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BulkFarmerItem&&(identical(other.status, status) || other.status == status)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.actualQty, actualQty) || other.actualQty == actualQty)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName)&&(identical(other.janAadharNo, janAadharNo) || other.janAadharNo == janAadharNo)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.telephone, telephone) || other.telephone == telephone)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,mpName,mpCode,qty,actualQty,fatherName,janAadharNo,mpCodeVlcUploader,gender,telephone,result);

@override
String toString() {
  return 'BulkFarmerItem(status: $status, mpName: $mpName, mpCode: $mpCode, qty: $qty, actualQty: $actualQty, fatherName: $fatherName, janAadharNo: $janAadharNo, mpCodeVlcUploader: $mpCodeVlcUploader, gender: $gender, telephone: $telephone, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BulkFarmerItemCopyWith<$Res> implements $BulkFarmerItemCopyWith<$Res> {
  factory _$BulkFarmerItemCopyWith(_BulkFarmerItem value, $Res Function(_BulkFarmerItem) _then) = __$BulkFarmerItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Status') String? status,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'ActualQty') String? actualQty,@JsonKey(name: 'Father_Name') String? fatherName,@JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Telphone') String? telephone,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$BulkFarmerItemCopyWithImpl<$Res>
    implements _$BulkFarmerItemCopyWith<$Res> {
  __$BulkFarmerItemCopyWithImpl(this._self, this._then);

  final _BulkFarmerItem _self;
  final $Res Function(_BulkFarmerItem) _then;

/// Create a copy of BulkFarmerItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? qty = freezed,Object? actualQty = freezed,Object? fatherName = freezed,Object? janAadharNo = freezed,Object? mpCodeVlcUploader = freezed,Object? gender = freezed,Object? telephone = freezed,Object? result = freezed,}) {
  return _then(_BulkFarmerItem(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,actualQty: freezed == actualQty ? _self.actualQty : actualQty // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,janAadharNo: freezed == janAadharNo ? _self.janAadharNo : janAadharNo // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,telephone: freezed == telephone ? _self.telephone : telephone // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BulkSaveResponse {

@JsonKey(name: 'Response') String? get response;@JsonKey(name: 'Error') String? get error;
/// Create a copy of BulkSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BulkSaveResponseCopyWith<BulkSaveResponse> get copyWith => _$BulkSaveResponseCopyWithImpl<BulkSaveResponse>(this as BulkSaveResponse, _$identity);

  /// Serializes this BulkSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BulkSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'BulkSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $BulkSaveResponseCopyWith<$Res>  {
  factory $BulkSaveResponseCopyWith(BulkSaveResponse value, $Res Function(BulkSaveResponse) _then) = _$BulkSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$BulkSaveResponseCopyWithImpl<$Res>
    implements $BulkSaveResponseCopyWith<$Res> {
  _$BulkSaveResponseCopyWithImpl(this._self, this._then);

  final BulkSaveResponse _self;
  final $Res Function(BulkSaveResponse) _then;

/// Create a copy of BulkSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BulkSaveResponse].
extension BulkSaveResponsePatterns on BulkSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BulkSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BulkSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BulkSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _BulkSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BulkSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BulkSaveResponse() when $default != null:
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
case _BulkSaveResponse() when $default != null:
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
case _BulkSaveResponse():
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
case _BulkSaveResponse() when $default != null:
return $default(_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BulkSaveResponse implements BulkSaveResponse {
  const _BulkSaveResponse({@JsonKey(name: 'Response') this.response, @JsonKey(name: 'Error') this.error});
  factory _BulkSaveResponse.fromJson(Map<String, dynamic> json) => _$BulkSaveResponseFromJson(json);

@override@JsonKey(name: 'Response') final  String? response;
@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of BulkSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BulkSaveResponseCopyWith<_BulkSaveResponse> get copyWith => __$BulkSaveResponseCopyWithImpl<_BulkSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BulkSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BulkSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'BulkSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$BulkSaveResponseCopyWith<$Res> implements $BulkSaveResponseCopyWith<$Res> {
  factory _$BulkSaveResponseCopyWith(_BulkSaveResponse value, $Res Function(_BulkSaveResponse) _then) = __$BulkSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$BulkSaveResponseCopyWithImpl<$Res>
    implements _$BulkSaveResponseCopyWith<$Res> {
  __$BulkSaveResponseCopyWithImpl(this._self, this._then);

  final _BulkSaveResponse _self;
  final $Res Function(_BulkSaveResponse) _then;

/// Create a copy of BulkSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_BulkSaveResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DayWiseApproveResponse {

@JsonKey(name: 'Loving') List<DayWiseApproveItem>? get loving;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of DayWiseApproveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayWiseApproveResponseCopyWith<DayWiseApproveResponse> get copyWith => _$DayWiseApproveResponseCopyWithImpl<DayWiseApproveResponse>(this as DayWiseApproveResponse, _$identity);

  /// Serializes this DayWiseApproveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayWiseApproveResponse&&const DeepCollectionEquality().equals(other.loving, loving)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving),errorMsg);

@override
String toString() {
  return 'DayWiseApproveResponse(loving: $loving, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $DayWiseApproveResponseCopyWith<$Res>  {
  factory $DayWiseApproveResponseCopyWith(DayWiseApproveResponse value, $Res Function(DayWiseApproveResponse) _then) = _$DayWiseApproveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<DayWiseApproveItem>? loving,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$DayWiseApproveResponseCopyWithImpl<$Res>
    implements $DayWiseApproveResponseCopyWith<$Res> {
  _$DayWiseApproveResponseCopyWithImpl(this._self, this._then);

  final DayWiseApproveResponse _self;
  final $Res Function(DayWiseApproveResponse) _then;

/// Create a copy of DayWiseApproveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<DayWiseApproveItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DayWiseApproveResponse].
extension DayWiseApproveResponsePatterns on DayWiseApproveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayWiseApproveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayWiseApproveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayWiseApproveResponse value)  $default,){
final _that = this;
switch (_that) {
case _DayWiseApproveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayWiseApproveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DayWiseApproveResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DayWiseApproveItem>? loving, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayWiseApproveResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DayWiseApproveItem>? loving, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _DayWiseApproveResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<DayWiseApproveItem>? loving, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _DayWiseApproveResponse() when $default != null:
return $default(_that.loving,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DayWiseApproveResponse implements DayWiseApproveResponse {
  const _DayWiseApproveResponse({@JsonKey(name: 'Loving') final  List<DayWiseApproveItem>? loving, @JsonKey(name: 'Error_Msg') this.errorMsg}): _loving = loving;
  factory _DayWiseApproveResponse.fromJson(Map<String, dynamic> json) => _$DayWiseApproveResponseFromJson(json);

 final  List<DayWiseApproveItem>? _loving;
@override@JsonKey(name: 'Loving') List<DayWiseApproveItem>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of DayWiseApproveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayWiseApproveResponseCopyWith<_DayWiseApproveResponse> get copyWith => __$DayWiseApproveResponseCopyWithImpl<_DayWiseApproveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DayWiseApproveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayWiseApproveResponse&&const DeepCollectionEquality().equals(other._loving, _loving)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving),errorMsg);

@override
String toString() {
  return 'DayWiseApproveResponse(loving: $loving, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$DayWiseApproveResponseCopyWith<$Res> implements $DayWiseApproveResponseCopyWith<$Res> {
  factory _$DayWiseApproveResponseCopyWith(_DayWiseApproveResponse value, $Res Function(_DayWiseApproveResponse) _then) = __$DayWiseApproveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<DayWiseApproveItem>? loving,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$DayWiseApproveResponseCopyWithImpl<$Res>
    implements _$DayWiseApproveResponseCopyWith<$Res> {
  __$DayWiseApproveResponseCopyWithImpl(this._self, this._then);

  final _DayWiseApproveResponse _self;
  final $Res Function(_DayWiseApproveResponse) _then;

/// Create a copy of DayWiseApproveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,Object? errorMsg = freezed,}) {
  return _then(_DayWiseApproveResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<DayWiseApproveItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DayWiseApproveItem {

@JsonKey(name: 'Result') bool? get result;@JsonKey(name: 'Response_Code') String? get responseCode;@JsonKey(name: 'ERROR_Code') String? get errorCode;
/// Create a copy of DayWiseApproveItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayWiseApproveItemCopyWith<DayWiseApproveItem> get copyWith => _$DayWiseApproveItemCopyWithImpl<DayWiseApproveItem>(this as DayWiseApproveItem, _$identity);

  /// Serializes this DayWiseApproveItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayWiseApproveItem&&(identical(other.result, result) || other.result == result)&&(identical(other.responseCode, responseCode) || other.responseCode == responseCode)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,responseCode,errorCode);

@override
String toString() {
  return 'DayWiseApproveItem(result: $result, responseCode: $responseCode, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $DayWiseApproveItemCopyWith<$Res>  {
  factory $DayWiseApproveItemCopyWith(DayWiseApproveItem value, $Res Function(DayWiseApproveItem) _then) = _$DayWiseApproveItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'Response_Code') String? responseCode,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class _$DayWiseApproveItemCopyWithImpl<$Res>
    implements $DayWiseApproveItemCopyWith<$Res> {
  _$DayWiseApproveItemCopyWithImpl(this._self, this._then);

  final DayWiseApproveItem _self;
  final $Res Function(DayWiseApproveItem) _then;

/// Create a copy of DayWiseApproveItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? responseCode = freezed,Object? errorCode = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DayWiseApproveItem].
extension DayWiseApproveItemPatterns on DayWiseApproveItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayWiseApproveItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayWiseApproveItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayWiseApproveItem value)  $default,){
final _that = this;
switch (_that) {
case _DayWiseApproveItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayWiseApproveItem value)?  $default,){
final _that = this;
switch (_that) {
case _DayWiseApproveItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayWiseApproveItem() when $default != null:
return $default(_that.result,_that.responseCode,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _DayWiseApproveItem():
return $default(_that.result,_that.responseCode,_that.errorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _DayWiseApproveItem() when $default != null:
return $default(_that.result,_that.responseCode,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DayWiseApproveItem implements DayWiseApproveItem {
  const _DayWiseApproveItem({@JsonKey(name: 'Result') this.result, @JsonKey(name: 'Response_Code') this.responseCode, @JsonKey(name: 'ERROR_Code') this.errorCode});
  factory _DayWiseApproveItem.fromJson(Map<String, dynamic> json) => _$DayWiseApproveItemFromJson(json);

@override@JsonKey(name: 'Result') final  bool? result;
@override@JsonKey(name: 'Response_Code') final  String? responseCode;
@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;

/// Create a copy of DayWiseApproveItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayWiseApproveItemCopyWith<_DayWiseApproveItem> get copyWith => __$DayWiseApproveItemCopyWithImpl<_DayWiseApproveItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DayWiseApproveItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayWiseApproveItem&&(identical(other.result, result) || other.result == result)&&(identical(other.responseCode, responseCode) || other.responseCode == responseCode)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,responseCode,errorCode);

@override
String toString() {
  return 'DayWiseApproveItem(result: $result, responseCode: $responseCode, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$DayWiseApproveItemCopyWith<$Res> implements $DayWiseApproveItemCopyWith<$Res> {
  factory _$DayWiseApproveItemCopyWith(_DayWiseApproveItem value, $Res Function(_DayWiseApproveItem) _then) = __$DayWiseApproveItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'Response_Code') String? responseCode,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class __$DayWiseApproveItemCopyWithImpl<$Res>
    implements _$DayWiseApproveItemCopyWith<$Res> {
  __$DayWiseApproveItemCopyWithImpl(this._self, this._then);

  final _DayWiseApproveItem _self;
  final $Res Function(_DayWiseApproveItem) _then;

/// Create a copy of DayWiseApproveItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? responseCode = freezed,Object? errorCode = freezed,}) {
  return _then(_DayWiseApproveItem(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
