// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'farmer_profile_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FarmerProfileResponse {

@JsonKey(name: 'VSPVLCMasterGetFarmerData') List<FarmerProfileItem>? get rows;@JsonKey(name: 'Error') String? get error;
/// Create a copy of FarmerProfileResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerProfileResponseCopyWith<FarmerProfileResponse> get copyWith => _$FarmerProfileResponseCopyWithImpl<FarmerProfileResponse>(this as FarmerProfileResponse, _$identity);

  /// Serializes this FarmerProfileResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerProfileResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),error);

@override
String toString() {
  return 'FarmerProfileResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class $FarmerProfileResponseCopyWith<$Res>  {
  factory $FarmerProfileResponseCopyWith(FarmerProfileResponse value, $Res Function(FarmerProfileResponse) _then) = _$FarmerProfileResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VSPVLCMasterGetFarmerData') List<FarmerProfileItem>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$FarmerProfileResponseCopyWithImpl<$Res>
    implements $FarmerProfileResponseCopyWith<$Res> {
  _$FarmerProfileResponseCopyWithImpl(this._self, this._then);

  final FarmerProfileResponse _self;
  final $Res Function(FarmerProfileResponse) _then;

/// Create a copy of FarmerProfileResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<FarmerProfileItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerProfileResponse].
extension FarmerProfileResponsePatterns on FarmerProfileResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerProfileResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerProfileResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerProfileResponse value)  $default,){
final _that = this;
switch (_that) {
case _FarmerProfileResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerProfileResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerProfileResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VSPVLCMasterGetFarmerData')  List<FarmerProfileItem>? rows, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerProfileResponse() when $default != null:
return $default(_that.rows,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VSPVLCMasterGetFarmerData')  List<FarmerProfileItem>? rows, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _FarmerProfileResponse():
return $default(_that.rows,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VSPVLCMasterGetFarmerData')  List<FarmerProfileItem>? rows, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _FarmerProfileResponse() when $default != null:
return $default(_that.rows,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerProfileResponse implements FarmerProfileResponse {
  const _FarmerProfileResponse({@JsonKey(name: 'VSPVLCMasterGetFarmerData') final  List<FarmerProfileItem>? rows, @JsonKey(name: 'Error') this.error}): _rows = rows;
  factory _FarmerProfileResponse.fromJson(Map<String, dynamic> json) => _$FarmerProfileResponseFromJson(json);

 final  List<FarmerProfileItem>? _rows;
@override@JsonKey(name: 'VSPVLCMasterGetFarmerData') List<FarmerProfileItem>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of FarmerProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerProfileResponseCopyWith<_FarmerProfileResponse> get copyWith => __$FarmerProfileResponseCopyWithImpl<_FarmerProfileResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerProfileResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerProfileResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),error);

@override
String toString() {
  return 'FarmerProfileResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class _$FarmerProfileResponseCopyWith<$Res> implements $FarmerProfileResponseCopyWith<$Res> {
  factory _$FarmerProfileResponseCopyWith(_FarmerProfileResponse value, $Res Function(_FarmerProfileResponse) _then) = __$FarmerProfileResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VSPVLCMasterGetFarmerData') List<FarmerProfileItem>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$FarmerProfileResponseCopyWithImpl<$Res>
    implements _$FarmerProfileResponseCopyWith<$Res> {
  __$FarmerProfileResponseCopyWithImpl(this._self, this._then);

  final _FarmerProfileResponse _self;
  final $Res Function(_FarmerProfileResponse) _then;

/// Create a copy of FarmerProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_FarmerProfileResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<FarmerProfileItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FarmerProfileItem {

@JsonKey(name: 'VLC_Code_VLC_Uploader') String? get vlcUploaderCode;@JsonKey(name: 'VLC_Name') String? get vlcName;@JsonKey(name: 'MP_Code_VLC_Uploader') String? get mpUploaderCode;@JsonKey(name: 'Jan_Aadhar_No') String? get janAadharNo;@JsonKey(name: 'Jan_Aadhar_No_Verified') String? get janAadharVerified;@JsonKey(name: 'BankBranch') String? get bankBranch;@JsonKey(name: 'PayeeName') String? get payeeName;@JsonKey(name: 'BankName') String? get bankName;@JsonKey(name: 'AccountNO') String? get accountNo;@JsonKey(name: 'IFCICode') String? get ifscCode;@JsonKey(name: 'Gender') String? get gender;@JsonKey(name: 'Add1') String? get address1;@JsonKey(name: 'Add2') String? get address2;@JsonKey(name: 'DISTRICT_Code') String? get districtCode;@JsonKey(name: 'Zone_Code') String? get zoneCode;@JsonKey(name: 'BLOCK_CODE') String? get blockCode;@JsonKey(name: 'REVENUE_VILLAGE_CODE') String? get revenueVillageCode;@JsonKey(name: 'GRAMPANCHAYAT_CODE') String? get gramPanchayatCode;@JsonKey(name: 'PANCHAYAT_SAMITI_CODE') String? get panchayatSamitiCode;@JsonKey(name: 'VIDHAN_SABHA_CODE') String? get vidhanSabhaCode;@JsonKey(name: 'Village_Code') String? get villageCode;@JsonKey(name: 'CAST_CATEGORY_CODE') String? get castCode;@JsonKey(name: 'JA_caste') String? get caste;@JsonKey(name: 'JA_aadhar') String? get jaAadhar;@JsonKey(name: 'JA_mobile') String? get mobile;@JsonKey(name: 'DISTRICT_NAME') String? get districtName;@JsonKey(name: 'BLOCK_NAME') String? get blockName;@JsonKey(name: 'GRAMPANCHAYAT_NAME') String? get gramPanchayatName;@JsonKey(name: 'Zone_Name') String? get zoneName;
/// Create a copy of FarmerProfileItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerProfileItemCopyWith<FarmerProfileItem> get copyWith => _$FarmerProfileItemCopyWithImpl<FarmerProfileItem>(this as FarmerProfileItem, _$identity);

  /// Serializes this FarmerProfileItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerProfileItem&&(identical(other.vlcUploaderCode, vlcUploaderCode) || other.vlcUploaderCode == vlcUploaderCode)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.mpUploaderCode, mpUploaderCode) || other.mpUploaderCode == mpUploaderCode)&&(identical(other.janAadharNo, janAadharNo) || other.janAadharNo == janAadharNo)&&(identical(other.janAadharVerified, janAadharVerified) || other.janAadharVerified == janAadharVerified)&&(identical(other.bankBranch, bankBranch) || other.bankBranch == bankBranch)&&(identical(other.payeeName, payeeName) || other.payeeName == payeeName)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.accountNo, accountNo) || other.accountNo == accountNo)&&(identical(other.ifscCode, ifscCode) || other.ifscCode == ifscCode)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.address1, address1) || other.address1 == address1)&&(identical(other.address2, address2) || other.address2 == address2)&&(identical(other.districtCode, districtCode) || other.districtCode == districtCode)&&(identical(other.zoneCode, zoneCode) || other.zoneCode == zoneCode)&&(identical(other.blockCode, blockCode) || other.blockCode == blockCode)&&(identical(other.revenueVillageCode, revenueVillageCode) || other.revenueVillageCode == revenueVillageCode)&&(identical(other.gramPanchayatCode, gramPanchayatCode) || other.gramPanchayatCode == gramPanchayatCode)&&(identical(other.panchayatSamitiCode, panchayatSamitiCode) || other.panchayatSamitiCode == panchayatSamitiCode)&&(identical(other.vidhanSabhaCode, vidhanSabhaCode) || other.vidhanSabhaCode == vidhanSabhaCode)&&(identical(other.villageCode, villageCode) || other.villageCode == villageCode)&&(identical(other.castCode, castCode) || other.castCode == castCode)&&(identical(other.caste, caste) || other.caste == caste)&&(identical(other.jaAadhar, jaAadhar) || other.jaAadhar == jaAadhar)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.districtName, districtName) || other.districtName == districtName)&&(identical(other.blockName, blockName) || other.blockName == blockName)&&(identical(other.gramPanchayatName, gramPanchayatName) || other.gramPanchayatName == gramPanchayatName)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,vlcUploaderCode,vlcName,mpUploaderCode,janAadharNo,janAadharVerified,bankBranch,payeeName,bankName,accountNo,ifscCode,gender,address1,address2,districtCode,zoneCode,blockCode,revenueVillageCode,gramPanchayatCode,panchayatSamitiCode,vidhanSabhaCode,villageCode,castCode,caste,jaAadhar,mobile,districtName,blockName,gramPanchayatName,zoneName]);

@override
String toString() {
  return 'FarmerProfileItem(vlcUploaderCode: $vlcUploaderCode, vlcName: $vlcName, mpUploaderCode: $mpUploaderCode, janAadharNo: $janAadharNo, janAadharVerified: $janAadharVerified, bankBranch: $bankBranch, payeeName: $payeeName, bankName: $bankName, accountNo: $accountNo, ifscCode: $ifscCode, gender: $gender, address1: $address1, address2: $address2, districtCode: $districtCode, zoneCode: $zoneCode, blockCode: $blockCode, revenueVillageCode: $revenueVillageCode, gramPanchayatCode: $gramPanchayatCode, panchayatSamitiCode: $panchayatSamitiCode, vidhanSabhaCode: $vidhanSabhaCode, villageCode: $villageCode, castCode: $castCode, caste: $caste, jaAadhar: $jaAadhar, mobile: $mobile, districtName: $districtName, blockName: $blockName, gramPanchayatName: $gramPanchayatName, zoneName: $zoneName)';
}


}

/// @nodoc
abstract mixin class $FarmerProfileItemCopyWith<$Res>  {
  factory $FarmerProfileItemCopyWith(FarmerProfileItem value, $Res Function(FarmerProfileItem) _then) = _$FarmerProfileItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcUploaderCode,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpUploaderCode,@JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,@JsonKey(name: 'Jan_Aadhar_No_Verified') String? janAadharVerified,@JsonKey(name: 'BankBranch') String? bankBranch,@JsonKey(name: 'PayeeName') String? payeeName,@JsonKey(name: 'BankName') String? bankName,@JsonKey(name: 'AccountNO') String? accountNo,@JsonKey(name: 'IFCICode') String? ifscCode,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Add1') String? address1,@JsonKey(name: 'Add2') String? address2,@JsonKey(name: 'DISTRICT_Code') String? districtCode,@JsonKey(name: 'Zone_Code') String? zoneCode,@JsonKey(name: 'BLOCK_CODE') String? blockCode,@JsonKey(name: 'REVENUE_VILLAGE_CODE') String? revenueVillageCode,@JsonKey(name: 'GRAMPANCHAYAT_CODE') String? gramPanchayatCode,@JsonKey(name: 'PANCHAYAT_SAMITI_CODE') String? panchayatSamitiCode,@JsonKey(name: 'VIDHAN_SABHA_CODE') String? vidhanSabhaCode,@JsonKey(name: 'Village_Code') String? villageCode,@JsonKey(name: 'CAST_CATEGORY_CODE') String? castCode,@JsonKey(name: 'JA_caste') String? caste,@JsonKey(name: 'JA_aadhar') String? jaAadhar,@JsonKey(name: 'JA_mobile') String? mobile,@JsonKey(name: 'DISTRICT_NAME') String? districtName,@JsonKey(name: 'BLOCK_NAME') String? blockName,@JsonKey(name: 'GRAMPANCHAYAT_NAME') String? gramPanchayatName,@JsonKey(name: 'Zone_Name') String? zoneName
});




}
/// @nodoc
class _$FarmerProfileItemCopyWithImpl<$Res>
    implements $FarmerProfileItemCopyWith<$Res> {
  _$FarmerProfileItemCopyWithImpl(this._self, this._then);

  final FarmerProfileItem _self;
  final $Res Function(FarmerProfileItem) _then;

/// Create a copy of FarmerProfileItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vlcUploaderCode = freezed,Object? vlcName = freezed,Object? mpUploaderCode = freezed,Object? janAadharNo = freezed,Object? janAadharVerified = freezed,Object? bankBranch = freezed,Object? payeeName = freezed,Object? bankName = freezed,Object? accountNo = freezed,Object? ifscCode = freezed,Object? gender = freezed,Object? address1 = freezed,Object? address2 = freezed,Object? districtCode = freezed,Object? zoneCode = freezed,Object? blockCode = freezed,Object? revenueVillageCode = freezed,Object? gramPanchayatCode = freezed,Object? panchayatSamitiCode = freezed,Object? vidhanSabhaCode = freezed,Object? villageCode = freezed,Object? castCode = freezed,Object? caste = freezed,Object? jaAadhar = freezed,Object? mobile = freezed,Object? districtName = freezed,Object? blockName = freezed,Object? gramPanchayatName = freezed,Object? zoneName = freezed,}) {
  return _then(_self.copyWith(
vlcUploaderCode: freezed == vlcUploaderCode ? _self.vlcUploaderCode : vlcUploaderCode // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,mpUploaderCode: freezed == mpUploaderCode ? _self.mpUploaderCode : mpUploaderCode // ignore: cast_nullable_to_non_nullable
as String?,janAadharNo: freezed == janAadharNo ? _self.janAadharNo : janAadharNo // ignore: cast_nullable_to_non_nullable
as String?,janAadharVerified: freezed == janAadharVerified ? _self.janAadharVerified : janAadharVerified // ignore: cast_nullable_to_non_nullable
as String?,bankBranch: freezed == bankBranch ? _self.bankBranch : bankBranch // ignore: cast_nullable_to_non_nullable
as String?,payeeName: freezed == payeeName ? _self.payeeName : payeeName // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,accountNo: freezed == accountNo ? _self.accountNo : accountNo // ignore: cast_nullable_to_non_nullable
as String?,ifscCode: freezed == ifscCode ? _self.ifscCode : ifscCode // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,address1: freezed == address1 ? _self.address1 : address1 // ignore: cast_nullable_to_non_nullable
as String?,address2: freezed == address2 ? _self.address2 : address2 // ignore: cast_nullable_to_non_nullable
as String?,districtCode: freezed == districtCode ? _self.districtCode : districtCode // ignore: cast_nullable_to_non_nullable
as String?,zoneCode: freezed == zoneCode ? _self.zoneCode : zoneCode // ignore: cast_nullable_to_non_nullable
as String?,blockCode: freezed == blockCode ? _self.blockCode : blockCode // ignore: cast_nullable_to_non_nullable
as String?,revenueVillageCode: freezed == revenueVillageCode ? _self.revenueVillageCode : revenueVillageCode // ignore: cast_nullable_to_non_nullable
as String?,gramPanchayatCode: freezed == gramPanchayatCode ? _self.gramPanchayatCode : gramPanchayatCode // ignore: cast_nullable_to_non_nullable
as String?,panchayatSamitiCode: freezed == panchayatSamitiCode ? _self.panchayatSamitiCode : panchayatSamitiCode // ignore: cast_nullable_to_non_nullable
as String?,vidhanSabhaCode: freezed == vidhanSabhaCode ? _self.vidhanSabhaCode : vidhanSabhaCode // ignore: cast_nullable_to_non_nullable
as String?,villageCode: freezed == villageCode ? _self.villageCode : villageCode // ignore: cast_nullable_to_non_nullable
as String?,castCode: freezed == castCode ? _self.castCode : castCode // ignore: cast_nullable_to_non_nullable
as String?,caste: freezed == caste ? _self.caste : caste // ignore: cast_nullable_to_non_nullable
as String?,jaAadhar: freezed == jaAadhar ? _self.jaAadhar : jaAadhar // ignore: cast_nullable_to_non_nullable
as String?,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,districtName: freezed == districtName ? _self.districtName : districtName // ignore: cast_nullable_to_non_nullable
as String?,blockName: freezed == blockName ? _self.blockName : blockName // ignore: cast_nullable_to_non_nullable
as String?,gramPanchayatName: freezed == gramPanchayatName ? _self.gramPanchayatName : gramPanchayatName // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerProfileItem].
extension FarmerProfileItemPatterns on FarmerProfileItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerProfileItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerProfileItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerProfileItem value)  $default,){
final _that = this;
switch (_that) {
case _FarmerProfileItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerProfileItem value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerProfileItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcUploaderCode, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpUploaderCode, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'Jan_Aadhar_No_Verified')  String? janAadharVerified, @JsonKey(name: 'BankBranch')  String? bankBranch, @JsonKey(name: 'PayeeName')  String? payeeName, @JsonKey(name: 'BankName')  String? bankName, @JsonKey(name: 'AccountNO')  String? accountNo, @JsonKey(name: 'IFCICode')  String? ifscCode, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Add1')  String? address1, @JsonKey(name: 'Add2')  String? address2, @JsonKey(name: 'DISTRICT_Code')  String? districtCode, @JsonKey(name: 'Zone_Code')  String? zoneCode, @JsonKey(name: 'BLOCK_CODE')  String? blockCode, @JsonKey(name: 'REVENUE_VILLAGE_CODE')  String? revenueVillageCode, @JsonKey(name: 'GRAMPANCHAYAT_CODE')  String? gramPanchayatCode, @JsonKey(name: 'PANCHAYAT_SAMITI_CODE')  String? panchayatSamitiCode, @JsonKey(name: 'VIDHAN_SABHA_CODE')  String? vidhanSabhaCode, @JsonKey(name: 'Village_Code')  String? villageCode, @JsonKey(name: 'CAST_CATEGORY_CODE')  String? castCode, @JsonKey(name: 'JA_caste')  String? caste, @JsonKey(name: 'JA_aadhar')  String? jaAadhar, @JsonKey(name: 'JA_mobile')  String? mobile, @JsonKey(name: 'DISTRICT_NAME')  String? districtName, @JsonKey(name: 'BLOCK_NAME')  String? blockName, @JsonKey(name: 'GRAMPANCHAYAT_NAME')  String? gramPanchayatName, @JsonKey(name: 'Zone_Name')  String? zoneName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerProfileItem() when $default != null:
return $default(_that.vlcUploaderCode,_that.vlcName,_that.mpUploaderCode,_that.janAadharNo,_that.janAadharVerified,_that.bankBranch,_that.payeeName,_that.bankName,_that.accountNo,_that.ifscCode,_that.gender,_that.address1,_that.address2,_that.districtCode,_that.zoneCode,_that.blockCode,_that.revenueVillageCode,_that.gramPanchayatCode,_that.panchayatSamitiCode,_that.vidhanSabhaCode,_that.villageCode,_that.castCode,_that.caste,_that.jaAadhar,_that.mobile,_that.districtName,_that.blockName,_that.gramPanchayatName,_that.zoneName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcUploaderCode, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpUploaderCode, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'Jan_Aadhar_No_Verified')  String? janAadharVerified, @JsonKey(name: 'BankBranch')  String? bankBranch, @JsonKey(name: 'PayeeName')  String? payeeName, @JsonKey(name: 'BankName')  String? bankName, @JsonKey(name: 'AccountNO')  String? accountNo, @JsonKey(name: 'IFCICode')  String? ifscCode, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Add1')  String? address1, @JsonKey(name: 'Add2')  String? address2, @JsonKey(name: 'DISTRICT_Code')  String? districtCode, @JsonKey(name: 'Zone_Code')  String? zoneCode, @JsonKey(name: 'BLOCK_CODE')  String? blockCode, @JsonKey(name: 'REVENUE_VILLAGE_CODE')  String? revenueVillageCode, @JsonKey(name: 'GRAMPANCHAYAT_CODE')  String? gramPanchayatCode, @JsonKey(name: 'PANCHAYAT_SAMITI_CODE')  String? panchayatSamitiCode, @JsonKey(name: 'VIDHAN_SABHA_CODE')  String? vidhanSabhaCode, @JsonKey(name: 'Village_Code')  String? villageCode, @JsonKey(name: 'CAST_CATEGORY_CODE')  String? castCode, @JsonKey(name: 'JA_caste')  String? caste, @JsonKey(name: 'JA_aadhar')  String? jaAadhar, @JsonKey(name: 'JA_mobile')  String? mobile, @JsonKey(name: 'DISTRICT_NAME')  String? districtName, @JsonKey(name: 'BLOCK_NAME')  String? blockName, @JsonKey(name: 'GRAMPANCHAYAT_NAME')  String? gramPanchayatName, @JsonKey(name: 'Zone_Name')  String? zoneName)  $default,) {final _that = this;
switch (_that) {
case _FarmerProfileItem():
return $default(_that.vlcUploaderCode,_that.vlcName,_that.mpUploaderCode,_that.janAadharNo,_that.janAadharVerified,_that.bankBranch,_that.payeeName,_that.bankName,_that.accountNo,_that.ifscCode,_that.gender,_that.address1,_that.address2,_that.districtCode,_that.zoneCode,_that.blockCode,_that.revenueVillageCode,_that.gramPanchayatCode,_that.panchayatSamitiCode,_that.vidhanSabhaCode,_that.villageCode,_that.castCode,_that.caste,_that.jaAadhar,_that.mobile,_that.districtName,_that.blockName,_that.gramPanchayatName,_that.zoneName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcUploaderCode, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpUploaderCode, @JsonKey(name: 'Jan_Aadhar_No')  String? janAadharNo, @JsonKey(name: 'Jan_Aadhar_No_Verified')  String? janAadharVerified, @JsonKey(name: 'BankBranch')  String? bankBranch, @JsonKey(name: 'PayeeName')  String? payeeName, @JsonKey(name: 'BankName')  String? bankName, @JsonKey(name: 'AccountNO')  String? accountNo, @JsonKey(name: 'IFCICode')  String? ifscCode, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Add1')  String? address1, @JsonKey(name: 'Add2')  String? address2, @JsonKey(name: 'DISTRICT_Code')  String? districtCode, @JsonKey(name: 'Zone_Code')  String? zoneCode, @JsonKey(name: 'BLOCK_CODE')  String? blockCode, @JsonKey(name: 'REVENUE_VILLAGE_CODE')  String? revenueVillageCode, @JsonKey(name: 'GRAMPANCHAYAT_CODE')  String? gramPanchayatCode, @JsonKey(name: 'PANCHAYAT_SAMITI_CODE')  String? panchayatSamitiCode, @JsonKey(name: 'VIDHAN_SABHA_CODE')  String? vidhanSabhaCode, @JsonKey(name: 'Village_Code')  String? villageCode, @JsonKey(name: 'CAST_CATEGORY_CODE')  String? castCode, @JsonKey(name: 'JA_caste')  String? caste, @JsonKey(name: 'JA_aadhar')  String? jaAadhar, @JsonKey(name: 'JA_mobile')  String? mobile, @JsonKey(name: 'DISTRICT_NAME')  String? districtName, @JsonKey(name: 'BLOCK_NAME')  String? blockName, @JsonKey(name: 'GRAMPANCHAYAT_NAME')  String? gramPanchayatName, @JsonKey(name: 'Zone_Name')  String? zoneName)?  $default,) {final _that = this;
switch (_that) {
case _FarmerProfileItem() when $default != null:
return $default(_that.vlcUploaderCode,_that.vlcName,_that.mpUploaderCode,_that.janAadharNo,_that.janAadharVerified,_that.bankBranch,_that.payeeName,_that.bankName,_that.accountNo,_that.ifscCode,_that.gender,_that.address1,_that.address2,_that.districtCode,_that.zoneCode,_that.blockCode,_that.revenueVillageCode,_that.gramPanchayatCode,_that.panchayatSamitiCode,_that.vidhanSabhaCode,_that.villageCode,_that.castCode,_that.caste,_that.jaAadhar,_that.mobile,_that.districtName,_that.blockName,_that.gramPanchayatName,_that.zoneName);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerProfileItem implements FarmerProfileItem {
  const _FarmerProfileItem({@JsonKey(name: 'VLC_Code_VLC_Uploader') this.vlcUploaderCode, @JsonKey(name: 'VLC_Name') this.vlcName, @JsonKey(name: 'MP_Code_VLC_Uploader') this.mpUploaderCode, @JsonKey(name: 'Jan_Aadhar_No') this.janAadharNo, @JsonKey(name: 'Jan_Aadhar_No_Verified') this.janAadharVerified, @JsonKey(name: 'BankBranch') this.bankBranch, @JsonKey(name: 'PayeeName') this.payeeName, @JsonKey(name: 'BankName') this.bankName, @JsonKey(name: 'AccountNO') this.accountNo, @JsonKey(name: 'IFCICode') this.ifscCode, @JsonKey(name: 'Gender') this.gender, @JsonKey(name: 'Add1') this.address1, @JsonKey(name: 'Add2') this.address2, @JsonKey(name: 'DISTRICT_Code') this.districtCode, @JsonKey(name: 'Zone_Code') this.zoneCode, @JsonKey(name: 'BLOCK_CODE') this.blockCode, @JsonKey(name: 'REVENUE_VILLAGE_CODE') this.revenueVillageCode, @JsonKey(name: 'GRAMPANCHAYAT_CODE') this.gramPanchayatCode, @JsonKey(name: 'PANCHAYAT_SAMITI_CODE') this.panchayatSamitiCode, @JsonKey(name: 'VIDHAN_SABHA_CODE') this.vidhanSabhaCode, @JsonKey(name: 'Village_Code') this.villageCode, @JsonKey(name: 'CAST_CATEGORY_CODE') this.castCode, @JsonKey(name: 'JA_caste') this.caste, @JsonKey(name: 'JA_aadhar') this.jaAadhar, @JsonKey(name: 'JA_mobile') this.mobile, @JsonKey(name: 'DISTRICT_NAME') this.districtName, @JsonKey(name: 'BLOCK_NAME') this.blockName, @JsonKey(name: 'GRAMPANCHAYAT_NAME') this.gramPanchayatName, @JsonKey(name: 'Zone_Name') this.zoneName});
  factory _FarmerProfileItem.fromJson(Map<String, dynamic> json) => _$FarmerProfileItemFromJson(json);

@override@JsonKey(name: 'VLC_Code_VLC_Uploader') final  String? vlcUploaderCode;
@override@JsonKey(name: 'VLC_Name') final  String? vlcName;
@override@JsonKey(name: 'MP_Code_VLC_Uploader') final  String? mpUploaderCode;
@override@JsonKey(name: 'Jan_Aadhar_No') final  String? janAadharNo;
@override@JsonKey(name: 'Jan_Aadhar_No_Verified') final  String? janAadharVerified;
@override@JsonKey(name: 'BankBranch') final  String? bankBranch;
@override@JsonKey(name: 'PayeeName') final  String? payeeName;
@override@JsonKey(name: 'BankName') final  String? bankName;
@override@JsonKey(name: 'AccountNO') final  String? accountNo;
@override@JsonKey(name: 'IFCICode') final  String? ifscCode;
@override@JsonKey(name: 'Gender') final  String? gender;
@override@JsonKey(name: 'Add1') final  String? address1;
@override@JsonKey(name: 'Add2') final  String? address2;
@override@JsonKey(name: 'DISTRICT_Code') final  String? districtCode;
@override@JsonKey(name: 'Zone_Code') final  String? zoneCode;
@override@JsonKey(name: 'BLOCK_CODE') final  String? blockCode;
@override@JsonKey(name: 'REVENUE_VILLAGE_CODE') final  String? revenueVillageCode;
@override@JsonKey(name: 'GRAMPANCHAYAT_CODE') final  String? gramPanchayatCode;
@override@JsonKey(name: 'PANCHAYAT_SAMITI_CODE') final  String? panchayatSamitiCode;
@override@JsonKey(name: 'VIDHAN_SABHA_CODE') final  String? vidhanSabhaCode;
@override@JsonKey(name: 'Village_Code') final  String? villageCode;
@override@JsonKey(name: 'CAST_CATEGORY_CODE') final  String? castCode;
@override@JsonKey(name: 'JA_caste') final  String? caste;
@override@JsonKey(name: 'JA_aadhar') final  String? jaAadhar;
@override@JsonKey(name: 'JA_mobile') final  String? mobile;
@override@JsonKey(name: 'DISTRICT_NAME') final  String? districtName;
@override@JsonKey(name: 'BLOCK_NAME') final  String? blockName;
@override@JsonKey(name: 'GRAMPANCHAYAT_NAME') final  String? gramPanchayatName;
@override@JsonKey(name: 'Zone_Name') final  String? zoneName;

/// Create a copy of FarmerProfileItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerProfileItemCopyWith<_FarmerProfileItem> get copyWith => __$FarmerProfileItemCopyWithImpl<_FarmerProfileItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerProfileItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerProfileItem&&(identical(other.vlcUploaderCode, vlcUploaderCode) || other.vlcUploaderCode == vlcUploaderCode)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.mpUploaderCode, mpUploaderCode) || other.mpUploaderCode == mpUploaderCode)&&(identical(other.janAadharNo, janAadharNo) || other.janAadharNo == janAadharNo)&&(identical(other.janAadharVerified, janAadharVerified) || other.janAadharVerified == janAadharVerified)&&(identical(other.bankBranch, bankBranch) || other.bankBranch == bankBranch)&&(identical(other.payeeName, payeeName) || other.payeeName == payeeName)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.accountNo, accountNo) || other.accountNo == accountNo)&&(identical(other.ifscCode, ifscCode) || other.ifscCode == ifscCode)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.address1, address1) || other.address1 == address1)&&(identical(other.address2, address2) || other.address2 == address2)&&(identical(other.districtCode, districtCode) || other.districtCode == districtCode)&&(identical(other.zoneCode, zoneCode) || other.zoneCode == zoneCode)&&(identical(other.blockCode, blockCode) || other.blockCode == blockCode)&&(identical(other.revenueVillageCode, revenueVillageCode) || other.revenueVillageCode == revenueVillageCode)&&(identical(other.gramPanchayatCode, gramPanchayatCode) || other.gramPanchayatCode == gramPanchayatCode)&&(identical(other.panchayatSamitiCode, panchayatSamitiCode) || other.panchayatSamitiCode == panchayatSamitiCode)&&(identical(other.vidhanSabhaCode, vidhanSabhaCode) || other.vidhanSabhaCode == vidhanSabhaCode)&&(identical(other.villageCode, villageCode) || other.villageCode == villageCode)&&(identical(other.castCode, castCode) || other.castCode == castCode)&&(identical(other.caste, caste) || other.caste == caste)&&(identical(other.jaAadhar, jaAadhar) || other.jaAadhar == jaAadhar)&&(identical(other.mobile, mobile) || other.mobile == mobile)&&(identical(other.districtName, districtName) || other.districtName == districtName)&&(identical(other.blockName, blockName) || other.blockName == blockName)&&(identical(other.gramPanchayatName, gramPanchayatName) || other.gramPanchayatName == gramPanchayatName)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,vlcUploaderCode,vlcName,mpUploaderCode,janAadharNo,janAadharVerified,bankBranch,payeeName,bankName,accountNo,ifscCode,gender,address1,address2,districtCode,zoneCode,blockCode,revenueVillageCode,gramPanchayatCode,panchayatSamitiCode,vidhanSabhaCode,villageCode,castCode,caste,jaAadhar,mobile,districtName,blockName,gramPanchayatName,zoneName]);

@override
String toString() {
  return 'FarmerProfileItem(vlcUploaderCode: $vlcUploaderCode, vlcName: $vlcName, mpUploaderCode: $mpUploaderCode, janAadharNo: $janAadharNo, janAadharVerified: $janAadharVerified, bankBranch: $bankBranch, payeeName: $payeeName, bankName: $bankName, accountNo: $accountNo, ifscCode: $ifscCode, gender: $gender, address1: $address1, address2: $address2, districtCode: $districtCode, zoneCode: $zoneCode, blockCode: $blockCode, revenueVillageCode: $revenueVillageCode, gramPanchayatCode: $gramPanchayatCode, panchayatSamitiCode: $panchayatSamitiCode, vidhanSabhaCode: $vidhanSabhaCode, villageCode: $villageCode, castCode: $castCode, caste: $caste, jaAadhar: $jaAadhar, mobile: $mobile, districtName: $districtName, blockName: $blockName, gramPanchayatName: $gramPanchayatName, zoneName: $zoneName)';
}


}

/// @nodoc
abstract mixin class _$FarmerProfileItemCopyWith<$Res> implements $FarmerProfileItemCopyWith<$Res> {
  factory _$FarmerProfileItemCopyWith(_FarmerProfileItem value, $Res Function(_FarmerProfileItem) _then) = __$FarmerProfileItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcUploaderCode,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpUploaderCode,@JsonKey(name: 'Jan_Aadhar_No') String? janAadharNo,@JsonKey(name: 'Jan_Aadhar_No_Verified') String? janAadharVerified,@JsonKey(name: 'BankBranch') String? bankBranch,@JsonKey(name: 'PayeeName') String? payeeName,@JsonKey(name: 'BankName') String? bankName,@JsonKey(name: 'AccountNO') String? accountNo,@JsonKey(name: 'IFCICode') String? ifscCode,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Add1') String? address1,@JsonKey(name: 'Add2') String? address2,@JsonKey(name: 'DISTRICT_Code') String? districtCode,@JsonKey(name: 'Zone_Code') String? zoneCode,@JsonKey(name: 'BLOCK_CODE') String? blockCode,@JsonKey(name: 'REVENUE_VILLAGE_CODE') String? revenueVillageCode,@JsonKey(name: 'GRAMPANCHAYAT_CODE') String? gramPanchayatCode,@JsonKey(name: 'PANCHAYAT_SAMITI_CODE') String? panchayatSamitiCode,@JsonKey(name: 'VIDHAN_SABHA_CODE') String? vidhanSabhaCode,@JsonKey(name: 'Village_Code') String? villageCode,@JsonKey(name: 'CAST_CATEGORY_CODE') String? castCode,@JsonKey(name: 'JA_caste') String? caste,@JsonKey(name: 'JA_aadhar') String? jaAadhar,@JsonKey(name: 'JA_mobile') String? mobile,@JsonKey(name: 'DISTRICT_NAME') String? districtName,@JsonKey(name: 'BLOCK_NAME') String? blockName,@JsonKey(name: 'GRAMPANCHAYAT_NAME') String? gramPanchayatName,@JsonKey(name: 'Zone_Name') String? zoneName
});




}
/// @nodoc
class __$FarmerProfileItemCopyWithImpl<$Res>
    implements _$FarmerProfileItemCopyWith<$Res> {
  __$FarmerProfileItemCopyWithImpl(this._self, this._then);

  final _FarmerProfileItem _self;
  final $Res Function(_FarmerProfileItem) _then;

/// Create a copy of FarmerProfileItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vlcUploaderCode = freezed,Object? vlcName = freezed,Object? mpUploaderCode = freezed,Object? janAadharNo = freezed,Object? janAadharVerified = freezed,Object? bankBranch = freezed,Object? payeeName = freezed,Object? bankName = freezed,Object? accountNo = freezed,Object? ifscCode = freezed,Object? gender = freezed,Object? address1 = freezed,Object? address2 = freezed,Object? districtCode = freezed,Object? zoneCode = freezed,Object? blockCode = freezed,Object? revenueVillageCode = freezed,Object? gramPanchayatCode = freezed,Object? panchayatSamitiCode = freezed,Object? vidhanSabhaCode = freezed,Object? villageCode = freezed,Object? castCode = freezed,Object? caste = freezed,Object? jaAadhar = freezed,Object? mobile = freezed,Object? districtName = freezed,Object? blockName = freezed,Object? gramPanchayatName = freezed,Object? zoneName = freezed,}) {
  return _then(_FarmerProfileItem(
vlcUploaderCode: freezed == vlcUploaderCode ? _self.vlcUploaderCode : vlcUploaderCode // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,mpUploaderCode: freezed == mpUploaderCode ? _self.mpUploaderCode : mpUploaderCode // ignore: cast_nullable_to_non_nullable
as String?,janAadharNo: freezed == janAadharNo ? _self.janAadharNo : janAadharNo // ignore: cast_nullable_to_non_nullable
as String?,janAadharVerified: freezed == janAadharVerified ? _self.janAadharVerified : janAadharVerified // ignore: cast_nullable_to_non_nullable
as String?,bankBranch: freezed == bankBranch ? _self.bankBranch : bankBranch // ignore: cast_nullable_to_non_nullable
as String?,payeeName: freezed == payeeName ? _self.payeeName : payeeName // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,accountNo: freezed == accountNo ? _self.accountNo : accountNo // ignore: cast_nullable_to_non_nullable
as String?,ifscCode: freezed == ifscCode ? _self.ifscCode : ifscCode // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,address1: freezed == address1 ? _self.address1 : address1 // ignore: cast_nullable_to_non_nullable
as String?,address2: freezed == address2 ? _self.address2 : address2 // ignore: cast_nullable_to_non_nullable
as String?,districtCode: freezed == districtCode ? _self.districtCode : districtCode // ignore: cast_nullable_to_non_nullable
as String?,zoneCode: freezed == zoneCode ? _self.zoneCode : zoneCode // ignore: cast_nullable_to_non_nullable
as String?,blockCode: freezed == blockCode ? _self.blockCode : blockCode // ignore: cast_nullable_to_non_nullable
as String?,revenueVillageCode: freezed == revenueVillageCode ? _self.revenueVillageCode : revenueVillageCode // ignore: cast_nullable_to_non_nullable
as String?,gramPanchayatCode: freezed == gramPanchayatCode ? _self.gramPanchayatCode : gramPanchayatCode // ignore: cast_nullable_to_non_nullable
as String?,panchayatSamitiCode: freezed == panchayatSamitiCode ? _self.panchayatSamitiCode : panchayatSamitiCode // ignore: cast_nullable_to_non_nullable
as String?,vidhanSabhaCode: freezed == vidhanSabhaCode ? _self.vidhanSabhaCode : vidhanSabhaCode // ignore: cast_nullable_to_non_nullable
as String?,villageCode: freezed == villageCode ? _self.villageCode : villageCode // ignore: cast_nullable_to_non_nullable
as String?,castCode: freezed == castCode ? _self.castCode : castCode // ignore: cast_nullable_to_non_nullable
as String?,caste: freezed == caste ? _self.caste : caste // ignore: cast_nullable_to_non_nullable
as String?,jaAadhar: freezed == jaAadhar ? _self.jaAadhar : jaAadhar // ignore: cast_nullable_to_non_nullable
as String?,mobile: freezed == mobile ? _self.mobile : mobile // ignore: cast_nullable_to_non_nullable
as String?,districtName: freezed == districtName ? _self.districtName : districtName // ignore: cast_nullable_to_non_nullable
as String?,blockName: freezed == blockName ? _self.blockName : blockName // ignore: cast_nullable_to_non_nullable
as String?,gramPanchayatName: freezed == gramPanchayatName ? _self.gramPanchayatName : gramPanchayatName // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
