// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'farmer_registration_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FarmerListResponse {

@JsonKey(name: 'MPData') List<FarmerListItem>? get mpData;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of FarmerListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerListResponseCopyWith<FarmerListResponse> get copyWith => _$FarmerListResponseCopyWithImpl<FarmerListResponse>(this as FarmerListResponse, _$identity);

  /// Serializes this FarmerListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerListResponse&&const DeepCollectionEquality().equals(other.mpData, mpData)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(mpData),errorMsg);

@override
String toString() {
  return 'FarmerListResponse(mpData: $mpData, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $FarmerListResponseCopyWith<$Res>  {
  factory $FarmerListResponseCopyWith(FarmerListResponse value, $Res Function(FarmerListResponse) _then) = _$FarmerListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPData') List<FarmerListItem>? mpData,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$FarmerListResponseCopyWithImpl<$Res>
    implements $FarmerListResponseCopyWith<$Res> {
  _$FarmerListResponseCopyWithImpl(this._self, this._then);

  final FarmerListResponse _self;
  final $Res Function(FarmerListResponse) _then;

/// Create a copy of FarmerListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mpData = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
mpData: freezed == mpData ? _self.mpData : mpData // ignore: cast_nullable_to_non_nullable
as List<FarmerListItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerListResponse].
extension FarmerListResponsePatterns on FarmerListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerListResponse value)  $default,){
final _that = this;
switch (_that) {
case _FarmerListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPData')  List<FarmerListItem>? mpData, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPData')  List<FarmerListItem>? mpData, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _FarmerListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPData')  List<FarmerListItem>? mpData, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _FarmerListResponse() when $default != null:
return $default(_that.mpData,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerListResponse implements FarmerListResponse {
  const _FarmerListResponse({@JsonKey(name: 'MPData') final  List<FarmerListItem>? mpData, @JsonKey(name: 'Error_Msg') this.errorMsg}): _mpData = mpData;
  factory _FarmerListResponse.fromJson(Map<String, dynamic> json) => _$FarmerListResponseFromJson(json);

 final  List<FarmerListItem>? _mpData;
@override@JsonKey(name: 'MPData') List<FarmerListItem>? get mpData {
  final value = _mpData;
  if (value == null) return null;
  if (_mpData is EqualUnmodifiableListView) return _mpData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of FarmerListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerListResponseCopyWith<_FarmerListResponse> get copyWith => __$FarmerListResponseCopyWithImpl<_FarmerListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerListResponse&&const DeepCollectionEquality().equals(other._mpData, _mpData)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_mpData),errorMsg);

@override
String toString() {
  return 'FarmerListResponse(mpData: $mpData, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$FarmerListResponseCopyWith<$Res> implements $FarmerListResponseCopyWith<$Res> {
  factory _$FarmerListResponseCopyWith(_FarmerListResponse value, $Res Function(_FarmerListResponse) _then) = __$FarmerListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPData') List<FarmerListItem>? mpData,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$FarmerListResponseCopyWithImpl<$Res>
    implements _$FarmerListResponseCopyWith<$Res> {
  __$FarmerListResponseCopyWithImpl(this._self, this._then);

  final _FarmerListResponse _self;
  final $Res Function(_FarmerListResponse) _then;

/// Create a copy of FarmerListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mpData = freezed,Object? errorMsg = freezed,}) {
  return _then(_FarmerListResponse(
mpData: freezed == mpData ? _self._mpData : mpData // ignore: cast_nullable_to_non_nullable
as List<FarmerListItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FarmerListItem {

@JsonKey(name: 'Status') String? get status;@JsonKey(name: 'MP_Name') String? get mpName;@JsonKey(name: 'MP_Code') String? get mpCode;@JsonKey(name: 'Father_Name') String? get fatherName;@JsonKey(name: 'Jan_Aadhar_No') String? get janAadharNo;@JsonKey(name: 'MP_Code_VLC_Uploader') String? get mpCodeVlcUploader;@JsonKey(name: 'Gender') String? get gender;@JsonKey(name: 'Telphone') String? get telphone;@JsonKey(name: 'BankName') String? get bankName;@JsonKey(name: 'IFCICode') String? get ifscCode;@JsonKey(name: 'AccountNO') String? get accountNo;@JsonKey(name: 'JA_nameEng') String? get jaNameEng;@JsonKey(name: 'JA_acc') String? get jaAcc;@JsonKey(name: 'JA_bankName') String? get jaBankName;@JsonKey(name: 'JA_mobile') String? get jaMobile;@JsonKey(name: 'JA_ifsc') String? get jaIfsc;@JsonKey(name: 'Jan_Aadhar_No_Verified1') String? get janVerified1;@JsonKey(name: 'Jan_Aadhar_No_Verified') String? get janVerified;@JsonKey(name: 'Result') String? get result;
/// Create a copy of FarmerListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerListItemCopyWith<FarmerListItem> get copyWith => _$FarmerListItemCopyWithImpl<FarmerListItem>(this as FarmerListItem, _$identity);

  /// Serializes this FarmerListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerListItem&&(identical(other.status, status) || other.status == status)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName)&&(identical(other.janAadharNo, janAadharNo) || other.janAadharNo == janAadharNo)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.telphone, telphone) || other.telphone == telphone)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.ifscCode, ifscCode) || other.ifscCode == ifscCode)&&(identical(other.accountNo, accountNo) || other.accountNo == accountNo)&&(identical(other.jaNameEng, jaNameEng) || other.jaNameEng == jaNameEng)&&(identical(other.jaAcc, jaAcc) || other.jaAcc == jaAcc)&&(identical(other.jaBankName, jaBankName) || other.jaBankName == jaBankName)&&(identical(other.jaMobile, jaMobile) || other.jaMobile == jaMobile)&&(identical(other.jaIfsc, jaIfsc) || other.jaIfsc == jaIfsc)&&(identical(other.janVerified, janVerified) || other.janVerified == janVerified)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,mpName,mpCode,fatherName,janAadharNo,mpCodeVlcUploader,gender,telphone,bankName,ifscCode,accountNo,jaNameEng,jaAcc,jaBankName,jaMobile,jaIfsc,janVerified,result);

@override
String toString() {
  return 'FarmerListItem(status: $status, mpName: $mpName, mpCode: $mpCode, fatherName: $fatherName, janAadharNo: $janAadharNo, mpCodeVlcUploader: $mpCodeVlcUploader, gender: $gender, telphone: $telphone, bankName: $bankName, ifscCode: $ifscCode, accountNo: $accountNo, jaNameEng: $jaNameEng, jaAcc: $jaAcc, jaBankName: $jaBankName, jaMobile: $jaMobile, jaIfsc: $jaIfsc, janVerified: $janVerified, result: $result)';
}


}

/// @nodoc
abstract mixin class $FarmerListItemCopyWith<$Res>  {
  factory $FarmerListItemCopyWith(FarmerListItem value, $Res Function(FarmerListItem) _then) = _$FarmerListItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Status') String? status,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'Father_Name') String? fatherName,@JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Telphone') String? telphone,@JsonKey(name: 'BankName') String? bankName,@JsonKey(name: 'IFCICode') String? ifscCode,@JsonKey(name: 'AccountNO') String? accountNo,@JsonKey(name: 'JA_nameEng') String? jaNameEng,@JsonKey(name: 'JA_acc') String? jaAcc,@JsonKey(name: 'JA_bankName') String? jaBankName,@JsonKey(name: 'JA_mobile') String? jaMobile,@JsonKey(name: 'JA_ifsc') String? jaIfsc,@JsonKey(name: 'Jan_Aadhar_No_Verified1') String? janVerified,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$FarmerListItemCopyWithImpl<$Res>
    implements $FarmerListItemCopyWith<$Res> {
  _$FarmerListItemCopyWithImpl(this._self, this._then);

  final FarmerListItem _self;
  final $Res Function(FarmerListItem) _then;

/// Create a copy of FarmerListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? fatherName = freezed,Object? janAadharNo = freezed,Object? mpCodeVlcUploader = freezed,Object? gender = freezed,Object? telphone = freezed,Object? bankName = freezed,Object? ifscCode = freezed,Object? accountNo = freezed,Object? jaNameEng = freezed,Object? jaAcc = freezed,Object? jaBankName = freezed,Object? jaMobile = freezed,Object? jaIfsc = freezed,Object? janVerified = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,janAadharNo: freezed == janAadharNo ? _self.janAadharNo : janAadharNo // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,telphone: freezed == telphone ? _self.telphone : telphone // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,ifscCode: freezed == ifscCode ? _self.ifscCode : ifscCode // ignore: cast_nullable_to_non_nullable
as String?,accountNo: freezed == accountNo ? _self.accountNo : accountNo // ignore: cast_nullable_to_non_nullable
as String?,jaNameEng: freezed == jaNameEng ? _self.jaNameEng : jaNameEng // ignore: cast_nullable_to_non_nullable
as String?,jaAcc: freezed == jaAcc ? _self.jaAcc : jaAcc // ignore: cast_nullable_to_non_nullable
as String?,jaBankName: freezed == jaBankName ? _self.jaBankName : jaBankName // ignore: cast_nullable_to_non_nullable
as String?,jaMobile: freezed == jaMobile ? _self.jaMobile : jaMobile // ignore: cast_nullable_to_non_nullable
as String?,jaIfsc: freezed == jaIfsc ? _self.jaIfsc : jaIfsc // ignore: cast_nullable_to_non_nullable
as String?,janVerified: freezed == janVerified ? _self.janVerified : janVerified // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerListItem].
extension FarmerListItemPatterns on FarmerListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerListItem value)  $default,){
final _that = this;
switch (_that) {
case _FarmerListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerListItem value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telphone, @JsonKey(name: 'BankName')  String? bankName, @JsonKey(name: 'IFCICode')  String? ifscCode, @JsonKey(name: 'AccountNO')  String? accountNo, @JsonKey(name: 'JA_nameEng')  String? jaNameEng, @JsonKey(name: 'JA_acc')  String? jaAcc, @JsonKey(name: 'JA_bankName')  String? jaBankName, @JsonKey(name: 'JA_mobile')  String? jaMobile, @JsonKey(name: 'JA_ifsc')  String? jaIfsc, @JsonKey(name: 'Jan_Aadhar_No_Verified1')  String? janVerified, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerListItem() when $default != null:
return $default(_that.status,_that.mpName,_that.mpCode,_that.fatherName,_that.janAadharNo,_that.mpCodeVlcUploader,_that.gender,_that.telphone,_that.bankName,_that.ifscCode,_that.accountNo,_that.jaNameEng,_that.jaAcc,_that.jaBankName,_that.jaMobile,_that.jaIfsc,_that.janVerified,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telphone, @JsonKey(name: 'BankName')  String? bankName, @JsonKey(name: 'IFCICode')  String? ifscCode, @JsonKey(name: 'AccountNO')  String? accountNo, @JsonKey(name: 'JA_nameEng')  String? jaNameEng, @JsonKey(name: 'JA_acc')  String? jaAcc, @JsonKey(name: 'JA_bankName')  String? jaBankName, @JsonKey(name: 'JA_mobile')  String? jaMobile, @JsonKey(name: 'JA_ifsc')  String? jaIfsc, @JsonKey(name: 'Jan_Aadhar_No_Verified1')  String? janVerified, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _FarmerListItem():
return $default(_that.status,_that.mpName,_that.mpCode,_that.fatherName,_that.janAadharNo,_that.mpCodeVlcUploader,_that.gender,_that.telphone,_that.bankName,_that.ifscCode,_that.accountNo,_that.jaNameEng,_that.jaAcc,_that.jaBankName,_that.jaMobile,_that.jaIfsc,_that.janVerified,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Status')  String? status, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telphone, @JsonKey(name: 'BankName')  String? bankName, @JsonKey(name: 'IFCICode')  String? ifscCode, @JsonKey(name: 'AccountNO')  String? accountNo, @JsonKey(name: 'JA_nameEng')  String? jaNameEng, @JsonKey(name: 'JA_acc')  String? jaAcc, @JsonKey(name: 'JA_bankName')  String? jaBankName, @JsonKey(name: 'JA_mobile')  String? jaMobile, @JsonKey(name: 'JA_ifsc')  String? jaIfsc, @JsonKey(name: 'Jan_Aadhar_No_Verified1')  String? janVerified, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _FarmerListItem() when $default != null:
return $default(_that.status,_that.mpName,_that.mpCode,_that.fatherName,_that.janAadharNo,_that.mpCodeVlcUploader,_that.gender,_that.telphone,_that.bankName,_that.ifscCode,_that.accountNo,_that.jaNameEng,_that.jaAcc,_that.jaBankName,_that.jaMobile,_that.jaIfsc,_that.janVerified,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerListItem implements FarmerListItem {
  const _FarmerListItem({@JsonKey(name: 'Status') this.status, @JsonKey(name: 'MP_Name') this.mpName, @JsonKey(name: 'MP_Code') this.mpCode, @JsonKey(name: 'Father_Name') this.fatherName, @JsonKey(name: 'Jan_Aadhar_No') this.janAadharNo, @JsonKey(name: 'MP_Code_VLC_Uploader') this.mpCodeVlcUploader, @JsonKey(name: 'Gender') this.gender, @JsonKey(name: 'Telphone') this.telphone, @JsonKey(name: 'BankName') this.bankName, @JsonKey(name: 'IFCICode') this.ifscCode, @JsonKey(name: 'AccountNO') this.accountNo, @JsonKey(name: 'JA_nameEng') this.jaNameEng, @JsonKey(name: 'JA_acc') this.jaAcc, @JsonKey(name: 'JA_bankName') this.jaBankName, @JsonKey(name: 'JA_mobile') this.jaMobile, @JsonKey(name: 'JA_ifsc') this.jaIfsc, @JsonKey(name: 'Jan_Aadhar_No_Verified1') this.janVerified1, @JsonKey(name: 'Jan_Aadhar_No_Verified') this.janVerified, @JsonKey(name: 'Result') this.result});
  factory _FarmerListItem.fromJson(Map<String, dynamic> json) => _$FarmerListItemFromJson(json);

@override@JsonKey(name: 'Status') final  String? status;
@override@JsonKey(name: 'MP_Name') final  String? mpName;
@override@JsonKey(name: 'MP_Code') final  String? mpCode;
@override@JsonKey(name: 'Father_Name') final  String? fatherName;
@override@JsonKey(name: 'Jan_Aadhar_No') final  String? janAadharNo;
@override@JsonKey(name: 'MP_Code_VLC_Uploader') final  String? mpCodeVlcUploader;
@override@JsonKey(name: 'Gender') final  String? gender;
@override@JsonKey(name: 'Telphone') final  String? telphone;
@override@JsonKey(name: 'BankName') final  String? bankName;
@override@JsonKey(name: 'IFCICode') final  String? ifscCode;
@override@JsonKey(name: 'AccountNO') final  String? accountNo;
@override@JsonKey(name: 'JA_nameEng') final  String? jaNameEng;
@override@JsonKey(name: 'JA_acc') final  String? jaAcc;
@override@JsonKey(name: 'JA_bankName') final  String? jaBankName;
@override@JsonKey(name: 'JA_mobile') final  String? jaMobile;
@override@JsonKey(name: 'JA_ifsc') final  String? jaIfsc;
@override@JsonKey(name: 'Jan_Aadhar_No_Verified1') final  String? janVerified1;
@override@JsonKey(name: 'Jan_Aadhar_No_Verified') final  String? janVerified;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of FarmerListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerListItemCopyWith<_FarmerListItem> get copyWith => __$FarmerListItemCopyWithImpl<_FarmerListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerListItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerListItem&&(identical(other.status, status) || other.status == status)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName)&&(identical(other.janAadharNo, janAadharNo) || other.janAadharNo == janAadharNo)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.telphone, telphone) || other.telphone == telphone)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.ifscCode, ifscCode) || other.ifscCode == ifscCode)&&(identical(other.accountNo, accountNo) || other.accountNo == accountNo)&&(identical(other.jaNameEng, jaNameEng) || other.jaNameEng == jaNameEng)&&(identical(other.jaAcc, jaAcc) || other.jaAcc == jaAcc)&&(identical(other.jaBankName, jaBankName) || other.jaBankName == jaBankName)&&(identical(other.jaMobile, jaMobile) || other.jaMobile == jaMobile)&&(identical(other.jaIfsc, jaIfsc) || other.jaIfsc == jaIfsc)&&(identical(other.janVerified, janVerified) || other.janVerified == janVerified)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,mpName,mpCode,fatherName,janAadharNo,mpCodeVlcUploader,gender,telphone,bankName,ifscCode,accountNo,jaNameEng,jaAcc,jaBankName,jaMobile,jaIfsc,janVerified,result);

@override
String toString() {
  return 'FarmerListItem(status: $status, mpName: $mpName, mpCode: $mpCode, fatherName: $fatherName, janAadharNo: $janAadharNo, mpCodeVlcUploader: $mpCodeVlcUploader, gender: $gender, telphone: $telphone, bankName: $bankName, ifscCode: $ifscCode, accountNo: $accountNo, jaNameEng: $jaNameEng, jaAcc: $jaAcc, jaBankName: $jaBankName, jaMobile: $jaMobile, jaIfsc: $jaIfsc, janVerified: $janVerified, result: $result)';
}


}

/// @nodoc
abstract mixin class _$FarmerListItemCopyWith<$Res> implements $FarmerListItemCopyWith<$Res> {
  factory _$FarmerListItemCopyWith(_FarmerListItem value, $Res Function(_FarmerListItem) _then) = __$FarmerListItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Status') String? status,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'Father_Name') String? fatherName,@JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Telphone') String? telphone,@JsonKey(name: 'BankName') String? bankName,@JsonKey(name: 'IFCICode') String? ifscCode,@JsonKey(name: 'AccountNO') String? accountNo,@JsonKey(name: 'JA_nameEng') String? jaNameEng,@JsonKey(name: 'JA_acc') String? jaAcc,@JsonKey(name: 'JA_bankName') String? jaBankName,@JsonKey(name: 'JA_mobile') String? jaMobile,@JsonKey(name: 'JA_ifsc') String? jaIfsc,@JsonKey(name: 'Jan_Aadhar_No_Verified1') String? janVerified,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$FarmerListItemCopyWithImpl<$Res>
    implements _$FarmerListItemCopyWith<$Res> {
  __$FarmerListItemCopyWithImpl(this._self, this._then);

  final _FarmerListItem _self;
  final $Res Function(_FarmerListItem) _then;

/// Create a copy of FarmerListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? fatherName = freezed,Object? janAadharNo = freezed,Object? mpCodeVlcUploader = freezed,Object? gender = freezed,Object? telphone = freezed,Object? bankName = freezed,Object? ifscCode = freezed,Object? accountNo = freezed,Object? jaNameEng = freezed,Object? jaAcc = freezed,Object? jaBankName = freezed,Object? jaMobile = freezed,Object? jaIfsc = freezed,Object? janVerified = freezed,Object? result = freezed,}) {
  return _then(_FarmerListItem(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,janAadharNo: freezed == janAadharNo ? _self.janAadharNo : janAadharNo // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,telphone: freezed == telphone ? _self.telphone : telphone // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,ifscCode: freezed == ifscCode ? _self.ifscCode : ifscCode // ignore: cast_nullable_to_non_nullable
as String?,accountNo: freezed == accountNo ? _self.accountNo : accountNo // ignore: cast_nullable_to_non_nullable
as String?,jaNameEng: freezed == jaNameEng ? _self.jaNameEng : jaNameEng // ignore: cast_nullable_to_non_nullable
as String?,jaAcc: freezed == jaAcc ? _self.jaAcc : jaAcc // ignore: cast_nullable_to_non_nullable
as String?,jaBankName: freezed == jaBankName ? _self.jaBankName : jaBankName // ignore: cast_nullable_to_non_nullable
as String?,jaMobile: freezed == jaMobile ? _self.jaMobile : jaMobile // ignore: cast_nullable_to_non_nullable
as String?,jaIfsc: freezed == jaIfsc ? _self.jaIfsc : jaIfsc // ignore: cast_nullable_to_non_nullable
as String?,janVerified: freezed == janVerified ? _self.janVerified : janVerified // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FarmerDetailResponse {

@JsonKey(name: 'MPData') List<FarmerDetailItem>? get mpData;@JsonKey(name: 'Error') String? get error;
/// Create a copy of FarmerDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerDetailResponseCopyWith<FarmerDetailResponse> get copyWith => _$FarmerDetailResponseCopyWithImpl<FarmerDetailResponse>(this as FarmerDetailResponse, _$identity);

  /// Serializes this FarmerDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerDetailResponse&&const DeepCollectionEquality().equals(other.mpData, mpData)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(mpData),error);

@override
String toString() {
  return 'FarmerDetailResponse(mpData: $mpData, error: $error)';
}


}

/// @nodoc
abstract mixin class $FarmerDetailResponseCopyWith<$Res>  {
  factory $FarmerDetailResponseCopyWith(FarmerDetailResponse value, $Res Function(FarmerDetailResponse) _then) = _$FarmerDetailResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPData') List<FarmerDetailItem>? mpData,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$FarmerDetailResponseCopyWithImpl<$Res>
    implements $FarmerDetailResponseCopyWith<$Res> {
  _$FarmerDetailResponseCopyWithImpl(this._self, this._then);

  final FarmerDetailResponse _self;
  final $Res Function(FarmerDetailResponse) _then;

/// Create a copy of FarmerDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mpData = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
mpData: freezed == mpData ? _self.mpData : mpData // ignore: cast_nullable_to_non_nullable
as List<FarmerDetailItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerDetailResponse].
extension FarmerDetailResponsePatterns on FarmerDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _FarmerDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPData')  List<FarmerDetailItem>? mpData, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerDetailResponse() when $default != null:
return $default(_that.mpData,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPData')  List<FarmerDetailItem>? mpData, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _FarmerDetailResponse():
return $default(_that.mpData,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPData')  List<FarmerDetailItem>? mpData, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _FarmerDetailResponse() when $default != null:
return $default(_that.mpData,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerDetailResponse implements FarmerDetailResponse {
  const _FarmerDetailResponse({@JsonKey(name: 'MPData') final  List<FarmerDetailItem>? mpData, @JsonKey(name: 'Error') this.error}): _mpData = mpData;
  factory _FarmerDetailResponse.fromJson(Map<String, dynamic> json) => _$FarmerDetailResponseFromJson(json);

 final  List<FarmerDetailItem>? _mpData;
@override@JsonKey(name: 'MPData') List<FarmerDetailItem>? get mpData {
  final value = _mpData;
  if (value == null) return null;
  if (_mpData is EqualUnmodifiableListView) return _mpData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of FarmerDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerDetailResponseCopyWith<_FarmerDetailResponse> get copyWith => __$FarmerDetailResponseCopyWithImpl<_FarmerDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerDetailResponse&&const DeepCollectionEquality().equals(other._mpData, _mpData)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_mpData),error);

@override
String toString() {
  return 'FarmerDetailResponse(mpData: $mpData, error: $error)';
}


}

/// @nodoc
abstract mixin class _$FarmerDetailResponseCopyWith<$Res> implements $FarmerDetailResponseCopyWith<$Res> {
  factory _$FarmerDetailResponseCopyWith(_FarmerDetailResponse value, $Res Function(_FarmerDetailResponse) _then) = __$FarmerDetailResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPData') List<FarmerDetailItem>? mpData,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$FarmerDetailResponseCopyWithImpl<$Res>
    implements _$FarmerDetailResponseCopyWith<$Res> {
  __$FarmerDetailResponseCopyWithImpl(this._self, this._then);

  final _FarmerDetailResponse _self;
  final $Res Function(_FarmerDetailResponse) _then;

/// Create a copy of FarmerDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mpData = freezed,Object? error = freezed,}) {
  return _then(_FarmerDetailResponse(
mpData: freezed == mpData ? _self._mpData : mpData // ignore: cast_nullable_to_non_nullable
as List<FarmerDetailItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FarmerDetailItem {

@JsonKey(name: 'BankName') String? get bankName;@JsonKey(name: 'REVENUE_VILLAGE_CODE') String? get revenueVillageCode;@JsonKey(name: 'District_Name') String? get districtName;@JsonKey(name: 'BLOCK_NAME') String? get blockName;@JsonKey(name: 'MP_NAME') String? get mpName;@JsonKey(name: 'AccountNO') String? get accountNo;@JsonKey(name: 'VIDHAN_SABHA_NAME') String? get vidhanSabhaName;@JsonKey(name: 'PANCHAYAT_SAMITI_CODE') String? get panchayatSamitiCode;@JsonKey(name: 'Gender') String? get gender;@JsonKey(name: 'Telphone') String? get telphone;@JsonKey(name: 'Add1') String? get add1;@JsonKey(name: 'Add2') String? get add2;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'MP_CODE_VLC_UPLOADER') String? get mpCodeVlcUploader;@JsonKey(name: 'DISTRICT_Code') String? get districtCode;@JsonKey(name: 'Father_Name') String? get fatherName;@JsonKey(name: 'PANCHAYAT_SAMITI_NAME') String? get panchayatSamitiName;@JsonKey(name: 'GRAMPANCHAYAT_CODE') String? get gramPanchayatCode;@JsonKey(name: 'InActive') String? get inActive;@JsonKey(name: 'IsDBTDone') String? get isDbtDone;@JsonKey(name: 'CAST_CATEGORY_CODE') String? get castCategoryCode;@JsonKey(name: 'Age') String? get age;@JsonKey(name: 'AadharNo') String? get aadharNo;@JsonKey(name: 'VIDHAN_SABHA_CODE') String? get vidhanSabhaCode;@JsonKey(name: 'GRAMPANCHAYAT_NAME') String? get gramPanchayatName;@JsonKey(name: 'Zone_Name') String? get zoneName;@JsonKey(name: 'REVENUE_VILLAGE_NAME') String? get revenueVillageName;@JsonKey(name: 'MP_Name_Hindi') String? get mpNameHindi;@JsonKey(name: 'BLOCK_CODE') String? get blockCode;@JsonKey(name: 'IFCICode') String? get ifscCode;@JsonKey(name: 'Zone_Code') String? get zoneCode;@JsonKey(name: 'CAST_CATEGORY_NAME') String? get castCategoryName;@JsonKey(name: 'Jan_Aadhar_No') String? get janAadharNo;@JsonKey(name: 'Jan_Aadhar_No_Verified1') String? get janVerified1;@JsonKey(name: 'Jan_Aadhar_No_Verified') String? get janVerified;@JsonKey(name: 'JA_acc') String? get jaAcc;@JsonKey(name: 'JA_ifsc') String? get jaIfsc;@JsonKey(name: 'JA_bankName') String? get jaBankName;
/// Create a copy of FarmerDetailItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerDetailItemCopyWith<FarmerDetailItem> get copyWith => _$FarmerDetailItemCopyWithImpl<FarmerDetailItem>(this as FarmerDetailItem, _$identity);

  /// Serializes this FarmerDetailItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerDetailItem&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.revenueVillageCode, revenueVillageCode) || other.revenueVillageCode == revenueVillageCode)&&(identical(other.districtName, districtName) || other.districtName == districtName)&&(identical(other.blockName, blockName) || other.blockName == blockName)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.accountNo, accountNo) || other.accountNo == accountNo)&&(identical(other.vidhanSabhaName, vidhanSabhaName) || other.vidhanSabhaName == vidhanSabhaName)&&(identical(other.panchayatSamitiCode, panchayatSamitiCode) || other.panchayatSamitiCode == panchayatSamitiCode)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.telphone, telphone) || other.telphone == telphone)&&(identical(other.add1, add1) || other.add1 == add1)&&(identical(other.add2, add2) || other.add2 == add2)&&(identical(other.result, result) || other.result == result)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.districtCode, districtCode) || other.districtCode == districtCode)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName)&&(identical(other.panchayatSamitiName, panchayatSamitiName) || other.panchayatSamitiName == panchayatSamitiName)&&(identical(other.gramPanchayatCode, gramPanchayatCode) || other.gramPanchayatCode == gramPanchayatCode)&&(identical(other.inActive, inActive) || other.inActive == inActive)&&(identical(other.isDbtDone, isDbtDone) || other.isDbtDone == isDbtDone)&&(identical(other.castCategoryCode, castCategoryCode) || other.castCategoryCode == castCategoryCode)&&(identical(other.age, age) || other.age == age)&&(identical(other.aadharNo, aadharNo) || other.aadharNo == aadharNo)&&(identical(other.vidhanSabhaCode, vidhanSabhaCode) || other.vidhanSabhaCode == vidhanSabhaCode)&&(identical(other.gramPanchayatName, gramPanchayatName) || other.gramPanchayatName == gramPanchayatName)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.revenueVillageName, revenueVillageName) || other.revenueVillageName == revenueVillageName)&&(identical(other.mpNameHindi, mpNameHindi) || other.mpNameHindi == mpNameHindi)&&(identical(other.blockCode, blockCode) || other.blockCode == blockCode)&&(identical(other.ifscCode, ifscCode) || other.ifscCode == ifscCode)&&(identical(other.zoneCode, zoneCode) || other.zoneCode == zoneCode)&&(identical(other.castCategoryName, castCategoryName) || other.castCategoryName == castCategoryName)&&(identical(other.janAadharNo, janAadharNo) || other.janAadharNo == janAadharNo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,bankName,revenueVillageCode,districtName,blockName,mpName,accountNo,vidhanSabhaName,panchayatSamitiCode,gender,telphone,add1,add2,result,mpCodeVlcUploader,districtCode,fatherName,panchayatSamitiName,gramPanchayatCode,inActive,isDbtDone,castCategoryCode,age,aadharNo,vidhanSabhaCode,gramPanchayatName,zoneName,revenueVillageName,mpNameHindi,blockCode,ifscCode,zoneCode,castCategoryName,janAadharNo]);

@override
String toString() {
  return 'FarmerDetailItem(bankName: $bankName, revenueVillageCode: $revenueVillageCode, districtName: $districtName, blockName: $blockName, mpName: $mpName, accountNo: $accountNo, vidhanSabhaName: $vidhanSabhaName, panchayatSamitiCode: $panchayatSamitiCode, gender: $gender, telphone: $telphone, add1: $add1, add2: $add2, result: $result, mpCodeVlcUploader: $mpCodeVlcUploader, districtCode: $districtCode, fatherName: $fatherName, panchayatSamitiName: $panchayatSamitiName, gramPanchayatCode: $gramPanchayatCode, inActive: $inActive, isDbtDone: $isDbtDone, castCategoryCode: $castCategoryCode, age: $age, aadharNo: $aadharNo, vidhanSabhaCode: $vidhanSabhaCode, gramPanchayatName: $gramPanchayatName, zoneName: $zoneName, revenueVillageName: $revenueVillageName, mpNameHindi: $mpNameHindi, blockCode: $blockCode, ifscCode: $ifscCode, zoneCode: $zoneCode, castCategoryName: $castCategoryName, janAadharNo: $janAadharNo)';
}


}

/// @nodoc
abstract mixin class $FarmerDetailItemCopyWith<$Res>  {
  factory $FarmerDetailItemCopyWith(FarmerDetailItem value, $Res Function(FarmerDetailItem) _then) = _$FarmerDetailItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'BankName') String? bankName,@JsonKey(name: 'REVENUE_VILLAGE_CODE') String? revenueVillageCode,@JsonKey(name: 'District_Name') String? districtName,@JsonKey(name: 'BLOCK_NAME') String? blockName,@JsonKey(name: 'MP_NAME') String? mpName,@JsonKey(name: 'AccountNO') String? accountNo,@JsonKey(name: 'VIDHAN_SABHA_NAME') String? vidhanSabhaName,@JsonKey(name: 'PANCHAYAT_SAMITI_CODE') String? panchayatSamitiCode,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Telphone') String? telphone,@JsonKey(name: 'Add1') String? add1,@JsonKey(name: 'Add2') String? add2,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'MP_CODE_VLC_UPLOADER') String? mpCodeVlcUploader,@JsonKey(name: 'DISTRICT_Code') String? districtCode,@JsonKey(name: 'Father_Name') String? fatherName,@JsonKey(name: 'PANCHAYAT_SAMITI_NAME') String? panchayatSamitiName,@JsonKey(name: 'GRAMPANCHAYAT_CODE') String? gramPanchayatCode,@JsonKey(name: 'InActive') String? inActive,@JsonKey(name: 'IsDBTDone') String? isDbtDone,@JsonKey(name: 'CAST_CATEGORY_CODE') String? castCategoryCode,@JsonKey(name: 'Age') String? age,@JsonKey(name: 'AadharNo') String? aadharNo,@JsonKey(name: 'VIDHAN_SABHA_CODE') String? vidhanSabhaCode,@JsonKey(name: 'GRAMPANCHAYAT_NAME') String? gramPanchayatName,@JsonKey(name: 'Zone_Name') String? zoneName,@JsonKey(name: 'REVENUE_VILLAGE_NAME') String? revenueVillageName,@JsonKey(name: 'MP_Name_Hindi') String? mpNameHindi,@JsonKey(name: 'BLOCK_CODE') String? blockCode,@JsonKey(name: 'IFCICode') String? ifscCode,@JsonKey(name: 'Zone_Code') String? zoneCode,@JsonKey(name: 'CAST_CATEGORY_NAME') String? castCategoryName,@JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo
});




}
/// @nodoc
class _$FarmerDetailItemCopyWithImpl<$Res>
    implements $FarmerDetailItemCopyWith<$Res> {
  _$FarmerDetailItemCopyWithImpl(this._self, this._then);

  final FarmerDetailItem _self;
  final $Res Function(FarmerDetailItem) _then;

/// Create a copy of FarmerDetailItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bankName = freezed,Object? revenueVillageCode = freezed,Object? districtName = freezed,Object? blockName = freezed,Object? mpName = freezed,Object? accountNo = freezed,Object? vidhanSabhaName = freezed,Object? panchayatSamitiCode = freezed,Object? gender = freezed,Object? telphone = freezed,Object? add1 = freezed,Object? add2 = freezed,Object? result = freezed,Object? mpCodeVlcUploader = freezed,Object? districtCode = freezed,Object? fatherName = freezed,Object? panchayatSamitiName = freezed,Object? gramPanchayatCode = freezed,Object? inActive = freezed,Object? isDbtDone = freezed,Object? castCategoryCode = freezed,Object? age = freezed,Object? aadharNo = freezed,Object? vidhanSabhaCode = freezed,Object? gramPanchayatName = freezed,Object? zoneName = freezed,Object? revenueVillageName = freezed,Object? mpNameHindi = freezed,Object? blockCode = freezed,Object? ifscCode = freezed,Object? zoneCode = freezed,Object? castCategoryName = freezed,Object? janAadharNo = freezed,}) {
  return _then(_self.copyWith(
bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,revenueVillageCode: freezed == revenueVillageCode ? _self.revenueVillageCode : revenueVillageCode // ignore: cast_nullable_to_non_nullable
as String?,districtName: freezed == districtName ? _self.districtName : districtName // ignore: cast_nullable_to_non_nullable
as String?,blockName: freezed == blockName ? _self.blockName : blockName // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,accountNo: freezed == accountNo ? _self.accountNo : accountNo // ignore: cast_nullable_to_non_nullable
as String?,vidhanSabhaName: freezed == vidhanSabhaName ? _self.vidhanSabhaName : vidhanSabhaName // ignore: cast_nullable_to_non_nullable
as String?,panchayatSamitiCode: freezed == panchayatSamitiCode ? _self.panchayatSamitiCode : panchayatSamitiCode // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,telphone: freezed == telphone ? _self.telphone : telphone // ignore: cast_nullable_to_non_nullable
as String?,add1: freezed == add1 ? _self.add1 : add1 // ignore: cast_nullable_to_non_nullable
as String?,add2: freezed == add2 ? _self.add2 : add2 // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,districtCode: freezed == districtCode ? _self.districtCode : districtCode // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,panchayatSamitiName: freezed == panchayatSamitiName ? _self.panchayatSamitiName : panchayatSamitiName // ignore: cast_nullable_to_non_nullable
as String?,gramPanchayatCode: freezed == gramPanchayatCode ? _self.gramPanchayatCode : gramPanchayatCode // ignore: cast_nullable_to_non_nullable
as String?,inActive: freezed == inActive ? _self.inActive : inActive // ignore: cast_nullable_to_non_nullable
as String?,isDbtDone: freezed == isDbtDone ? _self.isDbtDone : isDbtDone // ignore: cast_nullable_to_non_nullable
as String?,castCategoryCode: freezed == castCategoryCode ? _self.castCategoryCode : castCategoryCode // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as String?,aadharNo: freezed == aadharNo ? _self.aadharNo : aadharNo // ignore: cast_nullable_to_non_nullable
as String?,vidhanSabhaCode: freezed == vidhanSabhaCode ? _self.vidhanSabhaCode : vidhanSabhaCode // ignore: cast_nullable_to_non_nullable
as String?,gramPanchayatName: freezed == gramPanchayatName ? _self.gramPanchayatName : gramPanchayatName // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,revenueVillageName: freezed == revenueVillageName ? _self.revenueVillageName : revenueVillageName // ignore: cast_nullable_to_non_nullable
as String?,mpNameHindi: freezed == mpNameHindi ? _self.mpNameHindi : mpNameHindi // ignore: cast_nullable_to_non_nullable
as String?,blockCode: freezed == blockCode ? _self.blockCode : blockCode // ignore: cast_nullable_to_non_nullable
as String?,ifscCode: freezed == ifscCode ? _self.ifscCode : ifscCode // ignore: cast_nullable_to_non_nullable
as String?,zoneCode: freezed == zoneCode ? _self.zoneCode : zoneCode // ignore: cast_nullable_to_non_nullable
as String?,castCategoryName: freezed == castCategoryName ? _self.castCategoryName : castCategoryName // ignore: cast_nullable_to_non_nullable
as String?,janAadharNo: freezed == janAadharNo ? _self.janAadharNo : janAadharNo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerDetailItem].
extension FarmerDetailItemPatterns on FarmerDetailItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerDetailItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerDetailItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerDetailItem value)  $default,){
final _that = this;
switch (_that) {
case _FarmerDetailItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerDetailItem value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerDetailItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'BankName')  String? bankName, @JsonKey(name: 'REVENUE_VILLAGE_CODE')  String? revenueVillageCode, @JsonKey(name: 'District_Name')  String? districtName, @JsonKey(name: 'BLOCK_NAME')  String? blockName, @JsonKey(name: 'MP_NAME')  String? mpName, @JsonKey(name: 'AccountNO')  String? accountNo, @JsonKey(name: 'VIDHAN_SABHA_NAME')  String? vidhanSabhaName, @JsonKey(name: 'PANCHAYAT_SAMITI_CODE')  String? panchayatSamitiCode, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telphone, @JsonKey(name: 'Add1')  String? add1, @JsonKey(name: 'Add2')  String? add2, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'MP_CODE_VLC_UPLOADER')  String? mpCodeVlcUploader, @JsonKey(name: 'DISTRICT_Code')  String? districtCode, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'PANCHAYAT_SAMITI_NAME')  String? panchayatSamitiName, @JsonKey(name: 'GRAMPANCHAYAT_CODE')  String? gramPanchayatCode, @JsonKey(name: 'InActive')  String? inActive, @JsonKey(name: 'IsDBTDone')  String? isDbtDone, @JsonKey(name: 'CAST_CATEGORY_CODE')  String? castCategoryCode, @JsonKey(name: 'Age')  String? age, @JsonKey(name: 'AadharNo')  String? aadharNo, @JsonKey(name: 'VIDHAN_SABHA_CODE')  String? vidhanSabhaCode, @JsonKey(name: 'GRAMPANCHAYAT_NAME')  String? gramPanchayatName, @JsonKey(name: 'Zone_Name')  String? zoneName, @JsonKey(name: 'REVENUE_VILLAGE_NAME')  String? revenueVillageName, @JsonKey(name: 'MP_Name_Hindi')  String? mpNameHindi, @JsonKey(name: 'BLOCK_CODE')  String? blockCode, @JsonKey(name: 'IFCICode')  String? ifscCode, @JsonKey(name: 'Zone_Code')  String? zoneCode, @JsonKey(name: 'CAST_CATEGORY_NAME')  String? castCategoryName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerDetailItem() when $default != null:
return $default(_that.bankName,_that.revenueVillageCode,_that.districtName,_that.blockName,_that.mpName,_that.accountNo,_that.vidhanSabhaName,_that.panchayatSamitiCode,_that.gender,_that.telphone,_that.add1,_that.add2,_that.result,_that.mpCodeVlcUploader,_that.districtCode,_that.fatherName,_that.panchayatSamitiName,_that.gramPanchayatCode,_that.inActive,_that.isDbtDone,_that.castCategoryCode,_that.age,_that.aadharNo,_that.vidhanSabhaCode,_that.gramPanchayatName,_that.zoneName,_that.revenueVillageName,_that.mpNameHindi,_that.blockCode,_that.ifscCode,_that.zoneCode,_that.castCategoryName,_that.janAadharNo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'BankName')  String? bankName, @JsonKey(name: 'REVENUE_VILLAGE_CODE')  String? revenueVillageCode, @JsonKey(name: 'District_Name')  String? districtName, @JsonKey(name: 'BLOCK_NAME')  String? blockName, @JsonKey(name: 'MP_NAME')  String? mpName, @JsonKey(name: 'AccountNO')  String? accountNo, @JsonKey(name: 'VIDHAN_SABHA_NAME')  String? vidhanSabhaName, @JsonKey(name: 'PANCHAYAT_SAMITI_CODE')  String? panchayatSamitiCode, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telphone, @JsonKey(name: 'Add1')  String? add1, @JsonKey(name: 'Add2')  String? add2, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'MP_CODE_VLC_UPLOADER')  String? mpCodeVlcUploader, @JsonKey(name: 'DISTRICT_Code')  String? districtCode, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'PANCHAYAT_SAMITI_NAME')  String? panchayatSamitiName, @JsonKey(name: 'GRAMPANCHAYAT_CODE')  String? gramPanchayatCode, @JsonKey(name: 'InActive')  String? inActive, @JsonKey(name: 'IsDBTDone')  String? isDbtDone, @JsonKey(name: 'CAST_CATEGORY_CODE')  String? castCategoryCode, @JsonKey(name: 'Age')  String? age, @JsonKey(name: 'AadharNo')  String? aadharNo, @JsonKey(name: 'VIDHAN_SABHA_CODE')  String? vidhanSabhaCode, @JsonKey(name: 'GRAMPANCHAYAT_NAME')  String? gramPanchayatName, @JsonKey(name: 'Zone_Name')  String? zoneName, @JsonKey(name: 'REVENUE_VILLAGE_NAME')  String? revenueVillageName, @JsonKey(name: 'MP_Name_Hindi')  String? mpNameHindi, @JsonKey(name: 'BLOCK_CODE')  String? blockCode, @JsonKey(name: 'IFCICode')  String? ifscCode, @JsonKey(name: 'Zone_Code')  String? zoneCode, @JsonKey(name: 'CAST_CATEGORY_NAME')  String? castCategoryName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo)  $default,) {final _that = this;
switch (_that) {
case _FarmerDetailItem():
return $default(_that.bankName,_that.revenueVillageCode,_that.districtName,_that.blockName,_that.mpName,_that.accountNo,_that.vidhanSabhaName,_that.panchayatSamitiCode,_that.gender,_that.telphone,_that.add1,_that.add2,_that.result,_that.mpCodeVlcUploader,_that.districtCode,_that.fatherName,_that.panchayatSamitiName,_that.gramPanchayatCode,_that.inActive,_that.isDbtDone,_that.castCategoryCode,_that.age,_that.aadharNo,_that.vidhanSabhaCode,_that.gramPanchayatName,_that.zoneName,_that.revenueVillageName,_that.mpNameHindi,_that.blockCode,_that.ifscCode,_that.zoneCode,_that.castCategoryName,_that.janAadharNo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'BankName')  String? bankName, @JsonKey(name: 'REVENUE_VILLAGE_CODE')  String? revenueVillageCode, @JsonKey(name: 'District_Name')  String? districtName, @JsonKey(name: 'BLOCK_NAME')  String? blockName, @JsonKey(name: 'MP_NAME')  String? mpName, @JsonKey(name: 'AccountNO')  String? accountNo, @JsonKey(name: 'VIDHAN_SABHA_NAME')  String? vidhanSabhaName, @JsonKey(name: 'PANCHAYAT_SAMITI_CODE')  String? panchayatSamitiCode, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Telphone')  String? telphone, @JsonKey(name: 'Add1')  String? add1, @JsonKey(name: 'Add2')  String? add2, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'MP_CODE_VLC_UPLOADER')  String? mpCodeVlcUploader, @JsonKey(name: 'DISTRICT_Code')  String? districtCode, @JsonKey(name: 'Father_Name')  String? fatherName, @JsonKey(name: 'PANCHAYAT_SAMITI_NAME')  String? panchayatSamitiName, @JsonKey(name: 'GRAMPANCHAYAT_CODE')  String? gramPanchayatCode, @JsonKey(name: 'InActive')  String? inActive, @JsonKey(name: 'IsDBTDone')  String? isDbtDone, @JsonKey(name: 'CAST_CATEGORY_CODE')  String? castCategoryCode, @JsonKey(name: 'Age')  String? age, @JsonKey(name: 'AadharNo')  String? aadharNo, @JsonKey(name: 'VIDHAN_SABHA_CODE')  String? vidhanSabhaCode, @JsonKey(name: 'GRAMPANCHAYAT_NAME')  String? gramPanchayatName, @JsonKey(name: 'Zone_Name')  String? zoneName, @JsonKey(name: 'REVENUE_VILLAGE_NAME')  String? revenueVillageName, @JsonKey(name: 'MP_Name_Hindi')  String? mpNameHindi, @JsonKey(name: 'BLOCK_CODE')  String? blockCode, @JsonKey(name: 'IFCICode')  String? ifscCode, @JsonKey(name: 'Zone_Code')  String? zoneCode, @JsonKey(name: 'CAST_CATEGORY_NAME')  String? castCategoryName, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo)?  $default,) {final _that = this;
switch (_that) {
case _FarmerDetailItem() when $default != null:
return $default(_that.bankName,_that.revenueVillageCode,_that.districtName,_that.blockName,_that.mpName,_that.accountNo,_that.vidhanSabhaName,_that.panchayatSamitiCode,_that.gender,_that.telphone,_that.add1,_that.add2,_that.result,_that.mpCodeVlcUploader,_that.districtCode,_that.fatherName,_that.panchayatSamitiName,_that.gramPanchayatCode,_that.inActive,_that.isDbtDone,_that.castCategoryCode,_that.age,_that.aadharNo,_that.vidhanSabhaCode,_that.gramPanchayatName,_that.zoneName,_that.revenueVillageName,_that.mpNameHindi,_that.blockCode,_that.ifscCode,_that.zoneCode,_that.castCategoryName,_that.janAadharNo);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerDetailItem implements FarmerDetailItem {
  const _FarmerDetailItem({@JsonKey(name: 'BankName') this.bankName, @JsonKey(name: 'REVENUE_VILLAGE_CODE') this.revenueVillageCode, @JsonKey(name: 'District_Name') this.districtName, @JsonKey(name: 'BLOCK_NAME') this.blockName, @JsonKey(name: 'MP_NAME') this.mpName, @JsonKey(name: 'AccountNO') this.accountNo, @JsonKey(name: 'VIDHAN_SABHA_NAME') this.vidhanSabhaName, @JsonKey(name: 'PANCHAYAT_SAMITI_CODE') this.panchayatSamitiCode, @JsonKey(name: 'Gender') this.gender, @JsonKey(name: 'Telphone') this.telphone, @JsonKey(name: 'Add1') this.add1, @JsonKey(name: 'Add2') this.add2, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'MP_CODE_VLC_UPLOADER') this.mpCodeVlcUploader, @JsonKey(name: 'DISTRICT_Code') this.districtCode, @JsonKey(name: 'Father_Name') this.fatherName, @JsonKey(name: 'PANCHAYAT_SAMITI_NAME') this.panchayatSamitiName, @JsonKey(name: 'GRAMPANCHAYAT_CODE') this.gramPanchayatCode, @JsonKey(name: 'InActive') this.inActive, @JsonKey(name: 'IsDBTDone') this.isDbtDone, @JsonKey(name: 'CAST_CATEGORY_CODE') this.castCategoryCode, @JsonKey(name: 'Age') this.age, @JsonKey(name: 'AadharNo') this.aadharNo, @JsonKey(name: 'VIDHAN_SABHA_CODE') this.vidhanSabhaCode, @JsonKey(name: 'GRAMPANCHAYAT_NAME') this.gramPanchayatName, @JsonKey(name: 'Zone_Name') this.zoneName, @JsonKey(name: 'REVENUE_VILLAGE_NAME') this.revenueVillageName, @JsonKey(name: 'MP_Name_Hindi') this.mpNameHindi, @JsonKey(name: 'BLOCK_CODE') this.blockCode, @JsonKey(name: 'IFCICode') this.ifscCode, @JsonKey(name: 'Zone_Code') this.zoneCode, @JsonKey(name: 'CAST_CATEGORY_NAME') this.castCategoryName, @JsonKey(name: 'Jan_Aadhar_No') this.janAadharNo, @JsonKey(name: 'Jan_Aadhar_No_Verified1') this.janVerified1, @JsonKey(name: 'Jan_Aadhar_No_Verified') this.janVerified, @JsonKey(name: 'JA_acc') this.jaAcc, @JsonKey(name: 'JA_ifsc') this.jaIfsc, @JsonKey(name: 'JA_bankName') this.jaBankName});
  factory _FarmerDetailItem.fromJson(Map<String, dynamic> json) => _$FarmerDetailItemFromJson(json);

@override@JsonKey(name: 'BankName') final  String? bankName;
@override@JsonKey(name: 'REVENUE_VILLAGE_CODE') final  String? revenueVillageCode;
@override@JsonKey(name: 'District_Name') final  String? districtName;
@override@JsonKey(name: 'BLOCK_NAME') final  String? blockName;
@override@JsonKey(name: 'MP_NAME') final  String? mpName;
@override@JsonKey(name: 'AccountNO') final  String? accountNo;
@override@JsonKey(name: 'VIDHAN_SABHA_NAME') final  String? vidhanSabhaName;
@override@JsonKey(name: 'PANCHAYAT_SAMITI_CODE') final  String? panchayatSamitiCode;
@override@JsonKey(name: 'Gender') final  String? gender;
@override@JsonKey(name: 'Telphone') final  String? telphone;
@override@JsonKey(name: 'Add1') final  String? add1;
@override@JsonKey(name: 'Add2') final  String? add2;
@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'MP_CODE_VLC_UPLOADER') final  String? mpCodeVlcUploader;
@override@JsonKey(name: 'DISTRICT_Code') final  String? districtCode;
@override@JsonKey(name: 'Father_Name') final  String? fatherName;
@override@JsonKey(name: 'PANCHAYAT_SAMITI_NAME') final  String? panchayatSamitiName;
@override@JsonKey(name: 'GRAMPANCHAYAT_CODE') final  String? gramPanchayatCode;
@override@JsonKey(name: 'InActive') final  String? inActive;
@override@JsonKey(name: 'IsDBTDone') final  String? isDbtDone;
@override@JsonKey(name: 'CAST_CATEGORY_CODE') final  String? castCategoryCode;
@override@JsonKey(name: 'Age') final  String? age;
@override@JsonKey(name: 'AadharNo') final  String? aadharNo;
@override@JsonKey(name: 'VIDHAN_SABHA_CODE') final  String? vidhanSabhaCode;
@override@JsonKey(name: 'GRAMPANCHAYAT_NAME') final  String? gramPanchayatName;
@override@JsonKey(name: 'Zone_Name') final  String? zoneName;
@override@JsonKey(name: 'REVENUE_VILLAGE_NAME') final  String? revenueVillageName;
@override@JsonKey(name: 'MP_Name_Hindi') final  String? mpNameHindi;
@override@JsonKey(name: 'BLOCK_CODE') final  String? blockCode;
@override@JsonKey(name: 'IFCICode') final  String? ifscCode;
@override@JsonKey(name: 'Zone_Code') final  String? zoneCode;
@override@JsonKey(name: 'CAST_CATEGORY_NAME') final  String? castCategoryName;
@override@JsonKey(name: 'Jan_Aadhar_No') final  String? janAadharNo;
@override@JsonKey(name: 'Jan_Aadhar_No_Verified1') final  String? janVerified1;
@override@JsonKey(name: 'Jan_Aadhar_No_Verified') final  String? janVerified;
@override@JsonKey(name: 'JA_acc') final  String? jaAcc;
@override@JsonKey(name: 'JA_ifsc') final  String? jaIfsc;
@override@JsonKey(name: 'JA_bankName') final  String? jaBankName;

/// Create a copy of FarmerDetailItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerDetailItemCopyWith<_FarmerDetailItem> get copyWith => __$FarmerDetailItemCopyWithImpl<_FarmerDetailItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerDetailItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerDetailItem&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.revenueVillageCode, revenueVillageCode) || other.revenueVillageCode == revenueVillageCode)&&(identical(other.districtName, districtName) || other.districtName == districtName)&&(identical(other.blockName, blockName) || other.blockName == blockName)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.accountNo, accountNo) || other.accountNo == accountNo)&&(identical(other.vidhanSabhaName, vidhanSabhaName) || other.vidhanSabhaName == vidhanSabhaName)&&(identical(other.panchayatSamitiCode, panchayatSamitiCode) || other.panchayatSamitiCode == panchayatSamitiCode)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.telphone, telphone) || other.telphone == telphone)&&(identical(other.add1, add1) || other.add1 == add1)&&(identical(other.add2, add2) || other.add2 == add2)&&(identical(other.result, result) || other.result == result)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.districtCode, districtCode) || other.districtCode == districtCode)&&(identical(other.fatherName, fatherName) || other.fatherName == fatherName)&&(identical(other.panchayatSamitiName, panchayatSamitiName) || other.panchayatSamitiName == panchayatSamitiName)&&(identical(other.gramPanchayatCode, gramPanchayatCode) || other.gramPanchayatCode == gramPanchayatCode)&&(identical(other.inActive, inActive) || other.inActive == inActive)&&(identical(other.isDbtDone, isDbtDone) || other.isDbtDone == isDbtDone)&&(identical(other.castCategoryCode, castCategoryCode) || other.castCategoryCode == castCategoryCode)&&(identical(other.age, age) || other.age == age)&&(identical(other.aadharNo, aadharNo) || other.aadharNo == aadharNo)&&(identical(other.vidhanSabhaCode, vidhanSabhaCode) || other.vidhanSabhaCode == vidhanSabhaCode)&&(identical(other.gramPanchayatName, gramPanchayatName) || other.gramPanchayatName == gramPanchayatName)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.revenueVillageName, revenueVillageName) || other.revenueVillageName == revenueVillageName)&&(identical(other.mpNameHindi, mpNameHindi) || other.mpNameHindi == mpNameHindi)&&(identical(other.blockCode, blockCode) || other.blockCode == blockCode)&&(identical(other.ifscCode, ifscCode) || other.ifscCode == ifscCode)&&(identical(other.zoneCode, zoneCode) || other.zoneCode == zoneCode)&&(identical(other.castCategoryName, castCategoryName) || other.castCategoryName == castCategoryName)&&(identical(other.janAadharNo, janAadharNo) || other.janAadharNo == janAadharNo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,bankName,revenueVillageCode,districtName,blockName,mpName,accountNo,vidhanSabhaName,panchayatSamitiCode,gender,telphone,add1,add2,result,mpCodeVlcUploader,districtCode,fatherName,panchayatSamitiName,gramPanchayatCode,inActive,isDbtDone,castCategoryCode,age,aadharNo,vidhanSabhaCode,gramPanchayatName,zoneName,revenueVillageName,mpNameHindi,blockCode,ifscCode,zoneCode,castCategoryName,janAadharNo]);

@override
String toString() {
  return 'FarmerDetailItem(bankName: $bankName, revenueVillageCode: $revenueVillageCode, districtName: $districtName, blockName: $blockName, mpName: $mpName, accountNo: $accountNo, vidhanSabhaName: $vidhanSabhaName, panchayatSamitiCode: $panchayatSamitiCode, gender: $gender, telphone: $telphone, add1: $add1, add2: $add2, result: $result, mpCodeVlcUploader: $mpCodeVlcUploader, districtCode: $districtCode, fatherName: $fatherName, panchayatSamitiName: $panchayatSamitiName, gramPanchayatCode: $gramPanchayatCode, inActive: $inActive, isDbtDone: $isDbtDone, castCategoryCode: $castCategoryCode, age: $age, aadharNo: $aadharNo, vidhanSabhaCode: $vidhanSabhaCode, gramPanchayatName: $gramPanchayatName, zoneName: $zoneName, revenueVillageName: $revenueVillageName, mpNameHindi: $mpNameHindi, blockCode: $blockCode, ifscCode: $ifscCode, zoneCode: $zoneCode, castCategoryName: $castCategoryName, janAadharNo: $janAadharNo)';
}


}

/// @nodoc
abstract mixin class _$FarmerDetailItemCopyWith<$Res> implements $FarmerDetailItemCopyWith<$Res> {
  factory _$FarmerDetailItemCopyWith(_FarmerDetailItem value, $Res Function(_FarmerDetailItem) _then) = __$FarmerDetailItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'BankName') String? bankName,@JsonKey(name: 'REVENUE_VILLAGE_CODE') String? revenueVillageCode,@JsonKey(name: 'District_Name') String? districtName,@JsonKey(name: 'BLOCK_NAME') String? blockName,@JsonKey(name: 'MP_NAME') String? mpName,@JsonKey(name: 'AccountNO') String? accountNo,@JsonKey(name: 'VIDHAN_SABHA_NAME') String? vidhanSabhaName,@JsonKey(name: 'PANCHAYAT_SAMITI_CODE') String? panchayatSamitiCode,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Telphone') String? telphone,@JsonKey(name: 'Add1') String? add1,@JsonKey(name: 'Add2') String? add2,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'MP_CODE_VLC_UPLOADER') String? mpCodeVlcUploader,@JsonKey(name: 'DISTRICT_Code') String? districtCode,@JsonKey(name: 'Father_Name') String? fatherName,@JsonKey(name: 'PANCHAYAT_SAMITI_NAME') String? panchayatSamitiName,@JsonKey(name: 'GRAMPANCHAYAT_CODE') String? gramPanchayatCode,@JsonKey(name: 'InActive') String? inActive,@JsonKey(name: 'IsDBTDone') String? isDbtDone,@JsonKey(name: 'CAST_CATEGORY_CODE') String? castCategoryCode,@JsonKey(name: 'Age') String? age,@JsonKey(name: 'AadharNo') String? aadharNo,@JsonKey(name: 'VIDHAN_SABHA_CODE') String? vidhanSabhaCode,@JsonKey(name: 'GRAMPANCHAYAT_NAME') String? gramPanchayatName,@JsonKey(name: 'Zone_Name') String? zoneName,@JsonKey(name: 'REVENUE_VILLAGE_NAME') String? revenueVillageName,@JsonKey(name: 'MP_Name_Hindi') String? mpNameHindi,@JsonKey(name: 'BLOCK_CODE') String? blockCode,@JsonKey(name: 'IFCICode') String? ifscCode,@JsonKey(name: 'Zone_Code') String? zoneCode,@JsonKey(name: 'CAST_CATEGORY_NAME') String? castCategoryName,@JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo
});




}
/// @nodoc
class __$FarmerDetailItemCopyWithImpl<$Res>
    implements _$FarmerDetailItemCopyWith<$Res> {
  __$FarmerDetailItemCopyWithImpl(this._self, this._then);

  final _FarmerDetailItem _self;
  final $Res Function(_FarmerDetailItem) _then;

/// Create a copy of FarmerDetailItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bankName = freezed,Object? revenueVillageCode = freezed,Object? districtName = freezed,Object? blockName = freezed,Object? mpName = freezed,Object? accountNo = freezed,Object? vidhanSabhaName = freezed,Object? panchayatSamitiCode = freezed,Object? gender = freezed,Object? telphone = freezed,Object? add1 = freezed,Object? add2 = freezed,Object? result = freezed,Object? mpCodeVlcUploader = freezed,Object? districtCode = freezed,Object? fatherName = freezed,Object? panchayatSamitiName = freezed,Object? gramPanchayatCode = freezed,Object? inActive = freezed,Object? isDbtDone = freezed,Object? castCategoryCode = freezed,Object? age = freezed,Object? aadharNo = freezed,Object? vidhanSabhaCode = freezed,Object? gramPanchayatName = freezed,Object? zoneName = freezed,Object? revenueVillageName = freezed,Object? mpNameHindi = freezed,Object? blockCode = freezed,Object? ifscCode = freezed,Object? zoneCode = freezed,Object? castCategoryName = freezed,Object? janAadharNo = freezed,}) {
  return _then(_FarmerDetailItem(
bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,revenueVillageCode: freezed == revenueVillageCode ? _self.revenueVillageCode : revenueVillageCode // ignore: cast_nullable_to_non_nullable
as String?,districtName: freezed == districtName ? _self.districtName : districtName // ignore: cast_nullable_to_non_nullable
as String?,blockName: freezed == blockName ? _self.blockName : blockName // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,accountNo: freezed == accountNo ? _self.accountNo : accountNo // ignore: cast_nullable_to_non_nullable
as String?,vidhanSabhaName: freezed == vidhanSabhaName ? _self.vidhanSabhaName : vidhanSabhaName // ignore: cast_nullable_to_non_nullable
as String?,panchayatSamitiCode: freezed == panchayatSamitiCode ? _self.panchayatSamitiCode : panchayatSamitiCode // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,telphone: freezed == telphone ? _self.telphone : telphone // ignore: cast_nullable_to_non_nullable
as String?,add1: freezed == add1 ? _self.add1 : add1 // ignore: cast_nullable_to_non_nullable
as String?,add2: freezed == add2 ? _self.add2 : add2 // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,districtCode: freezed == districtCode ? _self.districtCode : districtCode // ignore: cast_nullable_to_non_nullable
as String?,fatherName: freezed == fatherName ? _self.fatherName : fatherName // ignore: cast_nullable_to_non_nullable
as String?,panchayatSamitiName: freezed == panchayatSamitiName ? _self.panchayatSamitiName : panchayatSamitiName // ignore: cast_nullable_to_non_nullable
as String?,gramPanchayatCode: freezed == gramPanchayatCode ? _self.gramPanchayatCode : gramPanchayatCode // ignore: cast_nullable_to_non_nullable
as String?,inActive: freezed == inActive ? _self.inActive : inActive // ignore: cast_nullable_to_non_nullable
as String?,isDbtDone: freezed == isDbtDone ? _self.isDbtDone : isDbtDone // ignore: cast_nullable_to_non_nullable
as String?,castCategoryCode: freezed == castCategoryCode ? _self.castCategoryCode : castCategoryCode // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as String?,aadharNo: freezed == aadharNo ? _self.aadharNo : aadharNo // ignore: cast_nullable_to_non_nullable
as String?,vidhanSabhaCode: freezed == vidhanSabhaCode ? _self.vidhanSabhaCode : vidhanSabhaCode // ignore: cast_nullable_to_non_nullable
as String?,gramPanchayatName: freezed == gramPanchayatName ? _self.gramPanchayatName : gramPanchayatName // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,revenueVillageName: freezed == revenueVillageName ? _self.revenueVillageName : revenueVillageName // ignore: cast_nullable_to_non_nullable
as String?,mpNameHindi: freezed == mpNameHindi ? _self.mpNameHindi : mpNameHindi // ignore: cast_nullable_to_non_nullable
as String?,blockCode: freezed == blockCode ? _self.blockCode : blockCode // ignore: cast_nullable_to_non_nullable
as String?,ifscCode: freezed == ifscCode ? _self.ifscCode : ifscCode // ignore: cast_nullable_to_non_nullable
as String?,zoneCode: freezed == zoneCode ? _self.zoneCode : zoneCode // ignore: cast_nullable_to_non_nullable
as String?,castCategoryName: freezed == castCategoryName ? _self.castCategoryName : castCategoryName // ignore: cast_nullable_to_non_nullable
as String?,janAadharNo: freezed == janAadharNo ? _self.janAadharNo : janAadharNo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MasterOption {

@JsonKey(name: 'Code') String? get code;@JsonKey(name: 'Name') String? get name;@JsonKey(name: 'Result') String? get result;
/// Create a copy of MasterOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MasterOptionCopyWith<MasterOption> get copyWith => _$MasterOptionCopyWithImpl<MasterOption>(this as MasterOption, _$identity);

  /// Serializes this MasterOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MasterOption&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,name,result);

@override
String toString() {
  return 'MasterOption(code: $code, name: $name, result: $result)';
}


}

/// @nodoc
abstract mixin class $MasterOptionCopyWith<$Res>  {
  factory $MasterOptionCopyWith(MasterOption value, $Res Function(MasterOption) _then) = _$MasterOptionCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$MasterOptionCopyWithImpl<$Res>
    implements $MasterOptionCopyWith<$Res> {
  _$MasterOptionCopyWithImpl(this._self, this._then);

  final MasterOption _self;
  final $Res Function(MasterOption) _then;

/// Create a copy of MasterOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? name = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MasterOption].
extension MasterOptionPatterns on MasterOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MasterOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MasterOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MasterOption value)  $default,){
final _that = this;
switch (_that) {
case _MasterOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MasterOption value)?  $default,){
final _that = this;
switch (_that) {
case _MasterOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MasterOption() when $default != null:
return $default(_that.code,_that.name,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _MasterOption():
return $default(_that.code,_that.name,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _MasterOption() when $default != null:
return $default(_that.code,_that.name,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MasterOption implements MasterOption {
  const _MasterOption({@JsonKey(name: 'Code') this.code, @JsonKey(name: 'Name') this.name, @JsonKey(name: 'Result') this.result});
  factory _MasterOption.fromJson(Map<String, dynamic> json) => _$MasterOptionFromJson(json);

@override@JsonKey(name: 'Code') final  String? code;
@override@JsonKey(name: 'Name') final  String? name;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of MasterOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MasterOptionCopyWith<_MasterOption> get copyWith => __$MasterOptionCopyWithImpl<_MasterOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MasterOptionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MasterOption&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,name,result);

@override
String toString() {
  return 'MasterOption(code: $code, name: $name, result: $result)';
}


}

/// @nodoc
abstract mixin class _$MasterOptionCopyWith<$Res> implements $MasterOptionCopyWith<$Res> {
  factory _$MasterOptionCopyWith(_MasterOption value, $Res Function(_MasterOption) _then) = __$MasterOptionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$MasterOptionCopyWithImpl<$Res>
    implements _$MasterOptionCopyWith<$Res> {
  __$MasterOptionCopyWithImpl(this._self, this._then);

  final _MasterOption _self;
  final $Res Function(_MasterOption) _then;

/// Create a copy of MasterOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? name = freezed,Object? result = freezed,}) {
  return _then(_MasterOption(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FarmerSaveResponse {

@JsonKey(name: 'Response') String? get response;@JsonKey(name: 'Error') String? get error;
/// Create a copy of FarmerSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerSaveResponseCopyWith<FarmerSaveResponse> get copyWith => _$FarmerSaveResponseCopyWithImpl<FarmerSaveResponse>(this as FarmerSaveResponse, _$identity);

  /// Serializes this FarmerSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'FarmerSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $FarmerSaveResponseCopyWith<$Res>  {
  factory $FarmerSaveResponseCopyWith(FarmerSaveResponse value, $Res Function(FarmerSaveResponse) _then) = _$FarmerSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$FarmerSaveResponseCopyWithImpl<$Res>
    implements $FarmerSaveResponseCopyWith<$Res> {
  _$FarmerSaveResponseCopyWithImpl(this._self, this._then);

  final FarmerSaveResponse _self;
  final $Res Function(FarmerSaveResponse) _then;

/// Create a copy of FarmerSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerSaveResponse].
extension FarmerSaveResponsePatterns on FarmerSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _FarmerSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerSaveResponse() when $default != null:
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
case _FarmerSaveResponse() when $default != null:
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
case _FarmerSaveResponse():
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
case _FarmerSaveResponse() when $default != null:
return $default(_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerSaveResponse implements FarmerSaveResponse {
  const _FarmerSaveResponse({@JsonKey(name: 'Response') this.response, @JsonKey(name: 'Error') this.error});
  factory _FarmerSaveResponse.fromJson(Map<String, dynamic> json) => _$FarmerSaveResponseFromJson(json);

@override@JsonKey(name: 'Response') final  String? response;
@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of FarmerSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerSaveResponseCopyWith<_FarmerSaveResponse> get copyWith => __$FarmerSaveResponseCopyWithImpl<_FarmerSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'FarmerSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$FarmerSaveResponseCopyWith<$Res> implements $FarmerSaveResponseCopyWith<$Res> {
  factory _$FarmerSaveResponseCopyWith(_FarmerSaveResponse value, $Res Function(_FarmerSaveResponse) _then) = __$FarmerSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$FarmerSaveResponseCopyWithImpl<$Res>
    implements _$FarmerSaveResponseCopyWith<$Res> {
  __$FarmerSaveResponseCopyWithImpl(this._self, this._then);

  final _FarmerSaveResponse _self;
  final $Res Function(_FarmerSaveResponse) _then;

/// Create a copy of FarmerSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_FarmerSaveResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BankDetailResponse {

@JsonKey(name: 'Loving') List<BankDetailItem>? get loving;
/// Create a copy of BankDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankDetailResponseCopyWith<BankDetailResponse> get copyWith => _$BankDetailResponseCopyWithImpl<BankDetailResponse>(this as BankDetailResponse, _$identity);

  /// Serializes this BankDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankDetailResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'BankDetailResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $BankDetailResponseCopyWith<$Res>  {
  factory $BankDetailResponseCopyWith(BankDetailResponse value, $Res Function(BankDetailResponse) _then) = _$BankDetailResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<BankDetailItem>? loving
});




}
/// @nodoc
class _$BankDetailResponseCopyWithImpl<$Res>
    implements $BankDetailResponseCopyWith<$Res> {
  _$BankDetailResponseCopyWithImpl(this._self, this._then);

  final BankDetailResponse _self;
  final $Res Function(BankDetailResponse) _then;

/// Create a copy of BankDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<BankDetailItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankDetailResponse].
extension BankDetailResponsePatterns on BankDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _BankDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BankDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<BankDetailItem>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankDetailResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<BankDetailItem>? loving)  $default,) {final _that = this;
switch (_that) {
case _BankDetailResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<BankDetailItem>? loving)?  $default,) {final _that = this;
switch (_that) {
case _BankDetailResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BankDetailResponse implements BankDetailResponse {
  const _BankDetailResponse({@JsonKey(name: 'Loving') final  List<BankDetailItem>? loving}): _loving = loving;
  factory _BankDetailResponse.fromJson(Map<String, dynamic> json) => _$BankDetailResponseFromJson(json);

 final  List<BankDetailItem>? _loving;
@override@JsonKey(name: 'Loving') List<BankDetailItem>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of BankDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankDetailResponseCopyWith<_BankDetailResponse> get copyWith => __$BankDetailResponseCopyWithImpl<_BankDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankDetailResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'BankDetailResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$BankDetailResponseCopyWith<$Res> implements $BankDetailResponseCopyWith<$Res> {
  factory _$BankDetailResponseCopyWith(_BankDetailResponse value, $Res Function(_BankDetailResponse) _then) = __$BankDetailResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<BankDetailItem>? loving
});




}
/// @nodoc
class __$BankDetailResponseCopyWithImpl<$Res>
    implements _$BankDetailResponseCopyWith<$Res> {
  __$BankDetailResponseCopyWithImpl(this._self, this._then);

  final _BankDetailResponse _self;
  final $Res Function(_BankDetailResponse) _then;

/// Create a copy of BankDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_BankDetailResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<BankDetailItem>?,
  ));
}


}


/// @nodoc
mixin _$BankDetailItem {

@JsonKey(name: 'BANK') String? get bank;@JsonKey(name: 'BRANCH') String? get branch;@JsonKey(name: 'IFSC') String? get ifsc;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'CITY') String? get city;@JsonKey(name: 'STATE') String? get state;@JsonKey(name: 'ADDRESS') String? get address;
/// Create a copy of BankDetailItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankDetailItemCopyWith<BankDetailItem> get copyWith => _$BankDetailItemCopyWithImpl<BankDetailItem>(this as BankDetailItem, _$identity);

  /// Serializes this BankDetailItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankDetailItem&&(identical(other.bank, bank) || other.bank == bank)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.ifsc, ifsc) || other.ifsc == ifsc)&&(identical(other.result, result) || other.result == result)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.address, address) || other.address == address));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bank,branch,ifsc,result,city,state,address);

@override
String toString() {
  return 'BankDetailItem(bank: $bank, branch: $branch, ifsc: $ifsc, result: $result, city: $city, state: $state, address: $address)';
}


}

/// @nodoc
abstract mixin class $BankDetailItemCopyWith<$Res>  {
  factory $BankDetailItemCopyWith(BankDetailItem value, $Res Function(BankDetailItem) _then) = _$BankDetailItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'BANK') String? bank,@JsonKey(name: 'BRANCH') String? branch,@JsonKey(name: 'IFSC') String? ifsc,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'CITY') String? city,@JsonKey(name: 'STATE') String? state,@JsonKey(name: 'ADDRESS') String? address
});




}
/// @nodoc
class _$BankDetailItemCopyWithImpl<$Res>
    implements $BankDetailItemCopyWith<$Res> {
  _$BankDetailItemCopyWithImpl(this._self, this._then);

  final BankDetailItem _self;
  final $Res Function(BankDetailItem) _then;

/// Create a copy of BankDetailItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bank = freezed,Object? branch = freezed,Object? ifsc = freezed,Object? result = freezed,Object? city = freezed,Object? state = freezed,Object? address = freezed,}) {
  return _then(_self.copyWith(
bank: freezed == bank ? _self.bank : bank // ignore: cast_nullable_to_non_nullable
as String?,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,ifsc: freezed == ifsc ? _self.ifsc : ifsc // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankDetailItem].
extension BankDetailItemPatterns on BankDetailItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankDetailItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankDetailItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankDetailItem value)  $default,){
final _that = this;
switch (_that) {
case _BankDetailItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankDetailItem value)?  $default,){
final _that = this;
switch (_that) {
case _BankDetailItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'BANK')  String? bank, @JsonKey(name: 'BRANCH')  String? branch, @JsonKey(name: 'IFSC')  String? ifsc, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'CITY')  String? city, @JsonKey(name: 'STATE')  String? state, @JsonKey(name: 'ADDRESS')  String? address)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankDetailItem() when $default != null:
return $default(_that.bank,_that.branch,_that.ifsc,_that.result,_that.city,_that.state,_that.address);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'BANK')  String? bank, @JsonKey(name: 'BRANCH')  String? branch, @JsonKey(name: 'IFSC')  String? ifsc, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'CITY')  String? city, @JsonKey(name: 'STATE')  String? state, @JsonKey(name: 'ADDRESS')  String? address)  $default,) {final _that = this;
switch (_that) {
case _BankDetailItem():
return $default(_that.bank,_that.branch,_that.ifsc,_that.result,_that.city,_that.state,_that.address);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'BANK')  String? bank, @JsonKey(name: 'BRANCH')  String? branch, @JsonKey(name: 'IFSC')  String? ifsc, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'CITY')  String? city, @JsonKey(name: 'STATE')  String? state, @JsonKey(name: 'ADDRESS')  String? address)?  $default,) {final _that = this;
switch (_that) {
case _BankDetailItem() when $default != null:
return $default(_that.bank,_that.branch,_that.ifsc,_that.result,_that.city,_that.state,_that.address);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BankDetailItem implements BankDetailItem {
  const _BankDetailItem({@JsonKey(name: 'BANK') this.bank, @JsonKey(name: 'BRANCH') this.branch, @JsonKey(name: 'IFSC') this.ifsc, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'CITY') this.city, @JsonKey(name: 'STATE') this.state, @JsonKey(name: 'ADDRESS') this.address});
  factory _BankDetailItem.fromJson(Map<String, dynamic> json) => _$BankDetailItemFromJson(json);

@override@JsonKey(name: 'BANK') final  String? bank;
@override@JsonKey(name: 'BRANCH') final  String? branch;
@override@JsonKey(name: 'IFSC') final  String? ifsc;
@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'CITY') final  String? city;
@override@JsonKey(name: 'STATE') final  String? state;
@override@JsonKey(name: 'ADDRESS') final  String? address;

/// Create a copy of BankDetailItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankDetailItemCopyWith<_BankDetailItem> get copyWith => __$BankDetailItemCopyWithImpl<_BankDetailItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankDetailItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankDetailItem&&(identical(other.bank, bank) || other.bank == bank)&&(identical(other.branch, branch) || other.branch == branch)&&(identical(other.ifsc, ifsc) || other.ifsc == ifsc)&&(identical(other.result, result) || other.result == result)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.address, address) || other.address == address));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bank,branch,ifsc,result,city,state,address);

@override
String toString() {
  return 'BankDetailItem(bank: $bank, branch: $branch, ifsc: $ifsc, result: $result, city: $city, state: $state, address: $address)';
}


}

/// @nodoc
abstract mixin class _$BankDetailItemCopyWith<$Res> implements $BankDetailItemCopyWith<$Res> {
  factory _$BankDetailItemCopyWith(_BankDetailItem value, $Res Function(_BankDetailItem) _then) = __$BankDetailItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'BANK') String? bank,@JsonKey(name: 'BRANCH') String? branch,@JsonKey(name: 'IFSC') String? ifsc,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'CITY') String? city,@JsonKey(name: 'STATE') String? state,@JsonKey(name: 'ADDRESS') String? address
});




}
/// @nodoc
class __$BankDetailItemCopyWithImpl<$Res>
    implements _$BankDetailItemCopyWith<$Res> {
  __$BankDetailItemCopyWithImpl(this._self, this._then);

  final _BankDetailItem _self;
  final $Res Function(_BankDetailItem) _then;

/// Create a copy of BankDetailItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bank = freezed,Object? branch = freezed,Object? ifsc = freezed,Object? result = freezed,Object? city = freezed,Object? state = freezed,Object? address = freezed,}) {
  return _then(_BankDetailItem(
bank: freezed == bank ? _self.bank : bank // ignore: cast_nullable_to_non_nullable
as String?,branch: freezed == branch ? _self.branch : branch // ignore: cast_nullable_to_non_nullable
as String?,ifsc: freezed == ifsc ? _self.ifsc : ifsc // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
