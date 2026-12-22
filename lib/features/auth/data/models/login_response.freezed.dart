// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginResponse {

@JsonKey(name: 'LoginData') List<LoginDataItem>? get loginData;@JsonKey(name: 'Error') String? get error;
/// Create a copy of LoginResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginResponseCopyWith<LoginResponse> get copyWith => _$LoginResponseCopyWithImpl<LoginResponse>(this as LoginResponse, _$identity);

  /// Serializes this LoginResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginResponse&&const DeepCollectionEquality().equals(other.loginData, loginData)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loginData),error);

@override
String toString() {
  return 'LoginResponse(loginData: $loginData, error: $error)';
}


}

/// @nodoc
abstract mixin class $LoginResponseCopyWith<$Res>  {
  factory $LoginResponseCopyWith(LoginResponse value, $Res Function(LoginResponse) _then) = _$LoginResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'LoginData') List<LoginDataItem>? loginData,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$LoginResponseCopyWithImpl<$Res>
    implements $LoginResponseCopyWith<$Res> {
  _$LoginResponseCopyWithImpl(this._self, this._then);

  final LoginResponse _self;
  final $Res Function(LoginResponse) _then;

/// Create a copy of LoginResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loginData = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
loginData: freezed == loginData ? _self.loginData : loginData // ignore: cast_nullable_to_non_nullable
as List<LoginDataItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginResponse].
extension LoginResponsePatterns on LoginResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginResponse value)  $default,){
final _that = this;
switch (_that) {
case _LoginResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginResponse value)?  $default,){
final _that = this;
switch (_that) {
case _LoginResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'LoginData')  List<LoginDataItem>? loginData, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginResponse() when $default != null:
return $default(_that.loginData,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'LoginData')  List<LoginDataItem>? loginData, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _LoginResponse():
return $default(_that.loginData,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'LoginData')  List<LoginDataItem>? loginData, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _LoginResponse() when $default != null:
return $default(_that.loginData,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _LoginResponse implements LoginResponse {
  const _LoginResponse({@JsonKey(name: 'LoginData') final  List<LoginDataItem>? loginData, @JsonKey(name: 'Error') this.error}): _loginData = loginData;
  factory _LoginResponse.fromJson(Map<String, dynamic> json) => _$LoginResponseFromJson(json);

 final  List<LoginDataItem>? _loginData;
@override@JsonKey(name: 'LoginData') List<LoginDataItem>? get loginData {
  final value = _loginData;
  if (value == null) return null;
  if (_loginData is EqualUnmodifiableListView) return _loginData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of LoginResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginResponseCopyWith<_LoginResponse> get copyWith => __$LoginResponseCopyWithImpl<_LoginResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginResponse&&const DeepCollectionEquality().equals(other._loginData, _loginData)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loginData),error);

@override
String toString() {
  return 'LoginResponse(loginData: $loginData, error: $error)';
}


}

/// @nodoc
abstract mixin class _$LoginResponseCopyWith<$Res> implements $LoginResponseCopyWith<$Res> {
  factory _$LoginResponseCopyWith(_LoginResponse value, $Res Function(_LoginResponse) _then) = __$LoginResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'LoginData') List<LoginDataItem>? loginData,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$LoginResponseCopyWithImpl<$Res>
    implements _$LoginResponseCopyWith<$Res> {
  __$LoginResponseCopyWithImpl(this._self, this._then);

  final _LoginResponse _self;
  final $Res Function(_LoginResponse) _then;

/// Create a copy of LoginResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loginData = freezed,Object? error = freezed,}) {
  return _then(_LoginResponse(
loginData: freezed == loginData ? _self._loginData : loginData // ignore: cast_nullable_to_non_nullable
as List<LoginDataItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LoginDataItem {

@JsonKey(name: 'MCC_NAME') String? get mccName;@JsonKey(name: 'Current_UserName') String? get currentUserName;@JsonKey(name: 'MCC_Code') String? get mccCode;@JsonKey(name: 'Vendor_Name') String? get vendorName;@JsonKey(name: 'MP_Name') String? get mpName;@JsonKey(name: 'Vendor_Code') String? get vendorCode;@JsonKey(name: 'VLC_Code_VLC_Uploader') String? get vlcCodeVlcUploader;@JsonKey(name: 'Current_UserCode') String? get currentUserCode;@JsonKey(name: 'Manual_Farmer_Collection') String? get manualFarmerCollection;@JsonKey(name: 'MP_Code') String? get mpCode;@JsonKey(name: 'MP_Code_VLC_Uploader') String? get mpCodeVlcUploader;@JsonKey(name: 'User_APP_Type') String? get userAppType;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'Mcc_Code_VLC_Uploader') String? get mccCodeVlcUploader;@JsonKey(name: 'Zone_Code') String? get zoneCode;@JsonKey(name: 'Zone_Name') String? get zoneName;
/// Create a copy of LoginDataItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginDataItemCopyWith<LoginDataItem> get copyWith => _$LoginDataItemCopyWithImpl<LoginDataItem>(this as LoginDataItem, _$identity);

  /// Serializes this LoginDataItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginDataItem&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.currentUserName, currentUserName) || other.currentUserName == currentUserName)&&(identical(other.mccCode, mccCode) || other.mccCode == mccCode)&&(identical(other.vendorName, vendorName) || other.vendorName == vendorName)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.vendorCode, vendorCode) || other.vendorCode == vendorCode)&&(identical(other.vlcCodeVlcUploader, vlcCodeVlcUploader) || other.vlcCodeVlcUploader == vlcCodeVlcUploader)&&(identical(other.currentUserCode, currentUserCode) || other.currentUserCode == currentUserCode)&&(identical(other.manualFarmerCollection, manualFarmerCollection) || other.manualFarmerCollection == manualFarmerCollection)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.userAppType, userAppType) || other.userAppType == userAppType)&&(identical(other.result, result) || other.result == result)&&(identical(other.mccCodeVlcUploader, mccCodeVlcUploader) || other.mccCodeVlcUploader == mccCodeVlcUploader));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mccName,currentUserName,mccCode,vendorName,mpName,vendorCode,vlcCodeVlcUploader,currentUserCode,manualFarmerCollection,mpCode,mpCodeVlcUploader,userAppType,result,mccCodeVlcUploader);

@override
String toString() {
  return 'LoginDataItem(mccName: $mccName, currentUserName: $currentUserName, mccCode: $mccCode, vendorName: $vendorName, mpName: $mpName, vendorCode: $vendorCode, vlcCodeVlcUploader: $vlcCodeVlcUploader, currentUserCode: $currentUserCode, manualFarmerCollection: $manualFarmerCollection, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, userAppType: $userAppType, result: $result, mccCodeVlcUploader: $mccCodeVlcUploader)';
}


}

/// @nodoc
abstract mixin class $LoginDataItemCopyWith<$Res>  {
  factory $LoginDataItemCopyWith(LoginDataItem value, $Res Function(LoginDataItem) _then) = _$LoginDataItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'Current_UserName') String? currentUserName,@JsonKey(name: 'MCC_Code') String? mccCode,@JsonKey(name: 'Vendor_Name') String? vendorName,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'Vendor_Code') String? vendorCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeVlcUploader,@JsonKey(name: 'Current_UserCode') String? currentUserCode,@JsonKey(name: 'Manual_Farmer_Collection') String? manualFarmerCollection,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'User_APP_Type') String? userAppType,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Mcc_Code_VLC_Uploader') String? mccCodeVlcUploader
});




}
/// @nodoc
class _$LoginDataItemCopyWithImpl<$Res>
    implements $LoginDataItemCopyWith<$Res> {
  _$LoginDataItemCopyWithImpl(this._self, this._then);

  final LoginDataItem _self;
  final $Res Function(LoginDataItem) _then;

/// Create a copy of LoginDataItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mccName = freezed,Object? currentUserName = freezed,Object? mccCode = freezed,Object? vendorName = freezed,Object? mpName = freezed,Object? vendorCode = freezed,Object? vlcCodeVlcUploader = freezed,Object? currentUserCode = freezed,Object? manualFarmerCollection = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? userAppType = freezed,Object? result = freezed,Object? mccCodeVlcUploader = freezed,}) {
  return _then(_self.copyWith(
mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,currentUserName: freezed == currentUserName ? _self.currentUserName : currentUserName // ignore: cast_nullable_to_non_nullable
as String?,mccCode: freezed == mccCode ? _self.mccCode : mccCode // ignore: cast_nullable_to_non_nullable
as String?,vendorName: freezed == vendorName ? _self.vendorName : vendorName // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,vendorCode: freezed == vendorCode ? _self.vendorCode : vendorCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeVlcUploader: freezed == vlcCodeVlcUploader ? _self.vlcCodeVlcUploader : vlcCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,currentUserCode: freezed == currentUserCode ? _self.currentUserCode : currentUserCode // ignore: cast_nullable_to_non_nullable
as String?,manualFarmerCollection: freezed == manualFarmerCollection ? _self.manualFarmerCollection : manualFarmerCollection // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,userAppType: freezed == userAppType ? _self.userAppType : userAppType // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,mccCodeVlcUploader: freezed == mccCodeVlcUploader ? _self.mccCodeVlcUploader : mccCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginDataItem].
extension LoginDataItemPatterns on LoginDataItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginDataItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginDataItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginDataItem value)  $default,){
final _that = this;
switch (_that) {
case _LoginDataItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginDataItem value)?  $default,){
final _that = this;
switch (_that) {
case _LoginDataItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Current_UserName')  String? currentUserName, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'Vendor_Name')  String? vendorName, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'Vendor_Code')  String? vendorCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeVlcUploader, @JsonKey(name: 'Current_UserCode')  String? currentUserCode, @JsonKey(name: 'Manual_Farmer_Collection')  String? manualFarmerCollection, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'User_APP_Type')  String? userAppType, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Mcc_Code_VLC_Uploader')  String? mccCodeVlcUploader)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginDataItem() when $default != null:
return $default(_that.mccName,_that.currentUserName,_that.mccCode,_that.vendorName,_that.mpName,_that.vendorCode,_that.vlcCodeVlcUploader,_that.currentUserCode,_that.manualFarmerCollection,_that.mpCode,_that.mpCodeVlcUploader,_that.userAppType,_that.result,_that.mccCodeVlcUploader);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Current_UserName')  String? currentUserName, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'Vendor_Name')  String? vendorName, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'Vendor_Code')  String? vendorCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeVlcUploader, @JsonKey(name: 'Current_UserCode')  String? currentUserCode, @JsonKey(name: 'Manual_Farmer_Collection')  String? manualFarmerCollection, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'User_APP_Type')  String? userAppType, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Mcc_Code_VLC_Uploader')  String? mccCodeVlcUploader)  $default,) {final _that = this;
switch (_that) {
case _LoginDataItem():
return $default(_that.mccName,_that.currentUserName,_that.mccCode,_that.vendorName,_that.mpName,_that.vendorCode,_that.vlcCodeVlcUploader,_that.currentUserCode,_that.manualFarmerCollection,_that.mpCode,_that.mpCodeVlcUploader,_that.userAppType,_that.result,_that.mccCodeVlcUploader);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Current_UserName')  String? currentUserName, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'Vendor_Name')  String? vendorName, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'Vendor_Code')  String? vendorCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeVlcUploader, @JsonKey(name: 'Current_UserCode')  String? currentUserCode, @JsonKey(name: 'Manual_Farmer_Collection')  String? manualFarmerCollection, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'User_APP_Type')  String? userAppType, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Mcc_Code_VLC_Uploader')  String? mccCodeVlcUploader)?  $default,) {final _that = this;
switch (_that) {
case _LoginDataItem() when $default != null:
return $default(_that.mccName,_that.currentUserName,_that.mccCode,_that.vendorName,_that.mpName,_that.vendorCode,_that.vlcCodeVlcUploader,_that.currentUserCode,_that.manualFarmerCollection,_that.mpCode,_that.mpCodeVlcUploader,_that.userAppType,_that.result,_that.mccCodeVlcUploader);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _LoginDataItem implements LoginDataItem {
  const _LoginDataItem({@JsonKey(name: 'MCC_NAME') this.mccName, @JsonKey(name: 'Current_UserName') this.currentUserName, @JsonKey(name: 'MCC_Code') this.mccCode, @JsonKey(name: 'Vendor_Name') this.vendorName, @JsonKey(name: 'MP_Name') this.mpName, @JsonKey(name: 'Vendor_Code') this.vendorCode, @JsonKey(name: 'VLC_Code_VLC_Uploader') this.vlcCodeVlcUploader, @JsonKey(name: 'Current_UserCode') this.currentUserCode, @JsonKey(name: 'Manual_Farmer_Collection') this.manualFarmerCollection, @JsonKey(name: 'MP_Code') this.mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader') this.mpCodeVlcUploader, @JsonKey(name: 'User_APP_Type') this.userAppType, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'Mcc_Code_VLC_Uploader') this.mccCodeVlcUploader, @JsonKey(name: 'Zone_Code') this.zoneCode, @JsonKey(name: 'Zone_Name') this.zoneName});
  factory _LoginDataItem.fromJson(Map<String, dynamic> json) => _$LoginDataItemFromJson(json);

@override@JsonKey(name: 'MCC_NAME') final  String? mccName;
@override@JsonKey(name: 'Current_UserName') final  String? currentUserName;
@override@JsonKey(name: 'MCC_Code') final  String? mccCode;
@override@JsonKey(name: 'Vendor_Name') final  String? vendorName;
@override@JsonKey(name: 'MP_Name') final  String? mpName;
@override@JsonKey(name: 'Vendor_Code') final  String? vendorCode;
@override@JsonKey(name: 'VLC_Code_VLC_Uploader') final  String? vlcCodeVlcUploader;
@override@JsonKey(name: 'Current_UserCode') final  String? currentUserCode;
@override@JsonKey(name: 'Manual_Farmer_Collection') final  String? manualFarmerCollection;
@override@JsonKey(name: 'MP_Code') final  String? mpCode;
@override@JsonKey(name: 'MP_Code_VLC_Uploader') final  String? mpCodeVlcUploader;
@override@JsonKey(name: 'User_APP_Type') final  String? userAppType;
@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'Mcc_Code_VLC_Uploader') final  String? mccCodeVlcUploader;
@override@JsonKey(name: 'Zone_Code') final  String? zoneCode;
@override@JsonKey(name: 'Zone_Name') final  String? zoneName;

/// Create a copy of LoginDataItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginDataItemCopyWith<_LoginDataItem> get copyWith => __$LoginDataItemCopyWithImpl<_LoginDataItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LoginDataItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginDataItem&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.currentUserName, currentUserName) || other.currentUserName == currentUserName)&&(identical(other.mccCode, mccCode) || other.mccCode == mccCode)&&(identical(other.vendorName, vendorName) || other.vendorName == vendorName)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.vendorCode, vendorCode) || other.vendorCode == vendorCode)&&(identical(other.vlcCodeVlcUploader, vlcCodeVlcUploader) || other.vlcCodeVlcUploader == vlcCodeVlcUploader)&&(identical(other.currentUserCode, currentUserCode) || other.currentUserCode == currentUserCode)&&(identical(other.manualFarmerCollection, manualFarmerCollection) || other.manualFarmerCollection == manualFarmerCollection)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.userAppType, userAppType) || other.userAppType == userAppType)&&(identical(other.result, result) || other.result == result)&&(identical(other.mccCodeVlcUploader, mccCodeVlcUploader) || other.mccCodeVlcUploader == mccCodeVlcUploader));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mccName,currentUserName,mccCode,vendorName,mpName,vendorCode,vlcCodeVlcUploader,currentUserCode,manualFarmerCollection,mpCode,mpCodeVlcUploader,userAppType,result,mccCodeVlcUploader);

@override
String toString() {
  return 'LoginDataItem(mccName: $mccName, currentUserName: $currentUserName, mccCode: $mccCode, vendorName: $vendorName, mpName: $mpName, vendorCode: $vendorCode, vlcCodeVlcUploader: $vlcCodeVlcUploader, currentUserCode: $currentUserCode, manualFarmerCollection: $manualFarmerCollection, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, userAppType: $userAppType, result: $result, mccCodeVlcUploader: $mccCodeVlcUploader)';
}


}

/// @nodoc
abstract mixin class _$LoginDataItemCopyWith<$Res> implements $LoginDataItemCopyWith<$Res> {
  factory _$LoginDataItemCopyWith(_LoginDataItem value, $Res Function(_LoginDataItem) _then) = __$LoginDataItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'Current_UserName') String? currentUserName,@JsonKey(name: 'MCC_Code') String? mccCode,@JsonKey(name: 'Vendor_Name') String? vendorName,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'Vendor_Code') String? vendorCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeVlcUploader,@JsonKey(name: 'Current_UserCode') String? currentUserCode,@JsonKey(name: 'Manual_Farmer_Collection') String? manualFarmerCollection,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'User_APP_Type') String? userAppType,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Mcc_Code_VLC_Uploader') String? mccCodeVlcUploader
});




}
/// @nodoc
class __$LoginDataItemCopyWithImpl<$Res>
    implements _$LoginDataItemCopyWith<$Res> {
  __$LoginDataItemCopyWithImpl(this._self, this._then);

  final _LoginDataItem _self;
  final $Res Function(_LoginDataItem) _then;

/// Create a copy of LoginDataItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mccName = freezed,Object? currentUserName = freezed,Object? mccCode = freezed,Object? vendorName = freezed,Object? mpName = freezed,Object? vendorCode = freezed,Object? vlcCodeVlcUploader = freezed,Object? currentUserCode = freezed,Object? manualFarmerCollection = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? userAppType = freezed,Object? result = freezed,Object? mccCodeVlcUploader = freezed,}) {
  return _then(_LoginDataItem(
mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,currentUserName: freezed == currentUserName ? _self.currentUserName : currentUserName // ignore: cast_nullable_to_non_nullable
as String?,mccCode: freezed == mccCode ? _self.mccCode : mccCode // ignore: cast_nullable_to_non_nullable
as String?,vendorName: freezed == vendorName ? _self.vendorName : vendorName // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,vendorCode: freezed == vendorCode ? _self.vendorCode : vendorCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeVlcUploader: freezed == vlcCodeVlcUploader ? _self.vlcCodeVlcUploader : vlcCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,currentUserCode: freezed == currentUserCode ? _self.currentUserCode : currentUserCode // ignore: cast_nullable_to_non_nullable
as String?,manualFarmerCollection: freezed == manualFarmerCollection ? _self.manualFarmerCollection : manualFarmerCollection // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,userAppType: freezed == userAppType ? _self.userAppType : userAppType // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,mccCodeVlcUploader: freezed == mccCodeVlcUploader ? _self.mccCodeVlcUploader : mccCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
