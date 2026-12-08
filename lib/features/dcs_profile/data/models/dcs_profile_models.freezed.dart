// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dcs_profile_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DcsProfileResponse {

@JsonKey(name: 'VSPVLCMasterGetData') List<DcsProfileDetail>? get data;@JsonKey(name: 'Error') String? get error;
/// Create a copy of DcsProfileResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsProfileResponseCopyWith<DcsProfileResponse> get copyWith => _$DcsProfileResponseCopyWithImpl<DcsProfileResponse>(this as DcsProfileResponse, _$identity);

  /// Serializes this DcsProfileResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsProfileResponse&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),error);

@override
String toString() {
  return 'DcsProfileResponse(data: $data, error: $error)';
}


}

/// @nodoc
abstract mixin class $DcsProfileResponseCopyWith<$Res>  {
  factory $DcsProfileResponseCopyWith(DcsProfileResponse value, $Res Function(DcsProfileResponse) _then) = _$DcsProfileResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VSPVLCMasterGetData') List<DcsProfileDetail>? data,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$DcsProfileResponseCopyWithImpl<$Res>
    implements $DcsProfileResponseCopyWith<$Res> {
  _$DcsProfileResponseCopyWithImpl(this._self, this._then);

  final DcsProfileResponse _self;
  final $Res Function(DcsProfileResponse) _then;

/// Create a copy of DcsProfileResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<DcsProfileDetail>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsProfileResponse].
extension DcsProfileResponsePatterns on DcsProfileResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsProfileResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsProfileResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsProfileResponse value)  $default,){
final _that = this;
switch (_that) {
case _DcsProfileResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsProfileResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DcsProfileResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VSPVLCMasterGetData')  List<DcsProfileDetail>? data, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsProfileResponse() when $default != null:
return $default(_that.data,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VSPVLCMasterGetData')  List<DcsProfileDetail>? data, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _DcsProfileResponse():
return $default(_that.data,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VSPVLCMasterGetData')  List<DcsProfileDetail>? data, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _DcsProfileResponse() when $default != null:
return $default(_that.data,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsProfileResponse implements DcsProfileResponse {
  const _DcsProfileResponse({@JsonKey(name: 'VSPVLCMasterGetData') final  List<DcsProfileDetail>? data, @JsonKey(name: 'Error') this.error}): _data = data;
  factory _DcsProfileResponse.fromJson(Map<String, dynamic> json) => _$DcsProfileResponseFromJson(json);

 final  List<DcsProfileDetail>? _data;
@override@JsonKey(name: 'VSPVLCMasterGetData') List<DcsProfileDetail>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of DcsProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsProfileResponseCopyWith<_DcsProfileResponse> get copyWith => __$DcsProfileResponseCopyWithImpl<_DcsProfileResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsProfileResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsProfileResponse&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),error);

@override
String toString() {
  return 'DcsProfileResponse(data: $data, error: $error)';
}


}

/// @nodoc
abstract mixin class _$DcsProfileResponseCopyWith<$Res> implements $DcsProfileResponseCopyWith<$Res> {
  factory _$DcsProfileResponseCopyWith(_DcsProfileResponse value, $Res Function(_DcsProfileResponse) _then) = __$DcsProfileResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VSPVLCMasterGetData') List<DcsProfileDetail>? data,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$DcsProfileResponseCopyWithImpl<$Res>
    implements _$DcsProfileResponseCopyWith<$Res> {
  __$DcsProfileResponseCopyWithImpl(this._self, this._then);

  final _DcsProfileResponse _self;
  final $Res Function(_DcsProfileResponse) _then;

/// Create a copy of DcsProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? error = freezed,}) {
  return _then(_DcsProfileResponse(
data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<DcsProfileDetail>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsProfileDetail {

@JsonKey(name: 'VLC_Code') String? get vlcCode;@JsonKey(name: 'VLC_Code_VLC_Uploader') String? get vlcCodeUploader;@JsonKey(name: 'VLC_Name') String? get vlcName;@JsonKey(name: 'Vendor_Name') String? get vendorName;@JsonKey(name: 'MCC') String? get mcc;@JsonKey(name: 'MCC_NAME') String? get mccName;@JsonKey(name: 'Phone1') String? get phone1;@JsonKey(name: 'Gender') String? get gender;@JsonKey(name: 'Zone_Code') String? get zoneCode;@JsonKey(name: 'Zone_Name') String? get zoneName;@JsonKey(name: 'isOwnBMC') String? get isOwnBmc;@JsonKey(name: 'Bank_Name') String? get bankName;@JsonKey(name: 'Branch_Name') String? get branchName;@JsonKey(name: 'Account_No') String? get accountNo;@JsonKey(name: 'BankBranch2') String? get bankBranch2;@JsonKey(name: 'AccNo2') String? get accNo2;@JsonKey(name: 'PAN') String? get pan;@JsonKey(name: 'SupervisorOrRPName') String? get supervisorOrRpName;@JsonKey(name: 'REVENUE_VILLAGE_NAME') String? get revenueVillageName;@JsonKey(name: 'GRAMPANCHAYAT_Name') String? get gramPanchayatName;@JsonKey(name: 'VIDHAN_SABHA_NAME') String? get vidhanSabhaName;@JsonKey(name: 'Latitude') String? get latitude;@JsonKey(name: 'Longitude') String? get longitude;@JsonKey(name: 'File_Info') String? get fileInfo;@JsonKey(name: 'IsAMCU') String? get isAmcu;@JsonKey(name: 'BrandName') String? get amcuBrandName;/// Native API typo: SerailNo
@JsonKey(name: 'SerailNo') String? get amcuSerialNo;@JsonKey(name: 'AMCU_FILE_INFO') String? get amcuFileInfo;@JsonKey(name: 'AMCU_FILE_LATITUDE') String? get amcuFileLatitude;@JsonKey(name: 'AMCU_FILE_LONGITUDE') String? get amcuFileLongitude;@JsonKey(name: 'AMCU_EXTRA_1') String? get amcuExtra1;@JsonKey(name: 'AMCU_EXTRA_2') String? get amcuExtra2;@JsonKey(name: 'AMCU_EXTRA_3') String? get amcuExtra3;@JsonKey(name: 'IsWeighing') String? get isWeighing;@JsonKey(name: 'Weighing_BrandName') String? get weighingBrandName;@JsonKey(name: 'Weighing_SerailNo') String? get weighingSerialNo;@JsonKey(name: 'Weighing_FILE_INFO') String? get weighingFileInfo;@JsonKey(name: 'Weighing_FILE_LATITUDE') String? get weighingFileLatitude;@JsonKey(name: 'Weighing_FILE_LONGITUDE') String? get weighingFileLongitude;@JsonKey(name: 'Weighing_EXTRA_1') String? get weighingExtra1;@JsonKey(name: 'Weighing_EXTRA_2') String? get weighingExtra2;@JsonKey(name: 'Weighing_EXTRA_3') String? get weighingExtra3;@JsonKey(name: 'Result') String? get result;
/// Create a copy of DcsProfileDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsProfileDetailCopyWith<DcsProfileDetail> get copyWith => _$DcsProfileDetailCopyWithImpl<DcsProfileDetail>(this as DcsProfileDetail, _$identity);

  /// Serializes this DcsProfileDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsProfileDetail&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.vendorName, vendorName) || other.vendorName == vendorName)&&(identical(other.mcc, mcc) || other.mcc == mcc)&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.phone1, phone1) || other.phone1 == phone1)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.zoneCode, zoneCode) || other.zoneCode == zoneCode)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.isOwnBmc, isOwnBmc) || other.isOwnBmc == isOwnBmc)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.branchName, branchName) || other.branchName == branchName)&&(identical(other.accountNo, accountNo) || other.accountNo == accountNo)&&(identical(other.bankBranch2, bankBranch2) || other.bankBranch2 == bankBranch2)&&(identical(other.accNo2, accNo2) || other.accNo2 == accNo2)&&(identical(other.pan, pan) || other.pan == pan)&&(identical(other.supervisorOrRpName, supervisorOrRpName) || other.supervisorOrRpName == supervisorOrRpName)&&(identical(other.revenueVillageName, revenueVillageName) || other.revenueVillageName == revenueVillageName)&&(identical(other.gramPanchayatName, gramPanchayatName) || other.gramPanchayatName == gramPanchayatName)&&(identical(other.vidhanSabhaName, vidhanSabhaName) || other.vidhanSabhaName == vidhanSabhaName)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.fileInfo, fileInfo) || other.fileInfo == fileInfo)&&(identical(other.isAmcu, isAmcu) || other.isAmcu == isAmcu)&&(identical(other.amcuBrandName, amcuBrandName) || other.amcuBrandName == amcuBrandName)&&(identical(other.amcuSerialNo, amcuSerialNo) || other.amcuSerialNo == amcuSerialNo)&&(identical(other.amcuFileInfo, amcuFileInfo) || other.amcuFileInfo == amcuFileInfo)&&(identical(other.amcuFileLatitude, amcuFileLatitude) || other.amcuFileLatitude == amcuFileLatitude)&&(identical(other.amcuFileLongitude, amcuFileLongitude) || other.amcuFileLongitude == amcuFileLongitude)&&(identical(other.amcuExtra1, amcuExtra1) || other.amcuExtra1 == amcuExtra1)&&(identical(other.amcuExtra2, amcuExtra2) || other.amcuExtra2 == amcuExtra2)&&(identical(other.amcuExtra3, amcuExtra3) || other.amcuExtra3 == amcuExtra3)&&(identical(other.isWeighing, isWeighing) || other.isWeighing == isWeighing)&&(identical(other.weighingBrandName, weighingBrandName) || other.weighingBrandName == weighingBrandName)&&(identical(other.weighingSerialNo, weighingSerialNo) || other.weighingSerialNo == weighingSerialNo)&&(identical(other.weighingFileInfo, weighingFileInfo) || other.weighingFileInfo == weighingFileInfo)&&(identical(other.weighingFileLatitude, weighingFileLatitude) || other.weighingFileLatitude == weighingFileLatitude)&&(identical(other.weighingFileLongitude, weighingFileLongitude) || other.weighingFileLongitude == weighingFileLongitude)&&(identical(other.weighingExtra1, weighingExtra1) || other.weighingExtra1 == weighingExtra1)&&(identical(other.weighingExtra2, weighingExtra2) || other.weighingExtra2 == weighingExtra2)&&(identical(other.weighingExtra3, weighingExtra3) || other.weighingExtra3 == weighingExtra3)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,vlcCode,vlcCodeUploader,vlcName,vendorName,mcc,mccName,phone1,gender,zoneCode,zoneName,isOwnBmc,bankName,branchName,accountNo,bankBranch2,accNo2,pan,supervisorOrRpName,revenueVillageName,gramPanchayatName,vidhanSabhaName,latitude,longitude,fileInfo,isAmcu,amcuBrandName,amcuSerialNo,amcuFileInfo,amcuFileLatitude,amcuFileLongitude,amcuExtra1,amcuExtra2,amcuExtra3,isWeighing,weighingBrandName,weighingSerialNo,weighingFileInfo,weighingFileLatitude,weighingFileLongitude,weighingExtra1,weighingExtra2,weighingExtra3,result]);

@override
String toString() {
  return 'DcsProfileDetail(vlcCode: $vlcCode, vlcCodeUploader: $vlcCodeUploader, vlcName: $vlcName, vendorName: $vendorName, mcc: $mcc, mccName: $mccName, phone1: $phone1, gender: $gender, zoneCode: $zoneCode, zoneName: $zoneName, isOwnBmc: $isOwnBmc, bankName: $bankName, branchName: $branchName, accountNo: $accountNo, bankBranch2: $bankBranch2, accNo2: $accNo2, pan: $pan, supervisorOrRpName: $supervisorOrRpName, revenueVillageName: $revenueVillageName, gramPanchayatName: $gramPanchayatName, vidhanSabhaName: $vidhanSabhaName, latitude: $latitude, longitude: $longitude, fileInfo: $fileInfo, isAmcu: $isAmcu, amcuBrandName: $amcuBrandName, amcuSerialNo: $amcuSerialNo, amcuFileInfo: $amcuFileInfo, amcuFileLatitude: $amcuFileLatitude, amcuFileLongitude: $amcuFileLongitude, amcuExtra1: $amcuExtra1, amcuExtra2: $amcuExtra2, amcuExtra3: $amcuExtra3, isWeighing: $isWeighing, weighingBrandName: $weighingBrandName, weighingSerialNo: $weighingSerialNo, weighingFileInfo: $weighingFileInfo, weighingFileLatitude: $weighingFileLatitude, weighingFileLongitude: $weighingFileLongitude, weighingExtra1: $weighingExtra1, weighingExtra2: $weighingExtra2, weighingExtra3: $weighingExtra3, result: $result)';
}


}

/// @nodoc
abstract mixin class $DcsProfileDetailCopyWith<$Res>  {
  factory $DcsProfileDetailCopyWith(DcsProfileDetail value, $Res Function(DcsProfileDetail) _then) = _$DcsProfileDetailCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Vendor_Name') String? vendorName,@JsonKey(name: 'MCC') String? mcc,@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'Phone1') String? phone1,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Zone_Code') String? zoneCode,@JsonKey(name: 'Zone_Name') String? zoneName,@JsonKey(name: 'isOwnBMC') String? isOwnBmc,@JsonKey(name: 'Bank_Name') String? bankName,@JsonKey(name: 'Branch_Name') String? branchName,@JsonKey(name: 'Account_No') String? accountNo,@JsonKey(name: 'BankBranch2') String? bankBranch2,@JsonKey(name: 'AccNo2') String? accNo2,@JsonKey(name: 'PAN') String? pan,@JsonKey(name: 'SupervisorOrRPName') String? supervisorOrRpName,@JsonKey(name: 'REVENUE_VILLAGE_NAME') String? revenueVillageName,@JsonKey(name: 'GRAMPANCHAYAT_Name') String? gramPanchayatName,@JsonKey(name: 'VIDHAN_SABHA_NAME') String? vidhanSabhaName,@JsonKey(name: 'Latitude') String? latitude,@JsonKey(name: 'Longitude') String? longitude,@JsonKey(name: 'File_Info') String? fileInfo,@JsonKey(name: 'IsAMCU') String? isAmcu,@JsonKey(name: 'BrandName') String? amcuBrandName,@JsonKey(name: 'SerailNo') String? amcuSerialNo,@JsonKey(name: 'AMCU_FILE_INFO') String? amcuFileInfo,@JsonKey(name: 'AMCU_FILE_LATITUDE') String? amcuFileLatitude,@JsonKey(name: 'AMCU_FILE_LONGITUDE') String? amcuFileLongitude,@JsonKey(name: 'AMCU_EXTRA_1') String? amcuExtra1,@JsonKey(name: 'AMCU_EXTRA_2') String? amcuExtra2,@JsonKey(name: 'AMCU_EXTRA_3') String? amcuExtra3,@JsonKey(name: 'IsWeighing') String? isWeighing,@JsonKey(name: 'Weighing_BrandName') String? weighingBrandName,@JsonKey(name: 'Weighing_SerailNo') String? weighingSerialNo,@JsonKey(name: 'Weighing_FILE_INFO') String? weighingFileInfo,@JsonKey(name: 'Weighing_FILE_LATITUDE') String? weighingFileLatitude,@JsonKey(name: 'Weighing_FILE_LONGITUDE') String? weighingFileLongitude,@JsonKey(name: 'Weighing_EXTRA_1') String? weighingExtra1,@JsonKey(name: 'Weighing_EXTRA_2') String? weighingExtra2,@JsonKey(name: 'Weighing_EXTRA_3') String? weighingExtra3,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$DcsProfileDetailCopyWithImpl<$Res>
    implements $DcsProfileDetailCopyWith<$Res> {
  _$DcsProfileDetailCopyWithImpl(this._self, this._then);

  final DcsProfileDetail _self;
  final $Res Function(DcsProfileDetail) _then;

/// Create a copy of DcsProfileDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vlcCode = freezed,Object? vlcCodeUploader = freezed,Object? vlcName = freezed,Object? vendorName = freezed,Object? mcc = freezed,Object? mccName = freezed,Object? phone1 = freezed,Object? gender = freezed,Object? zoneCode = freezed,Object? zoneName = freezed,Object? isOwnBmc = freezed,Object? bankName = freezed,Object? branchName = freezed,Object? accountNo = freezed,Object? bankBranch2 = freezed,Object? accNo2 = freezed,Object? pan = freezed,Object? supervisorOrRpName = freezed,Object? revenueVillageName = freezed,Object? gramPanchayatName = freezed,Object? vidhanSabhaName = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? fileInfo = freezed,Object? isAmcu = freezed,Object? amcuBrandName = freezed,Object? amcuSerialNo = freezed,Object? amcuFileInfo = freezed,Object? amcuFileLatitude = freezed,Object? amcuFileLongitude = freezed,Object? amcuExtra1 = freezed,Object? amcuExtra2 = freezed,Object? amcuExtra3 = freezed,Object? isWeighing = freezed,Object? weighingBrandName = freezed,Object? weighingSerialNo = freezed,Object? weighingFileInfo = freezed,Object? weighingFileLatitude = freezed,Object? weighingFileLongitude = freezed,Object? weighingExtra1 = freezed,Object? weighingExtra2 = freezed,Object? weighingExtra3 = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,vendorName: freezed == vendorName ? _self.vendorName : vendorName // ignore: cast_nullable_to_non_nullable
as String?,mcc: freezed == mcc ? _self.mcc : mcc // ignore: cast_nullable_to_non_nullable
as String?,mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,phone1: freezed == phone1 ? _self.phone1 : phone1 // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,zoneCode: freezed == zoneCode ? _self.zoneCode : zoneCode // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,isOwnBmc: freezed == isOwnBmc ? _self.isOwnBmc : isOwnBmc // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,branchName: freezed == branchName ? _self.branchName : branchName // ignore: cast_nullable_to_non_nullable
as String?,accountNo: freezed == accountNo ? _self.accountNo : accountNo // ignore: cast_nullable_to_non_nullable
as String?,bankBranch2: freezed == bankBranch2 ? _self.bankBranch2 : bankBranch2 // ignore: cast_nullable_to_non_nullable
as String?,accNo2: freezed == accNo2 ? _self.accNo2 : accNo2 // ignore: cast_nullable_to_non_nullable
as String?,pan: freezed == pan ? _self.pan : pan // ignore: cast_nullable_to_non_nullable
as String?,supervisorOrRpName: freezed == supervisorOrRpName ? _self.supervisorOrRpName : supervisorOrRpName // ignore: cast_nullable_to_non_nullable
as String?,revenueVillageName: freezed == revenueVillageName ? _self.revenueVillageName : revenueVillageName // ignore: cast_nullable_to_non_nullable
as String?,gramPanchayatName: freezed == gramPanchayatName ? _self.gramPanchayatName : gramPanchayatName // ignore: cast_nullable_to_non_nullable
as String?,vidhanSabhaName: freezed == vidhanSabhaName ? _self.vidhanSabhaName : vidhanSabhaName // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String?,fileInfo: freezed == fileInfo ? _self.fileInfo : fileInfo // ignore: cast_nullable_to_non_nullable
as String?,isAmcu: freezed == isAmcu ? _self.isAmcu : isAmcu // ignore: cast_nullable_to_non_nullable
as String?,amcuBrandName: freezed == amcuBrandName ? _self.amcuBrandName : amcuBrandName // ignore: cast_nullable_to_non_nullable
as String?,amcuSerialNo: freezed == amcuSerialNo ? _self.amcuSerialNo : amcuSerialNo // ignore: cast_nullable_to_non_nullable
as String?,amcuFileInfo: freezed == amcuFileInfo ? _self.amcuFileInfo : amcuFileInfo // ignore: cast_nullable_to_non_nullable
as String?,amcuFileLatitude: freezed == amcuFileLatitude ? _self.amcuFileLatitude : amcuFileLatitude // ignore: cast_nullable_to_non_nullable
as String?,amcuFileLongitude: freezed == amcuFileLongitude ? _self.amcuFileLongitude : amcuFileLongitude // ignore: cast_nullable_to_non_nullable
as String?,amcuExtra1: freezed == amcuExtra1 ? _self.amcuExtra1 : amcuExtra1 // ignore: cast_nullable_to_non_nullable
as String?,amcuExtra2: freezed == amcuExtra2 ? _self.amcuExtra2 : amcuExtra2 // ignore: cast_nullable_to_non_nullable
as String?,amcuExtra3: freezed == amcuExtra3 ? _self.amcuExtra3 : amcuExtra3 // ignore: cast_nullable_to_non_nullable
as String?,isWeighing: freezed == isWeighing ? _self.isWeighing : isWeighing // ignore: cast_nullable_to_non_nullable
as String?,weighingBrandName: freezed == weighingBrandName ? _self.weighingBrandName : weighingBrandName // ignore: cast_nullable_to_non_nullable
as String?,weighingSerialNo: freezed == weighingSerialNo ? _self.weighingSerialNo : weighingSerialNo // ignore: cast_nullable_to_non_nullable
as String?,weighingFileInfo: freezed == weighingFileInfo ? _self.weighingFileInfo : weighingFileInfo // ignore: cast_nullable_to_non_nullable
as String?,weighingFileLatitude: freezed == weighingFileLatitude ? _self.weighingFileLatitude : weighingFileLatitude // ignore: cast_nullable_to_non_nullable
as String?,weighingFileLongitude: freezed == weighingFileLongitude ? _self.weighingFileLongitude : weighingFileLongitude // ignore: cast_nullable_to_non_nullable
as String?,weighingExtra1: freezed == weighingExtra1 ? _self.weighingExtra1 : weighingExtra1 // ignore: cast_nullable_to_non_nullable
as String?,weighingExtra2: freezed == weighingExtra2 ? _self.weighingExtra2 : weighingExtra2 // ignore: cast_nullable_to_non_nullable
as String?,weighingExtra3: freezed == weighingExtra3 ? _self.weighingExtra3 : weighingExtra3 // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsProfileDetail].
extension DcsProfileDetailPatterns on DcsProfileDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsProfileDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsProfileDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsProfileDetail value)  $default,){
final _that = this;
switch (_that) {
case _DcsProfileDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsProfileDetail value)?  $default,){
final _that = this;
switch (_that) {
case _DcsProfileDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Vendor_Name')  String? vendorName, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Phone1')  String? phone1, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Zone_Code')  String? zoneCode, @JsonKey(name: 'Zone_Name')  String? zoneName, @JsonKey(name: 'isOwnBMC')  String? isOwnBmc, @JsonKey(name: 'Bank_Name')  String? bankName, @JsonKey(name: 'Branch_Name')  String? branchName, @JsonKey(name: 'Account_No')  String? accountNo, @JsonKey(name: 'BankBranch2')  String? bankBranch2, @JsonKey(name: 'AccNo2')  String? accNo2, @JsonKey(name: 'PAN')  String? pan, @JsonKey(name: 'SupervisorOrRPName')  String? supervisorOrRpName, @JsonKey(name: 'REVENUE_VILLAGE_NAME')  String? revenueVillageName, @JsonKey(name: 'GRAMPANCHAYAT_Name')  String? gramPanchayatName, @JsonKey(name: 'VIDHAN_SABHA_NAME')  String? vidhanSabhaName, @JsonKey(name: 'Latitude')  String? latitude, @JsonKey(name: 'Longitude')  String? longitude, @JsonKey(name: 'File_Info')  String? fileInfo, @JsonKey(name: 'IsAMCU')  String? isAmcu, @JsonKey(name: 'BrandName')  String? amcuBrandName, @JsonKey(name: 'SerailNo')  String? amcuSerialNo, @JsonKey(name: 'AMCU_FILE_INFO')  String? amcuFileInfo, @JsonKey(name: 'AMCU_FILE_LATITUDE')  String? amcuFileLatitude, @JsonKey(name: 'AMCU_FILE_LONGITUDE')  String? amcuFileLongitude, @JsonKey(name: 'AMCU_EXTRA_1')  String? amcuExtra1, @JsonKey(name: 'AMCU_EXTRA_2')  String? amcuExtra2, @JsonKey(name: 'AMCU_EXTRA_3')  String? amcuExtra3, @JsonKey(name: 'IsWeighing')  String? isWeighing, @JsonKey(name: 'Weighing_BrandName')  String? weighingBrandName, @JsonKey(name: 'Weighing_SerailNo')  String? weighingSerialNo, @JsonKey(name: 'Weighing_FILE_INFO')  String? weighingFileInfo, @JsonKey(name: 'Weighing_FILE_LATITUDE')  String? weighingFileLatitude, @JsonKey(name: 'Weighing_FILE_LONGITUDE')  String? weighingFileLongitude, @JsonKey(name: 'Weighing_EXTRA_1')  String? weighingExtra1, @JsonKey(name: 'Weighing_EXTRA_2')  String? weighingExtra2, @JsonKey(name: 'Weighing_EXTRA_3')  String? weighingExtra3, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsProfileDetail() when $default != null:
return $default(_that.vlcCode,_that.vlcCodeUploader,_that.vlcName,_that.vendorName,_that.mcc,_that.mccName,_that.phone1,_that.gender,_that.zoneCode,_that.zoneName,_that.isOwnBmc,_that.bankName,_that.branchName,_that.accountNo,_that.bankBranch2,_that.accNo2,_that.pan,_that.supervisorOrRpName,_that.revenueVillageName,_that.gramPanchayatName,_that.vidhanSabhaName,_that.latitude,_that.longitude,_that.fileInfo,_that.isAmcu,_that.amcuBrandName,_that.amcuSerialNo,_that.amcuFileInfo,_that.amcuFileLatitude,_that.amcuFileLongitude,_that.amcuExtra1,_that.amcuExtra2,_that.amcuExtra3,_that.isWeighing,_that.weighingBrandName,_that.weighingSerialNo,_that.weighingFileInfo,_that.weighingFileLatitude,_that.weighingFileLongitude,_that.weighingExtra1,_that.weighingExtra2,_that.weighingExtra3,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Vendor_Name')  String? vendorName, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Phone1')  String? phone1, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Zone_Code')  String? zoneCode, @JsonKey(name: 'Zone_Name')  String? zoneName, @JsonKey(name: 'isOwnBMC')  String? isOwnBmc, @JsonKey(name: 'Bank_Name')  String? bankName, @JsonKey(name: 'Branch_Name')  String? branchName, @JsonKey(name: 'Account_No')  String? accountNo, @JsonKey(name: 'BankBranch2')  String? bankBranch2, @JsonKey(name: 'AccNo2')  String? accNo2, @JsonKey(name: 'PAN')  String? pan, @JsonKey(name: 'SupervisorOrRPName')  String? supervisorOrRpName, @JsonKey(name: 'REVENUE_VILLAGE_NAME')  String? revenueVillageName, @JsonKey(name: 'GRAMPANCHAYAT_Name')  String? gramPanchayatName, @JsonKey(name: 'VIDHAN_SABHA_NAME')  String? vidhanSabhaName, @JsonKey(name: 'Latitude')  String? latitude, @JsonKey(name: 'Longitude')  String? longitude, @JsonKey(name: 'File_Info')  String? fileInfo, @JsonKey(name: 'IsAMCU')  String? isAmcu, @JsonKey(name: 'BrandName')  String? amcuBrandName, @JsonKey(name: 'SerailNo')  String? amcuSerialNo, @JsonKey(name: 'AMCU_FILE_INFO')  String? amcuFileInfo, @JsonKey(name: 'AMCU_FILE_LATITUDE')  String? amcuFileLatitude, @JsonKey(name: 'AMCU_FILE_LONGITUDE')  String? amcuFileLongitude, @JsonKey(name: 'AMCU_EXTRA_1')  String? amcuExtra1, @JsonKey(name: 'AMCU_EXTRA_2')  String? amcuExtra2, @JsonKey(name: 'AMCU_EXTRA_3')  String? amcuExtra3, @JsonKey(name: 'IsWeighing')  String? isWeighing, @JsonKey(name: 'Weighing_BrandName')  String? weighingBrandName, @JsonKey(name: 'Weighing_SerailNo')  String? weighingSerialNo, @JsonKey(name: 'Weighing_FILE_INFO')  String? weighingFileInfo, @JsonKey(name: 'Weighing_FILE_LATITUDE')  String? weighingFileLatitude, @JsonKey(name: 'Weighing_FILE_LONGITUDE')  String? weighingFileLongitude, @JsonKey(name: 'Weighing_EXTRA_1')  String? weighingExtra1, @JsonKey(name: 'Weighing_EXTRA_2')  String? weighingExtra2, @JsonKey(name: 'Weighing_EXTRA_3')  String? weighingExtra3, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _DcsProfileDetail():
return $default(_that.vlcCode,_that.vlcCodeUploader,_that.vlcName,_that.vendorName,_that.mcc,_that.mccName,_that.phone1,_that.gender,_that.zoneCode,_that.zoneName,_that.isOwnBmc,_that.bankName,_that.branchName,_that.accountNo,_that.bankBranch2,_that.accNo2,_that.pan,_that.supervisorOrRpName,_that.revenueVillageName,_that.gramPanchayatName,_that.vidhanSabhaName,_that.latitude,_that.longitude,_that.fileInfo,_that.isAmcu,_that.amcuBrandName,_that.amcuSerialNo,_that.amcuFileInfo,_that.amcuFileLatitude,_that.amcuFileLongitude,_that.amcuExtra1,_that.amcuExtra2,_that.amcuExtra3,_that.isWeighing,_that.weighingBrandName,_that.weighingSerialNo,_that.weighingFileInfo,_that.weighingFileLatitude,_that.weighingFileLongitude,_that.weighingExtra1,_that.weighingExtra2,_that.weighingExtra3,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Vendor_Name')  String? vendorName, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Phone1')  String? phone1, @JsonKey(name: 'Gender')  String? gender, @JsonKey(name: 'Zone_Code')  String? zoneCode, @JsonKey(name: 'Zone_Name')  String? zoneName, @JsonKey(name: 'isOwnBMC')  String? isOwnBmc, @JsonKey(name: 'Bank_Name')  String? bankName, @JsonKey(name: 'Branch_Name')  String? branchName, @JsonKey(name: 'Account_No')  String? accountNo, @JsonKey(name: 'BankBranch2')  String? bankBranch2, @JsonKey(name: 'AccNo2')  String? accNo2, @JsonKey(name: 'PAN')  String? pan, @JsonKey(name: 'SupervisorOrRPName')  String? supervisorOrRpName, @JsonKey(name: 'REVENUE_VILLAGE_NAME')  String? revenueVillageName, @JsonKey(name: 'GRAMPANCHAYAT_Name')  String? gramPanchayatName, @JsonKey(name: 'VIDHAN_SABHA_NAME')  String? vidhanSabhaName, @JsonKey(name: 'Latitude')  String? latitude, @JsonKey(name: 'Longitude')  String? longitude, @JsonKey(name: 'File_Info')  String? fileInfo, @JsonKey(name: 'IsAMCU')  String? isAmcu, @JsonKey(name: 'BrandName')  String? amcuBrandName, @JsonKey(name: 'SerailNo')  String? amcuSerialNo, @JsonKey(name: 'AMCU_FILE_INFO')  String? amcuFileInfo, @JsonKey(name: 'AMCU_FILE_LATITUDE')  String? amcuFileLatitude, @JsonKey(name: 'AMCU_FILE_LONGITUDE')  String? amcuFileLongitude, @JsonKey(name: 'AMCU_EXTRA_1')  String? amcuExtra1, @JsonKey(name: 'AMCU_EXTRA_2')  String? amcuExtra2, @JsonKey(name: 'AMCU_EXTRA_3')  String? amcuExtra3, @JsonKey(name: 'IsWeighing')  String? isWeighing, @JsonKey(name: 'Weighing_BrandName')  String? weighingBrandName, @JsonKey(name: 'Weighing_SerailNo')  String? weighingSerialNo, @JsonKey(name: 'Weighing_FILE_INFO')  String? weighingFileInfo, @JsonKey(name: 'Weighing_FILE_LATITUDE')  String? weighingFileLatitude, @JsonKey(name: 'Weighing_FILE_LONGITUDE')  String? weighingFileLongitude, @JsonKey(name: 'Weighing_EXTRA_1')  String? weighingExtra1, @JsonKey(name: 'Weighing_EXTRA_2')  String? weighingExtra2, @JsonKey(name: 'Weighing_EXTRA_3')  String? weighingExtra3, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _DcsProfileDetail() when $default != null:
return $default(_that.vlcCode,_that.vlcCodeUploader,_that.vlcName,_that.vendorName,_that.mcc,_that.mccName,_that.phone1,_that.gender,_that.zoneCode,_that.zoneName,_that.isOwnBmc,_that.bankName,_that.branchName,_that.accountNo,_that.bankBranch2,_that.accNo2,_that.pan,_that.supervisorOrRpName,_that.revenueVillageName,_that.gramPanchayatName,_that.vidhanSabhaName,_that.latitude,_that.longitude,_that.fileInfo,_that.isAmcu,_that.amcuBrandName,_that.amcuSerialNo,_that.amcuFileInfo,_that.amcuFileLatitude,_that.amcuFileLongitude,_that.amcuExtra1,_that.amcuExtra2,_that.amcuExtra3,_that.isWeighing,_that.weighingBrandName,_that.weighingSerialNo,_that.weighingFileInfo,_that.weighingFileLatitude,_that.weighingFileLongitude,_that.weighingExtra1,_that.weighingExtra2,_that.weighingExtra3,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsProfileDetail implements DcsProfileDetail {
  const _DcsProfileDetail({@JsonKey(name: 'VLC_Code') this.vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader') this.vlcCodeUploader, @JsonKey(name: 'VLC_Name') this.vlcName, @JsonKey(name: 'Vendor_Name') this.vendorName, @JsonKey(name: 'MCC') this.mcc, @JsonKey(name: 'MCC_NAME') this.mccName, @JsonKey(name: 'Phone1') this.phone1, @JsonKey(name: 'Gender') this.gender, @JsonKey(name: 'Zone_Code') this.zoneCode, @JsonKey(name: 'Zone_Name') this.zoneName, @JsonKey(name: 'isOwnBMC') this.isOwnBmc, @JsonKey(name: 'Bank_Name') this.bankName, @JsonKey(name: 'Branch_Name') this.branchName, @JsonKey(name: 'Account_No') this.accountNo, @JsonKey(name: 'BankBranch2') this.bankBranch2, @JsonKey(name: 'AccNo2') this.accNo2, @JsonKey(name: 'PAN') this.pan, @JsonKey(name: 'SupervisorOrRPName') this.supervisorOrRpName, @JsonKey(name: 'REVENUE_VILLAGE_NAME') this.revenueVillageName, @JsonKey(name: 'GRAMPANCHAYAT_Name') this.gramPanchayatName, @JsonKey(name: 'VIDHAN_SABHA_NAME') this.vidhanSabhaName, @JsonKey(name: 'Latitude') this.latitude, @JsonKey(name: 'Longitude') this.longitude, @JsonKey(name: 'File_Info') this.fileInfo, @JsonKey(name: 'IsAMCU') this.isAmcu, @JsonKey(name: 'BrandName') this.amcuBrandName, @JsonKey(name: 'SerailNo') this.amcuSerialNo, @JsonKey(name: 'AMCU_FILE_INFO') this.amcuFileInfo, @JsonKey(name: 'AMCU_FILE_LATITUDE') this.amcuFileLatitude, @JsonKey(name: 'AMCU_FILE_LONGITUDE') this.amcuFileLongitude, @JsonKey(name: 'AMCU_EXTRA_1') this.amcuExtra1, @JsonKey(name: 'AMCU_EXTRA_2') this.amcuExtra2, @JsonKey(name: 'AMCU_EXTRA_3') this.amcuExtra3, @JsonKey(name: 'IsWeighing') this.isWeighing, @JsonKey(name: 'Weighing_BrandName') this.weighingBrandName, @JsonKey(name: 'Weighing_SerailNo') this.weighingSerialNo, @JsonKey(name: 'Weighing_FILE_INFO') this.weighingFileInfo, @JsonKey(name: 'Weighing_FILE_LATITUDE') this.weighingFileLatitude, @JsonKey(name: 'Weighing_FILE_LONGITUDE') this.weighingFileLongitude, @JsonKey(name: 'Weighing_EXTRA_1') this.weighingExtra1, @JsonKey(name: 'Weighing_EXTRA_2') this.weighingExtra2, @JsonKey(name: 'Weighing_EXTRA_3') this.weighingExtra3, @JsonKey(name: 'Result') this.result});
  factory _DcsProfileDetail.fromJson(Map<String, dynamic> json) => _$DcsProfileDetailFromJson(json);

@override@JsonKey(name: 'VLC_Code') final  String? vlcCode;
@override@JsonKey(name: 'VLC_Code_VLC_Uploader') final  String? vlcCodeUploader;
@override@JsonKey(name: 'VLC_Name') final  String? vlcName;
@override@JsonKey(name: 'Vendor_Name') final  String? vendorName;
@override@JsonKey(name: 'MCC') final  String? mcc;
@override@JsonKey(name: 'MCC_NAME') final  String? mccName;
@override@JsonKey(name: 'Phone1') final  String? phone1;
@override@JsonKey(name: 'Gender') final  String? gender;
@override@JsonKey(name: 'Zone_Code') final  String? zoneCode;
@override@JsonKey(name: 'Zone_Name') final  String? zoneName;
@override@JsonKey(name: 'isOwnBMC') final  String? isOwnBmc;
@override@JsonKey(name: 'Bank_Name') final  String? bankName;
@override@JsonKey(name: 'Branch_Name') final  String? branchName;
@override@JsonKey(name: 'Account_No') final  String? accountNo;
@override@JsonKey(name: 'BankBranch2') final  String? bankBranch2;
@override@JsonKey(name: 'AccNo2') final  String? accNo2;
@override@JsonKey(name: 'PAN') final  String? pan;
@override@JsonKey(name: 'SupervisorOrRPName') final  String? supervisorOrRpName;
@override@JsonKey(name: 'REVENUE_VILLAGE_NAME') final  String? revenueVillageName;
@override@JsonKey(name: 'GRAMPANCHAYAT_Name') final  String? gramPanchayatName;
@override@JsonKey(name: 'VIDHAN_SABHA_NAME') final  String? vidhanSabhaName;
@override@JsonKey(name: 'Latitude') final  String? latitude;
@override@JsonKey(name: 'Longitude') final  String? longitude;
@override@JsonKey(name: 'File_Info') final  String? fileInfo;
@override@JsonKey(name: 'IsAMCU') final  String? isAmcu;
@override@JsonKey(name: 'BrandName') final  String? amcuBrandName;
/// Native API typo: SerailNo
@override@JsonKey(name: 'SerailNo') final  String? amcuSerialNo;
@override@JsonKey(name: 'AMCU_FILE_INFO') final  String? amcuFileInfo;
@override@JsonKey(name: 'AMCU_FILE_LATITUDE') final  String? amcuFileLatitude;
@override@JsonKey(name: 'AMCU_FILE_LONGITUDE') final  String? amcuFileLongitude;
@override@JsonKey(name: 'AMCU_EXTRA_1') final  String? amcuExtra1;
@override@JsonKey(name: 'AMCU_EXTRA_2') final  String? amcuExtra2;
@override@JsonKey(name: 'AMCU_EXTRA_3') final  String? amcuExtra3;
@override@JsonKey(name: 'IsWeighing') final  String? isWeighing;
@override@JsonKey(name: 'Weighing_BrandName') final  String? weighingBrandName;
@override@JsonKey(name: 'Weighing_SerailNo') final  String? weighingSerialNo;
@override@JsonKey(name: 'Weighing_FILE_INFO') final  String? weighingFileInfo;
@override@JsonKey(name: 'Weighing_FILE_LATITUDE') final  String? weighingFileLatitude;
@override@JsonKey(name: 'Weighing_FILE_LONGITUDE') final  String? weighingFileLongitude;
@override@JsonKey(name: 'Weighing_EXTRA_1') final  String? weighingExtra1;
@override@JsonKey(name: 'Weighing_EXTRA_2') final  String? weighingExtra2;
@override@JsonKey(name: 'Weighing_EXTRA_3') final  String? weighingExtra3;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of DcsProfileDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsProfileDetailCopyWith<_DcsProfileDetail> get copyWith => __$DcsProfileDetailCopyWithImpl<_DcsProfileDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsProfileDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsProfileDetail&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.vendorName, vendorName) || other.vendorName == vendorName)&&(identical(other.mcc, mcc) || other.mcc == mcc)&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.phone1, phone1) || other.phone1 == phone1)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.zoneCode, zoneCode) || other.zoneCode == zoneCode)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.isOwnBmc, isOwnBmc) || other.isOwnBmc == isOwnBmc)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.branchName, branchName) || other.branchName == branchName)&&(identical(other.accountNo, accountNo) || other.accountNo == accountNo)&&(identical(other.bankBranch2, bankBranch2) || other.bankBranch2 == bankBranch2)&&(identical(other.accNo2, accNo2) || other.accNo2 == accNo2)&&(identical(other.pan, pan) || other.pan == pan)&&(identical(other.supervisorOrRpName, supervisorOrRpName) || other.supervisorOrRpName == supervisorOrRpName)&&(identical(other.revenueVillageName, revenueVillageName) || other.revenueVillageName == revenueVillageName)&&(identical(other.gramPanchayatName, gramPanchayatName) || other.gramPanchayatName == gramPanchayatName)&&(identical(other.vidhanSabhaName, vidhanSabhaName) || other.vidhanSabhaName == vidhanSabhaName)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.fileInfo, fileInfo) || other.fileInfo == fileInfo)&&(identical(other.isAmcu, isAmcu) || other.isAmcu == isAmcu)&&(identical(other.amcuBrandName, amcuBrandName) || other.amcuBrandName == amcuBrandName)&&(identical(other.amcuSerialNo, amcuSerialNo) || other.amcuSerialNo == amcuSerialNo)&&(identical(other.amcuFileInfo, amcuFileInfo) || other.amcuFileInfo == amcuFileInfo)&&(identical(other.amcuFileLatitude, amcuFileLatitude) || other.amcuFileLatitude == amcuFileLatitude)&&(identical(other.amcuFileLongitude, amcuFileLongitude) || other.amcuFileLongitude == amcuFileLongitude)&&(identical(other.amcuExtra1, amcuExtra1) || other.amcuExtra1 == amcuExtra1)&&(identical(other.amcuExtra2, amcuExtra2) || other.amcuExtra2 == amcuExtra2)&&(identical(other.amcuExtra3, amcuExtra3) || other.amcuExtra3 == amcuExtra3)&&(identical(other.isWeighing, isWeighing) || other.isWeighing == isWeighing)&&(identical(other.weighingBrandName, weighingBrandName) || other.weighingBrandName == weighingBrandName)&&(identical(other.weighingSerialNo, weighingSerialNo) || other.weighingSerialNo == weighingSerialNo)&&(identical(other.weighingFileInfo, weighingFileInfo) || other.weighingFileInfo == weighingFileInfo)&&(identical(other.weighingFileLatitude, weighingFileLatitude) || other.weighingFileLatitude == weighingFileLatitude)&&(identical(other.weighingFileLongitude, weighingFileLongitude) || other.weighingFileLongitude == weighingFileLongitude)&&(identical(other.weighingExtra1, weighingExtra1) || other.weighingExtra1 == weighingExtra1)&&(identical(other.weighingExtra2, weighingExtra2) || other.weighingExtra2 == weighingExtra2)&&(identical(other.weighingExtra3, weighingExtra3) || other.weighingExtra3 == weighingExtra3)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,vlcCode,vlcCodeUploader,vlcName,vendorName,mcc,mccName,phone1,gender,zoneCode,zoneName,isOwnBmc,bankName,branchName,accountNo,bankBranch2,accNo2,pan,supervisorOrRpName,revenueVillageName,gramPanchayatName,vidhanSabhaName,latitude,longitude,fileInfo,isAmcu,amcuBrandName,amcuSerialNo,amcuFileInfo,amcuFileLatitude,amcuFileLongitude,amcuExtra1,amcuExtra2,amcuExtra3,isWeighing,weighingBrandName,weighingSerialNo,weighingFileInfo,weighingFileLatitude,weighingFileLongitude,weighingExtra1,weighingExtra2,weighingExtra3,result]);

@override
String toString() {
  return 'DcsProfileDetail(vlcCode: $vlcCode, vlcCodeUploader: $vlcCodeUploader, vlcName: $vlcName, vendorName: $vendorName, mcc: $mcc, mccName: $mccName, phone1: $phone1, gender: $gender, zoneCode: $zoneCode, zoneName: $zoneName, isOwnBmc: $isOwnBmc, bankName: $bankName, branchName: $branchName, accountNo: $accountNo, bankBranch2: $bankBranch2, accNo2: $accNo2, pan: $pan, supervisorOrRpName: $supervisorOrRpName, revenueVillageName: $revenueVillageName, gramPanchayatName: $gramPanchayatName, vidhanSabhaName: $vidhanSabhaName, latitude: $latitude, longitude: $longitude, fileInfo: $fileInfo, isAmcu: $isAmcu, amcuBrandName: $amcuBrandName, amcuSerialNo: $amcuSerialNo, amcuFileInfo: $amcuFileInfo, amcuFileLatitude: $amcuFileLatitude, amcuFileLongitude: $amcuFileLongitude, amcuExtra1: $amcuExtra1, amcuExtra2: $amcuExtra2, amcuExtra3: $amcuExtra3, isWeighing: $isWeighing, weighingBrandName: $weighingBrandName, weighingSerialNo: $weighingSerialNo, weighingFileInfo: $weighingFileInfo, weighingFileLatitude: $weighingFileLatitude, weighingFileLongitude: $weighingFileLongitude, weighingExtra1: $weighingExtra1, weighingExtra2: $weighingExtra2, weighingExtra3: $weighingExtra3, result: $result)';
}


}

/// @nodoc
abstract mixin class _$DcsProfileDetailCopyWith<$Res> implements $DcsProfileDetailCopyWith<$Res> {
  factory _$DcsProfileDetailCopyWith(_DcsProfileDetail value, $Res Function(_DcsProfileDetail) _then) = __$DcsProfileDetailCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Vendor_Name') String? vendorName,@JsonKey(name: 'MCC') String? mcc,@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'Phone1') String? phone1,@JsonKey(name: 'Gender') String? gender,@JsonKey(name: 'Zone_Code') String? zoneCode,@JsonKey(name: 'Zone_Name') String? zoneName,@JsonKey(name: 'isOwnBMC') String? isOwnBmc,@JsonKey(name: 'Bank_Name') String? bankName,@JsonKey(name: 'Branch_Name') String? branchName,@JsonKey(name: 'Account_No') String? accountNo,@JsonKey(name: 'BankBranch2') String? bankBranch2,@JsonKey(name: 'AccNo2') String? accNo2,@JsonKey(name: 'PAN') String? pan,@JsonKey(name: 'SupervisorOrRPName') String? supervisorOrRpName,@JsonKey(name: 'REVENUE_VILLAGE_NAME') String? revenueVillageName,@JsonKey(name: 'GRAMPANCHAYAT_Name') String? gramPanchayatName,@JsonKey(name: 'VIDHAN_SABHA_NAME') String? vidhanSabhaName,@JsonKey(name: 'Latitude') String? latitude,@JsonKey(name: 'Longitude') String? longitude,@JsonKey(name: 'File_Info') String? fileInfo,@JsonKey(name: 'IsAMCU') String? isAmcu,@JsonKey(name: 'BrandName') String? amcuBrandName,@JsonKey(name: 'SerailNo') String? amcuSerialNo,@JsonKey(name: 'AMCU_FILE_INFO') String? amcuFileInfo,@JsonKey(name: 'AMCU_FILE_LATITUDE') String? amcuFileLatitude,@JsonKey(name: 'AMCU_FILE_LONGITUDE') String? amcuFileLongitude,@JsonKey(name: 'AMCU_EXTRA_1') String? amcuExtra1,@JsonKey(name: 'AMCU_EXTRA_2') String? amcuExtra2,@JsonKey(name: 'AMCU_EXTRA_3') String? amcuExtra3,@JsonKey(name: 'IsWeighing') String? isWeighing,@JsonKey(name: 'Weighing_BrandName') String? weighingBrandName,@JsonKey(name: 'Weighing_SerailNo') String? weighingSerialNo,@JsonKey(name: 'Weighing_FILE_INFO') String? weighingFileInfo,@JsonKey(name: 'Weighing_FILE_LATITUDE') String? weighingFileLatitude,@JsonKey(name: 'Weighing_FILE_LONGITUDE') String? weighingFileLongitude,@JsonKey(name: 'Weighing_EXTRA_1') String? weighingExtra1,@JsonKey(name: 'Weighing_EXTRA_2') String? weighingExtra2,@JsonKey(name: 'Weighing_EXTRA_3') String? weighingExtra3,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$DcsProfileDetailCopyWithImpl<$Res>
    implements _$DcsProfileDetailCopyWith<$Res> {
  __$DcsProfileDetailCopyWithImpl(this._self, this._then);

  final _DcsProfileDetail _self;
  final $Res Function(_DcsProfileDetail) _then;

/// Create a copy of DcsProfileDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vlcCode = freezed,Object? vlcCodeUploader = freezed,Object? vlcName = freezed,Object? vendorName = freezed,Object? mcc = freezed,Object? mccName = freezed,Object? phone1 = freezed,Object? gender = freezed,Object? zoneCode = freezed,Object? zoneName = freezed,Object? isOwnBmc = freezed,Object? bankName = freezed,Object? branchName = freezed,Object? accountNo = freezed,Object? bankBranch2 = freezed,Object? accNo2 = freezed,Object? pan = freezed,Object? supervisorOrRpName = freezed,Object? revenueVillageName = freezed,Object? gramPanchayatName = freezed,Object? vidhanSabhaName = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? fileInfo = freezed,Object? isAmcu = freezed,Object? amcuBrandName = freezed,Object? amcuSerialNo = freezed,Object? amcuFileInfo = freezed,Object? amcuFileLatitude = freezed,Object? amcuFileLongitude = freezed,Object? amcuExtra1 = freezed,Object? amcuExtra2 = freezed,Object? amcuExtra3 = freezed,Object? isWeighing = freezed,Object? weighingBrandName = freezed,Object? weighingSerialNo = freezed,Object? weighingFileInfo = freezed,Object? weighingFileLatitude = freezed,Object? weighingFileLongitude = freezed,Object? weighingExtra1 = freezed,Object? weighingExtra2 = freezed,Object? weighingExtra3 = freezed,Object? result = freezed,}) {
  return _then(_DcsProfileDetail(
vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,vendorName: freezed == vendorName ? _self.vendorName : vendorName // ignore: cast_nullable_to_non_nullable
as String?,mcc: freezed == mcc ? _self.mcc : mcc // ignore: cast_nullable_to_non_nullable
as String?,mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,phone1: freezed == phone1 ? _self.phone1 : phone1 // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,zoneCode: freezed == zoneCode ? _self.zoneCode : zoneCode // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,isOwnBmc: freezed == isOwnBmc ? _self.isOwnBmc : isOwnBmc // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,branchName: freezed == branchName ? _self.branchName : branchName // ignore: cast_nullable_to_non_nullable
as String?,accountNo: freezed == accountNo ? _self.accountNo : accountNo // ignore: cast_nullable_to_non_nullable
as String?,bankBranch2: freezed == bankBranch2 ? _self.bankBranch2 : bankBranch2 // ignore: cast_nullable_to_non_nullable
as String?,accNo2: freezed == accNo2 ? _self.accNo2 : accNo2 // ignore: cast_nullable_to_non_nullable
as String?,pan: freezed == pan ? _self.pan : pan // ignore: cast_nullable_to_non_nullable
as String?,supervisorOrRpName: freezed == supervisorOrRpName ? _self.supervisorOrRpName : supervisorOrRpName // ignore: cast_nullable_to_non_nullable
as String?,revenueVillageName: freezed == revenueVillageName ? _self.revenueVillageName : revenueVillageName // ignore: cast_nullable_to_non_nullable
as String?,gramPanchayatName: freezed == gramPanchayatName ? _self.gramPanchayatName : gramPanchayatName // ignore: cast_nullable_to_non_nullable
as String?,vidhanSabhaName: freezed == vidhanSabhaName ? _self.vidhanSabhaName : vidhanSabhaName // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String?,fileInfo: freezed == fileInfo ? _self.fileInfo : fileInfo // ignore: cast_nullable_to_non_nullable
as String?,isAmcu: freezed == isAmcu ? _self.isAmcu : isAmcu // ignore: cast_nullable_to_non_nullable
as String?,amcuBrandName: freezed == amcuBrandName ? _self.amcuBrandName : amcuBrandName // ignore: cast_nullable_to_non_nullable
as String?,amcuSerialNo: freezed == amcuSerialNo ? _self.amcuSerialNo : amcuSerialNo // ignore: cast_nullable_to_non_nullable
as String?,amcuFileInfo: freezed == amcuFileInfo ? _self.amcuFileInfo : amcuFileInfo // ignore: cast_nullable_to_non_nullable
as String?,amcuFileLatitude: freezed == amcuFileLatitude ? _self.amcuFileLatitude : amcuFileLatitude // ignore: cast_nullable_to_non_nullable
as String?,amcuFileLongitude: freezed == amcuFileLongitude ? _self.amcuFileLongitude : amcuFileLongitude // ignore: cast_nullable_to_non_nullable
as String?,amcuExtra1: freezed == amcuExtra1 ? _self.amcuExtra1 : amcuExtra1 // ignore: cast_nullable_to_non_nullable
as String?,amcuExtra2: freezed == amcuExtra2 ? _self.amcuExtra2 : amcuExtra2 // ignore: cast_nullable_to_non_nullable
as String?,amcuExtra3: freezed == amcuExtra3 ? _self.amcuExtra3 : amcuExtra3 // ignore: cast_nullable_to_non_nullable
as String?,isWeighing: freezed == isWeighing ? _self.isWeighing : isWeighing // ignore: cast_nullable_to_non_nullable
as String?,weighingBrandName: freezed == weighingBrandName ? _self.weighingBrandName : weighingBrandName // ignore: cast_nullable_to_non_nullable
as String?,weighingSerialNo: freezed == weighingSerialNo ? _self.weighingSerialNo : weighingSerialNo // ignore: cast_nullable_to_non_nullable
as String?,weighingFileInfo: freezed == weighingFileInfo ? _self.weighingFileInfo : weighingFileInfo // ignore: cast_nullable_to_non_nullable
as String?,weighingFileLatitude: freezed == weighingFileLatitude ? _self.weighingFileLatitude : weighingFileLatitude // ignore: cast_nullable_to_non_nullable
as String?,weighingFileLongitude: freezed == weighingFileLongitude ? _self.weighingFileLongitude : weighingFileLongitude // ignore: cast_nullable_to_non_nullable
as String?,weighingExtra1: freezed == weighingExtra1 ? _self.weighingExtra1 : weighingExtra1 // ignore: cast_nullable_to_non_nullable
as String?,weighingExtra2: freezed == weighingExtra2 ? _self.weighingExtra2 : weighingExtra2 // ignore: cast_nullable_to_non_nullable
as String?,weighingExtra3: freezed == weighingExtra3 ? _self.weighingExtra3 : weighingExtra3 // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AmcuBrandListResponse {

@JsonKey(name: 'GetAMCUList') List<AmcuBrandItem>? get items;
/// Create a copy of AmcuBrandListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AmcuBrandListResponseCopyWith<AmcuBrandListResponse> get copyWith => _$AmcuBrandListResponseCopyWithImpl<AmcuBrandListResponse>(this as AmcuBrandListResponse, _$identity);

  /// Serializes this AmcuBrandListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AmcuBrandListResponse&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'AmcuBrandListResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class $AmcuBrandListResponseCopyWith<$Res>  {
  factory $AmcuBrandListResponseCopyWith(AmcuBrandListResponse value, $Res Function(AmcuBrandListResponse) _then) = _$AmcuBrandListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetAMCUList') List<AmcuBrandItem>? items
});




}
/// @nodoc
class _$AmcuBrandListResponseCopyWithImpl<$Res>
    implements $AmcuBrandListResponseCopyWith<$Res> {
  _$AmcuBrandListResponseCopyWithImpl(this._self, this._then);

  final AmcuBrandListResponse _self;
  final $Res Function(AmcuBrandListResponse) _then;

/// Create a copy of AmcuBrandListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AmcuBrandItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [AmcuBrandListResponse].
extension AmcuBrandListResponsePatterns on AmcuBrandListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AmcuBrandListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AmcuBrandListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AmcuBrandListResponse value)  $default,){
final _that = this;
switch (_that) {
case _AmcuBrandListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AmcuBrandListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AmcuBrandListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetAMCUList')  List<AmcuBrandItem>? items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AmcuBrandListResponse() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetAMCUList')  List<AmcuBrandItem>? items)  $default,) {final _that = this;
switch (_that) {
case _AmcuBrandListResponse():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetAMCUList')  List<AmcuBrandItem>? items)?  $default,) {final _that = this;
switch (_that) {
case _AmcuBrandListResponse() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _AmcuBrandListResponse implements AmcuBrandListResponse {
  const _AmcuBrandListResponse({@JsonKey(name: 'GetAMCUList') final  List<AmcuBrandItem>? items}): _items = items;
  factory _AmcuBrandListResponse.fromJson(Map<String, dynamic> json) => _$AmcuBrandListResponseFromJson(json);

 final  List<AmcuBrandItem>? _items;
@override@JsonKey(name: 'GetAMCUList') List<AmcuBrandItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of AmcuBrandListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AmcuBrandListResponseCopyWith<_AmcuBrandListResponse> get copyWith => __$AmcuBrandListResponseCopyWithImpl<_AmcuBrandListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AmcuBrandListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AmcuBrandListResponse&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'AmcuBrandListResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class _$AmcuBrandListResponseCopyWith<$Res> implements $AmcuBrandListResponseCopyWith<$Res> {
  factory _$AmcuBrandListResponseCopyWith(_AmcuBrandListResponse value, $Res Function(_AmcuBrandListResponse) _then) = __$AmcuBrandListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetAMCUList') List<AmcuBrandItem>? items
});




}
/// @nodoc
class __$AmcuBrandListResponseCopyWithImpl<$Res>
    implements _$AmcuBrandListResponseCopyWith<$Res> {
  __$AmcuBrandListResponseCopyWithImpl(this._self, this._then);

  final _AmcuBrandListResponse _self;
  final $Res Function(_AmcuBrandListResponse) _then;

/// Create a copy of AmcuBrandListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,}) {
  return _then(_AmcuBrandListResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AmcuBrandItem>?,
  ));
}


}


/// @nodoc
mixin _$WeighingBrandListResponse {

@JsonKey(name: 'GetWeighingBrandsList') List<AmcuBrandItem>? get items;
/// Create a copy of WeighingBrandListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeighingBrandListResponseCopyWith<WeighingBrandListResponse> get copyWith => _$WeighingBrandListResponseCopyWithImpl<WeighingBrandListResponse>(this as WeighingBrandListResponse, _$identity);

  /// Serializes this WeighingBrandListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeighingBrandListResponse&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'WeighingBrandListResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class $WeighingBrandListResponseCopyWith<$Res>  {
  factory $WeighingBrandListResponseCopyWith(WeighingBrandListResponse value, $Res Function(WeighingBrandListResponse) _then) = _$WeighingBrandListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetWeighingBrandsList') List<AmcuBrandItem>? items
});




}
/// @nodoc
class _$WeighingBrandListResponseCopyWithImpl<$Res>
    implements $WeighingBrandListResponseCopyWith<$Res> {
  _$WeighingBrandListResponseCopyWithImpl(this._self, this._then);

  final WeighingBrandListResponse _self;
  final $Res Function(WeighingBrandListResponse) _then;

/// Create a copy of WeighingBrandListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AmcuBrandItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [WeighingBrandListResponse].
extension WeighingBrandListResponsePatterns on WeighingBrandListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeighingBrandListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeighingBrandListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeighingBrandListResponse value)  $default,){
final _that = this;
switch (_that) {
case _WeighingBrandListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeighingBrandListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _WeighingBrandListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetWeighingBrandsList')  List<AmcuBrandItem>? items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeighingBrandListResponse() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetWeighingBrandsList')  List<AmcuBrandItem>? items)  $default,) {final _that = this;
switch (_that) {
case _WeighingBrandListResponse():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetWeighingBrandsList')  List<AmcuBrandItem>? items)?  $default,) {final _that = this;
switch (_that) {
case _WeighingBrandListResponse() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _WeighingBrandListResponse implements WeighingBrandListResponse {
  const _WeighingBrandListResponse({@JsonKey(name: 'GetWeighingBrandsList') final  List<AmcuBrandItem>? items}): _items = items;
  factory _WeighingBrandListResponse.fromJson(Map<String, dynamic> json) => _$WeighingBrandListResponseFromJson(json);

 final  List<AmcuBrandItem>? _items;
@override@JsonKey(name: 'GetWeighingBrandsList') List<AmcuBrandItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of WeighingBrandListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeighingBrandListResponseCopyWith<_WeighingBrandListResponse> get copyWith => __$WeighingBrandListResponseCopyWithImpl<_WeighingBrandListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeighingBrandListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeighingBrandListResponse&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'WeighingBrandListResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class _$WeighingBrandListResponseCopyWith<$Res> implements $WeighingBrandListResponseCopyWith<$Res> {
  factory _$WeighingBrandListResponseCopyWith(_WeighingBrandListResponse value, $Res Function(_WeighingBrandListResponse) _then) = __$WeighingBrandListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetWeighingBrandsList') List<AmcuBrandItem>? items
});




}
/// @nodoc
class __$WeighingBrandListResponseCopyWithImpl<$Res>
    implements _$WeighingBrandListResponseCopyWith<$Res> {
  __$WeighingBrandListResponseCopyWithImpl(this._self, this._then);

  final _WeighingBrandListResponse _self;
  final $Res Function(_WeighingBrandListResponse) _then;

/// Create a copy of WeighingBrandListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,}) {
  return _then(_WeighingBrandListResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<AmcuBrandItem>?,
  ));
}


}


/// @nodoc
mixin _$AmcuBrandItem {

@JsonKey(name: 'Code') String? get code;@JsonKey(name: 'Name') String? get name;@JsonKey(name: 'Result') String? get result;
/// Create a copy of AmcuBrandItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AmcuBrandItemCopyWith<AmcuBrandItem> get copyWith => _$AmcuBrandItemCopyWithImpl<AmcuBrandItem>(this as AmcuBrandItem, _$identity);

  /// Serializes this AmcuBrandItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AmcuBrandItem&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,name,result);

@override
String toString() {
  return 'AmcuBrandItem(code: $code, name: $name, result: $result)';
}


}

/// @nodoc
abstract mixin class $AmcuBrandItemCopyWith<$Res>  {
  factory $AmcuBrandItemCopyWith(AmcuBrandItem value, $Res Function(AmcuBrandItem) _then) = _$AmcuBrandItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$AmcuBrandItemCopyWithImpl<$Res>
    implements $AmcuBrandItemCopyWith<$Res> {
  _$AmcuBrandItemCopyWithImpl(this._self, this._then);

  final AmcuBrandItem _self;
  final $Res Function(AmcuBrandItem) _then;

/// Create a copy of AmcuBrandItem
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


/// Adds pattern-matching-related methods to [AmcuBrandItem].
extension AmcuBrandItemPatterns on AmcuBrandItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AmcuBrandItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AmcuBrandItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AmcuBrandItem value)  $default,){
final _that = this;
switch (_that) {
case _AmcuBrandItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AmcuBrandItem value)?  $default,){
final _that = this;
switch (_that) {
case _AmcuBrandItem() when $default != null:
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
case _AmcuBrandItem() when $default != null:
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
case _AmcuBrandItem():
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
case _AmcuBrandItem() when $default != null:
return $default(_that.code,_that.name,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _AmcuBrandItem implements AmcuBrandItem {
  const _AmcuBrandItem({@JsonKey(name: 'Code') this.code, @JsonKey(name: 'Name') this.name, @JsonKey(name: 'Result') this.result});
  factory _AmcuBrandItem.fromJson(Map<String, dynamic> json) => _$AmcuBrandItemFromJson(json);

@override@JsonKey(name: 'Code') final  String? code;
@override@JsonKey(name: 'Name') final  String? name;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of AmcuBrandItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AmcuBrandItemCopyWith<_AmcuBrandItem> get copyWith => __$AmcuBrandItemCopyWithImpl<_AmcuBrandItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AmcuBrandItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AmcuBrandItem&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,name,result);

@override
String toString() {
  return 'AmcuBrandItem(code: $code, name: $name, result: $result)';
}


}

/// @nodoc
abstract mixin class _$AmcuBrandItemCopyWith<$Res> implements $AmcuBrandItemCopyWith<$Res> {
  factory _$AmcuBrandItemCopyWith(_AmcuBrandItem value, $Res Function(_AmcuBrandItem) _then) = __$AmcuBrandItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$AmcuBrandItemCopyWithImpl<$Res>
    implements _$AmcuBrandItemCopyWith<$Res> {
  __$AmcuBrandItemCopyWithImpl(this._self, this._then);

  final _AmcuBrandItem _self;
  final $Res Function(_AmcuBrandItem) _then;

/// Create a copy of AmcuBrandItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? name = freezed,Object? result = freezed,}) {
  return _then(_AmcuBrandItem(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsProfileSaveResponse {

@JsonKey(name: 'Loving') List<DcsProfileSaveItem>? get loving;@JsonKey(name: 'rows') List<DcsProfileSaveItem>? get rows;
/// Create a copy of DcsProfileSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsProfileSaveResponseCopyWith<DcsProfileSaveResponse> get copyWith => _$DcsProfileSaveResponseCopyWithImpl<DcsProfileSaveResponse>(this as DcsProfileSaveResponse, _$identity);

  /// Serializes this DcsProfileSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsProfileSaveResponse&&const DeepCollectionEquality().equals(other.loving, loving)&&const DeepCollectionEquality().equals(other.rows, rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving),const DeepCollectionEquality().hash(rows));

@override
String toString() {
  return 'DcsProfileSaveResponse(loving: $loving, rows: $rows)';
}


}

/// @nodoc
abstract mixin class $DcsProfileSaveResponseCopyWith<$Res>  {
  factory $DcsProfileSaveResponseCopyWith(DcsProfileSaveResponse value, $Res Function(DcsProfileSaveResponse) _then) = _$DcsProfileSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<DcsProfileSaveItem>? loving,@JsonKey(name: 'rows') List<DcsProfileSaveItem>? rows
});




}
/// @nodoc
class _$DcsProfileSaveResponseCopyWithImpl<$Res>
    implements $DcsProfileSaveResponseCopyWith<$Res> {
  _$DcsProfileSaveResponseCopyWithImpl(this._self, this._then);

  final DcsProfileSaveResponse _self;
  final $Res Function(DcsProfileSaveResponse) _then;

/// Create a copy of DcsProfileSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,Object? rows = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<DcsProfileSaveItem>?,rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<DcsProfileSaveItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsProfileSaveResponse].
extension DcsProfileSaveResponsePatterns on DcsProfileSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsProfileSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsProfileSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsProfileSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _DcsProfileSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsProfileSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DcsProfileSaveResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DcsProfileSaveItem>? loving, @JsonKey(name: 'rows')  List<DcsProfileSaveItem>? rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsProfileSaveResponse() when $default != null:
return $default(_that.loving,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DcsProfileSaveItem>? loving, @JsonKey(name: 'rows')  List<DcsProfileSaveItem>? rows)  $default,) {final _that = this;
switch (_that) {
case _DcsProfileSaveResponse():
return $default(_that.loving,_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<DcsProfileSaveItem>? loving, @JsonKey(name: 'rows')  List<DcsProfileSaveItem>? rows)?  $default,) {final _that = this;
switch (_that) {
case _DcsProfileSaveResponse() when $default != null:
return $default(_that.loving,_that.rows);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsProfileSaveResponse implements DcsProfileSaveResponse {
  const _DcsProfileSaveResponse({@JsonKey(name: 'Loving') final  List<DcsProfileSaveItem>? loving, @JsonKey(name: 'rows') final  List<DcsProfileSaveItem>? rows}): _loving = loving,_rows = rows;
  factory _DcsProfileSaveResponse.fromJson(Map<String, dynamic> json) => _$DcsProfileSaveResponseFromJson(json);

 final  List<DcsProfileSaveItem>? _loving;
@override@JsonKey(name: 'Loving') List<DcsProfileSaveItem>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<DcsProfileSaveItem>? _rows;
@override@JsonKey(name: 'rows') List<DcsProfileSaveItem>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of DcsProfileSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsProfileSaveResponseCopyWith<_DcsProfileSaveResponse> get copyWith => __$DcsProfileSaveResponseCopyWithImpl<_DcsProfileSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsProfileSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsProfileSaveResponse&&const DeepCollectionEquality().equals(other._loving, _loving)&&const DeepCollectionEquality().equals(other._rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving),const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'DcsProfileSaveResponse(loving: $loving, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$DcsProfileSaveResponseCopyWith<$Res> implements $DcsProfileSaveResponseCopyWith<$Res> {
  factory _$DcsProfileSaveResponseCopyWith(_DcsProfileSaveResponse value, $Res Function(_DcsProfileSaveResponse) _then) = __$DcsProfileSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<DcsProfileSaveItem>? loving,@JsonKey(name: 'rows') List<DcsProfileSaveItem>? rows
});




}
/// @nodoc
class __$DcsProfileSaveResponseCopyWithImpl<$Res>
    implements _$DcsProfileSaveResponseCopyWith<$Res> {
  __$DcsProfileSaveResponseCopyWithImpl(this._self, this._then);

  final _DcsProfileSaveResponse _self;
  final $Res Function(_DcsProfileSaveResponse) _then;

/// Create a copy of DcsProfileSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,Object? rows = freezed,}) {
  return _then(_DcsProfileSaveResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<DcsProfileSaveItem>?,rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<DcsProfileSaveItem>?,
  ));
}


}


/// @nodoc
mixin _$DcsProfileSaveItem {

@JsonKey(name: 'Response_Code') String? get responseCode;@JsonKey(name: 'Result') String? get result;
/// Create a copy of DcsProfileSaveItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsProfileSaveItemCopyWith<DcsProfileSaveItem> get copyWith => _$DcsProfileSaveItemCopyWithImpl<DcsProfileSaveItem>(this as DcsProfileSaveItem, _$identity);

  /// Serializes this DcsProfileSaveItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsProfileSaveItem&&(identical(other.responseCode, responseCode) || other.responseCode == responseCode)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,responseCode,result);

@override
String toString() {
  return 'DcsProfileSaveItem(responseCode: $responseCode, result: $result)';
}


}

/// @nodoc
abstract mixin class $DcsProfileSaveItemCopyWith<$Res>  {
  factory $DcsProfileSaveItemCopyWith(DcsProfileSaveItem value, $Res Function(DcsProfileSaveItem) _then) = _$DcsProfileSaveItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response_Code') String? responseCode,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$DcsProfileSaveItemCopyWithImpl<$Res>
    implements $DcsProfileSaveItemCopyWith<$Res> {
  _$DcsProfileSaveItemCopyWithImpl(this._self, this._then);

  final DcsProfileSaveItem _self;
  final $Res Function(DcsProfileSaveItem) _then;

/// Create a copy of DcsProfileSaveItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? responseCode = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsProfileSaveItem].
extension DcsProfileSaveItemPatterns on DcsProfileSaveItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsProfileSaveItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsProfileSaveItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsProfileSaveItem value)  $default,){
final _that = this;
switch (_that) {
case _DcsProfileSaveItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsProfileSaveItem value)?  $default,){
final _that = this;
switch (_that) {
case _DcsProfileSaveItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsProfileSaveItem() when $default != null:
return $default(_that.responseCode,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _DcsProfileSaveItem():
return $default(_that.responseCode,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _DcsProfileSaveItem() when $default != null:
return $default(_that.responseCode,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsProfileSaveItem implements DcsProfileSaveItem {
  const _DcsProfileSaveItem({@JsonKey(name: 'Response_Code') this.responseCode, @JsonKey(name: 'Result') this.result});
  factory _DcsProfileSaveItem.fromJson(Map<String, dynamic> json) => _$DcsProfileSaveItemFromJson(json);

@override@JsonKey(name: 'Response_Code') final  String? responseCode;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of DcsProfileSaveItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsProfileSaveItemCopyWith<_DcsProfileSaveItem> get copyWith => __$DcsProfileSaveItemCopyWithImpl<_DcsProfileSaveItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsProfileSaveItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsProfileSaveItem&&(identical(other.responseCode, responseCode) || other.responseCode == responseCode)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,responseCode,result);

@override
String toString() {
  return 'DcsProfileSaveItem(responseCode: $responseCode, result: $result)';
}


}

/// @nodoc
abstract mixin class _$DcsProfileSaveItemCopyWith<$Res> implements $DcsProfileSaveItemCopyWith<$Res> {
  factory _$DcsProfileSaveItemCopyWith(_DcsProfileSaveItem value, $Res Function(_DcsProfileSaveItem) _then) = __$DcsProfileSaveItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response_Code') String? responseCode,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$DcsProfileSaveItemCopyWithImpl<$Res>
    implements _$DcsProfileSaveItemCopyWith<$Res> {
  __$DcsProfileSaveItemCopyWithImpl(this._self, this._then);

  final _DcsProfileSaveItem _self;
  final $Res Function(_DcsProfileSaveItem) _then;

/// Create a copy of DcsProfileSaveItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? responseCode = freezed,Object? result = freezed,}) {
  return _then(_DcsProfileSaveItem(
responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
