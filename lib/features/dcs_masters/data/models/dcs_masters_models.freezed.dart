// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dcs_masters_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DcsMasterDetailResponse {

@JsonKey(name: 'VSPVLCMasterGetData') List<DcsMasterDetail>? get data;@JsonKey(name: 'Error') String? get error;
/// Create a copy of DcsMasterDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsMasterDetailResponseCopyWith<DcsMasterDetailResponse> get copyWith => _$DcsMasterDetailResponseCopyWithImpl<DcsMasterDetailResponse>(this as DcsMasterDetailResponse, _$identity);

  /// Serializes this DcsMasterDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsMasterDetailResponse&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),error);

@override
String toString() {
  return 'DcsMasterDetailResponse(data: $data, error: $error)';
}


}

/// @nodoc
abstract mixin class $DcsMasterDetailResponseCopyWith<$Res>  {
  factory $DcsMasterDetailResponseCopyWith(DcsMasterDetailResponse value, $Res Function(DcsMasterDetailResponse) _then) = _$DcsMasterDetailResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VSPVLCMasterGetData') List<DcsMasterDetail>? data,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$DcsMasterDetailResponseCopyWithImpl<$Res>
    implements $DcsMasterDetailResponseCopyWith<$Res> {
  _$DcsMasterDetailResponseCopyWithImpl(this._self, this._then);

  final DcsMasterDetailResponse _self;
  final $Res Function(DcsMasterDetailResponse) _then;

/// Create a copy of DcsMasterDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<DcsMasterDetail>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsMasterDetailResponse].
extension DcsMasterDetailResponsePatterns on DcsMasterDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsMasterDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsMasterDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsMasterDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _DcsMasterDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsMasterDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DcsMasterDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VSPVLCMasterGetData')  List<DcsMasterDetail>? data, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsMasterDetailResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VSPVLCMasterGetData')  List<DcsMasterDetail>? data, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _DcsMasterDetailResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VSPVLCMasterGetData')  List<DcsMasterDetail>? data, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _DcsMasterDetailResponse() when $default != null:
return $default(_that.data,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsMasterDetailResponse implements DcsMasterDetailResponse {
  const _DcsMasterDetailResponse({@JsonKey(name: 'VSPVLCMasterGetData') final  List<DcsMasterDetail>? data, @JsonKey(name: 'Error') this.error}): _data = data;
  factory _DcsMasterDetailResponse.fromJson(Map<String, dynamic> json) => _$DcsMasterDetailResponseFromJson(json);

 final  List<DcsMasterDetail>? _data;
@override@JsonKey(name: 'VSPVLCMasterGetData') List<DcsMasterDetail>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of DcsMasterDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsMasterDetailResponseCopyWith<_DcsMasterDetailResponse> get copyWith => __$DcsMasterDetailResponseCopyWithImpl<_DcsMasterDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsMasterDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsMasterDetailResponse&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),error);

@override
String toString() {
  return 'DcsMasterDetailResponse(data: $data, error: $error)';
}


}

/// @nodoc
abstract mixin class _$DcsMasterDetailResponseCopyWith<$Res> implements $DcsMasterDetailResponseCopyWith<$Res> {
  factory _$DcsMasterDetailResponseCopyWith(_DcsMasterDetailResponse value, $Res Function(_DcsMasterDetailResponse) _then) = __$DcsMasterDetailResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VSPVLCMasterGetData') List<DcsMasterDetail>? data,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$DcsMasterDetailResponseCopyWithImpl<$Res>
    implements _$DcsMasterDetailResponseCopyWith<$Res> {
  __$DcsMasterDetailResponseCopyWithImpl(this._self, this._then);

  final _DcsMasterDetailResponse _self;
  final $Res Function(_DcsMasterDetailResponse) _then;

/// Create a copy of DcsMasterDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? error = freezed,}) {
  return _then(_DcsMasterDetailResponse(
data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<DcsMasterDetail>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsMasterDetail {

@JsonKey(name: 'VLC_Code_VLC_Uploader') String? get vlcCodeUploader;@JsonKey(name: 'Vendor_Name') String? get vendorName;@JsonKey(name: 'VLC_Name') String? get vlcName;@JsonKey(name: 'Phone1') String? get phone1;@JsonKey(name: 'NoOfFarmer') String? get noOfFarmer;@JsonKey(name: 'MCC') String? get mcc;@JsonKey(name: 'MCC_NAME') String? get mccName;@JsonKey(name: 'Active') String? get active;@JsonKey(name: 'Manual_Farmer_Collection') String? get manualFarmerCollection;@JsonKey(name: 'Result') String? get result;
/// Create a copy of DcsMasterDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsMasterDetailCopyWith<DcsMasterDetail> get copyWith => _$DcsMasterDetailCopyWithImpl<DcsMasterDetail>(this as DcsMasterDetail, _$identity);

  /// Serializes this DcsMasterDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsMasterDetail&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vendorName, vendorName) || other.vendorName == vendorName)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.phone1, phone1) || other.phone1 == phone1)&&(identical(other.noOfFarmer, noOfFarmer) || other.noOfFarmer == noOfFarmer)&&(identical(other.mcc, mcc) || other.mcc == mcc)&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.active, active) || other.active == active)&&(identical(other.manualFarmerCollection, manualFarmerCollection) || other.manualFarmerCollection == manualFarmerCollection)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vlcCodeUploader,vendorName,vlcName,phone1,noOfFarmer,mcc,mccName,active,manualFarmerCollection,result);

@override
String toString() {
  return 'DcsMasterDetail(vlcCodeUploader: $vlcCodeUploader, vendorName: $vendorName, vlcName: $vlcName, phone1: $phone1, noOfFarmer: $noOfFarmer, mcc: $mcc, mccName: $mccName, active: $active, manualFarmerCollection: $manualFarmerCollection, result: $result)';
}


}

/// @nodoc
abstract mixin class $DcsMasterDetailCopyWith<$Res>  {
  factory $DcsMasterDetailCopyWith(DcsMasterDetail value, $Res Function(DcsMasterDetail) _then) = _$DcsMasterDetailCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'Vendor_Name') String? vendorName,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Phone1') String? phone1,@JsonKey(name: 'NoOfFarmer') String? noOfFarmer,@JsonKey(name: 'MCC') String? mcc,@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'Active') String? active,@JsonKey(name: 'Manual_Farmer_Collection') String? manualFarmerCollection,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$DcsMasterDetailCopyWithImpl<$Res>
    implements $DcsMasterDetailCopyWith<$Res> {
  _$DcsMasterDetailCopyWithImpl(this._self, this._then);

  final DcsMasterDetail _self;
  final $Res Function(DcsMasterDetail) _then;

/// Create a copy of DcsMasterDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vlcCodeUploader = freezed,Object? vendorName = freezed,Object? vlcName = freezed,Object? phone1 = freezed,Object? noOfFarmer = freezed,Object? mcc = freezed,Object? mccName = freezed,Object? active = freezed,Object? manualFarmerCollection = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vendorName: freezed == vendorName ? _self.vendorName : vendorName // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,phone1: freezed == phone1 ? _self.phone1 : phone1 // ignore: cast_nullable_to_non_nullable
as String?,noOfFarmer: freezed == noOfFarmer ? _self.noOfFarmer : noOfFarmer // ignore: cast_nullable_to_non_nullable
as String?,mcc: freezed == mcc ? _self.mcc : mcc // ignore: cast_nullable_to_non_nullable
as String?,mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as String?,manualFarmerCollection: freezed == manualFarmerCollection ? _self.manualFarmerCollection : manualFarmerCollection // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsMasterDetail].
extension DcsMasterDetailPatterns on DcsMasterDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsMasterDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsMasterDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsMasterDetail value)  $default,){
final _that = this;
switch (_that) {
case _DcsMasterDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsMasterDetail value)?  $default,){
final _that = this;
switch (_that) {
case _DcsMasterDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'Vendor_Name')  String? vendorName, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Phone1')  String? phone1, @JsonKey(name: 'NoOfFarmer')  String? noOfFarmer, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Active')  String? active, @JsonKey(name: 'Manual_Farmer_Collection')  String? manualFarmerCollection, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsMasterDetail() when $default != null:
return $default(_that.vlcCodeUploader,_that.vendorName,_that.vlcName,_that.phone1,_that.noOfFarmer,_that.mcc,_that.mccName,_that.active,_that.manualFarmerCollection,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'Vendor_Name')  String? vendorName, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Phone1')  String? phone1, @JsonKey(name: 'NoOfFarmer')  String? noOfFarmer, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Active')  String? active, @JsonKey(name: 'Manual_Farmer_Collection')  String? manualFarmerCollection, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _DcsMasterDetail():
return $default(_that.vlcCodeUploader,_that.vendorName,_that.vlcName,_that.phone1,_that.noOfFarmer,_that.mcc,_that.mccName,_that.active,_that.manualFarmerCollection,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'Vendor_Name')  String? vendorName, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Phone1')  String? phone1, @JsonKey(name: 'NoOfFarmer')  String? noOfFarmer, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Active')  String? active, @JsonKey(name: 'Manual_Farmer_Collection')  String? manualFarmerCollection, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _DcsMasterDetail() when $default != null:
return $default(_that.vlcCodeUploader,_that.vendorName,_that.vlcName,_that.phone1,_that.noOfFarmer,_that.mcc,_that.mccName,_that.active,_that.manualFarmerCollection,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsMasterDetail implements DcsMasterDetail {
  const _DcsMasterDetail({@JsonKey(name: 'VLC_Code_VLC_Uploader') this.vlcCodeUploader, @JsonKey(name: 'Vendor_Name') this.vendorName, @JsonKey(name: 'VLC_Name') this.vlcName, @JsonKey(name: 'Phone1') this.phone1, @JsonKey(name: 'NoOfFarmer') this.noOfFarmer, @JsonKey(name: 'MCC') this.mcc, @JsonKey(name: 'MCC_NAME') this.mccName, @JsonKey(name: 'Active') this.active, @JsonKey(name: 'Manual_Farmer_Collection') this.manualFarmerCollection, @JsonKey(name: 'Result') this.result});
  factory _DcsMasterDetail.fromJson(Map<String, dynamic> json) => _$DcsMasterDetailFromJson(json);

@override@JsonKey(name: 'VLC_Code_VLC_Uploader') final  String? vlcCodeUploader;
@override@JsonKey(name: 'Vendor_Name') final  String? vendorName;
@override@JsonKey(name: 'VLC_Name') final  String? vlcName;
@override@JsonKey(name: 'Phone1') final  String? phone1;
@override@JsonKey(name: 'NoOfFarmer') final  String? noOfFarmer;
@override@JsonKey(name: 'MCC') final  String? mcc;
@override@JsonKey(name: 'MCC_NAME') final  String? mccName;
@override@JsonKey(name: 'Active') final  String? active;
@override@JsonKey(name: 'Manual_Farmer_Collection') final  String? manualFarmerCollection;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of DcsMasterDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsMasterDetailCopyWith<_DcsMasterDetail> get copyWith => __$DcsMasterDetailCopyWithImpl<_DcsMasterDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsMasterDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsMasterDetail&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vendorName, vendorName) || other.vendorName == vendorName)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.phone1, phone1) || other.phone1 == phone1)&&(identical(other.noOfFarmer, noOfFarmer) || other.noOfFarmer == noOfFarmer)&&(identical(other.mcc, mcc) || other.mcc == mcc)&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.active, active) || other.active == active)&&(identical(other.manualFarmerCollection, manualFarmerCollection) || other.manualFarmerCollection == manualFarmerCollection)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vlcCodeUploader,vendorName,vlcName,phone1,noOfFarmer,mcc,mccName,active,manualFarmerCollection,result);

@override
String toString() {
  return 'DcsMasterDetail(vlcCodeUploader: $vlcCodeUploader, vendorName: $vendorName, vlcName: $vlcName, phone1: $phone1, noOfFarmer: $noOfFarmer, mcc: $mcc, mccName: $mccName, active: $active, manualFarmerCollection: $manualFarmerCollection, result: $result)';
}


}

/// @nodoc
abstract mixin class _$DcsMasterDetailCopyWith<$Res> implements $DcsMasterDetailCopyWith<$Res> {
  factory _$DcsMasterDetailCopyWith(_DcsMasterDetail value, $Res Function(_DcsMasterDetail) _then) = __$DcsMasterDetailCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'Vendor_Name') String? vendorName,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Phone1') String? phone1,@JsonKey(name: 'NoOfFarmer') String? noOfFarmer,@JsonKey(name: 'MCC') String? mcc,@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'Active') String? active,@JsonKey(name: 'Manual_Farmer_Collection') String? manualFarmerCollection,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$DcsMasterDetailCopyWithImpl<$Res>
    implements _$DcsMasterDetailCopyWith<$Res> {
  __$DcsMasterDetailCopyWithImpl(this._self, this._then);

  final _DcsMasterDetail _self;
  final $Res Function(_DcsMasterDetail) _then;

/// Create a copy of DcsMasterDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vlcCodeUploader = freezed,Object? vendorName = freezed,Object? vlcName = freezed,Object? phone1 = freezed,Object? noOfFarmer = freezed,Object? mcc = freezed,Object? mccName = freezed,Object? active = freezed,Object? manualFarmerCollection = freezed,Object? result = freezed,}) {
  return _then(_DcsMasterDetail(
vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vendorName: freezed == vendorName ? _self.vendorName : vendorName // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,phone1: freezed == phone1 ? _self.phone1 : phone1 // ignore: cast_nullable_to_non_nullable
as String?,noOfFarmer: freezed == noOfFarmer ? _self.noOfFarmer : noOfFarmer // ignore: cast_nullable_to_non_nullable
as String?,mcc: freezed == mcc ? _self.mcc : mcc // ignore: cast_nullable_to_non_nullable
as String?,mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as String?,manualFarmerCollection: freezed == manualFarmerCollection ? _self.manualFarmerCollection : manualFarmerCollection // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MccListResponse {

@JsonKey(name: 'MCCGetList') List<MccListItem>? get items;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of MccListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MccListResponseCopyWith<MccListResponse> get copyWith => _$MccListResponseCopyWithImpl<MccListResponse>(this as MccListResponse, _$identity);

  /// Serializes this MccListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MccListResponse&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),errorMsg);

@override
String toString() {
  return 'MccListResponse(items: $items, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $MccListResponseCopyWith<$Res>  {
  factory $MccListResponseCopyWith(MccListResponse value, $Res Function(MccListResponse) _then) = _$MccListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MCCGetList') List<MccListItem>? items,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$MccListResponseCopyWithImpl<$Res>
    implements $MccListResponseCopyWith<$Res> {
  _$MccListResponseCopyWithImpl(this._self, this._then);

  final MccListResponse _self;
  final $Res Function(MccListResponse) _then;

/// Create a copy of MccListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MccListItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MccListResponse].
extension MccListResponsePatterns on MccListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MccListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MccListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MccListResponse value)  $default,){
final _that = this;
switch (_that) {
case _MccListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MccListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MccListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCCGetList')  List<MccListItem>? items, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MccListResponse() when $default != null:
return $default(_that.items,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCCGetList')  List<MccListItem>? items, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _MccListResponse():
return $default(_that.items,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MCCGetList')  List<MccListItem>? items, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _MccListResponse() when $default != null:
return $default(_that.items,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MccListResponse implements MccListResponse {
  const _MccListResponse({@JsonKey(name: 'MCCGetList') final  List<MccListItem>? items, @JsonKey(name: 'Error_Msg') this.errorMsg}): _items = items;
  factory _MccListResponse.fromJson(Map<String, dynamic> json) => _$MccListResponseFromJson(json);

 final  List<MccListItem>? _items;
@override@JsonKey(name: 'MCCGetList') List<MccListItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of MccListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MccListResponseCopyWith<_MccListResponse> get copyWith => __$MccListResponseCopyWithImpl<_MccListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MccListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MccListResponse&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),errorMsg);

@override
String toString() {
  return 'MccListResponse(items: $items, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$MccListResponseCopyWith<$Res> implements $MccListResponseCopyWith<$Res> {
  factory _$MccListResponseCopyWith(_MccListResponse value, $Res Function(_MccListResponse) _then) = __$MccListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MCCGetList') List<MccListItem>? items,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$MccListResponseCopyWithImpl<$Res>
    implements _$MccListResponseCopyWith<$Res> {
  __$MccListResponseCopyWithImpl(this._self, this._then);

  final _MccListResponse _self;
  final $Res Function(_MccListResponse) _then;

/// Create a copy of MccListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? errorMsg = freezed,}) {
  return _then(_MccListResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MccListItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MccListItem {

@JsonKey(name: 'MCC_NAME') String? get mccName;@JsonKey(name: 'MCC_Code') String? get mccCode;@JsonKey(name: 'Result') String? get result;
/// Create a copy of MccListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MccListItemCopyWith<MccListItem> get copyWith => _$MccListItemCopyWithImpl<MccListItem>(this as MccListItem, _$identity);

  /// Serializes this MccListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MccListItem&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.mccCode, mccCode) || other.mccCode == mccCode)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mccName,mccCode,result);

@override
String toString() {
  return 'MccListItem(mccName: $mccName, mccCode: $mccCode, result: $result)';
}


}

/// @nodoc
abstract mixin class $MccListItemCopyWith<$Res>  {
  factory $MccListItemCopyWith(MccListItem value, $Res Function(MccListItem) _then) = _$MccListItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'MCC_Code') String? mccCode,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$MccListItemCopyWithImpl<$Res>
    implements $MccListItemCopyWith<$Res> {
  _$MccListItemCopyWithImpl(this._self, this._then);

  final MccListItem _self;
  final $Res Function(MccListItem) _then;

/// Create a copy of MccListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mccName = freezed,Object? mccCode = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,mccCode: freezed == mccCode ? _self.mccCode : mccCode // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MccListItem].
extension MccListItemPatterns on MccListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MccListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MccListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MccListItem value)  $default,){
final _that = this;
switch (_that) {
case _MccListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MccListItem value)?  $default,){
final _that = this;
switch (_that) {
case _MccListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MccListItem() when $default != null:
return $default(_that.mccName,_that.mccCode,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _MccListItem():
return $default(_that.mccName,_that.mccCode,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _MccListItem() when $default != null:
return $default(_that.mccName,_that.mccCode,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MccListItem implements MccListItem {
  const _MccListItem({@JsonKey(name: 'MCC_NAME') this.mccName, @JsonKey(name: 'MCC_Code') this.mccCode, @JsonKey(name: 'Result') this.result});
  factory _MccListItem.fromJson(Map<String, dynamic> json) => _$MccListItemFromJson(json);

@override@JsonKey(name: 'MCC_NAME') final  String? mccName;
@override@JsonKey(name: 'MCC_Code') final  String? mccCode;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of MccListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MccListItemCopyWith<_MccListItem> get copyWith => __$MccListItemCopyWithImpl<_MccListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MccListItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MccListItem&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.mccCode, mccCode) || other.mccCode == mccCode)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mccName,mccCode,result);

@override
String toString() {
  return 'MccListItem(mccName: $mccName, mccCode: $mccCode, result: $result)';
}


}

/// @nodoc
abstract mixin class _$MccListItemCopyWith<$Res> implements $MccListItemCopyWith<$Res> {
  factory _$MccListItemCopyWith(_MccListItem value, $Res Function(_MccListItem) _then) = __$MccListItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'MCC_Code') String? mccCode,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$MccListItemCopyWithImpl<$Res>
    implements _$MccListItemCopyWith<$Res> {
  __$MccListItemCopyWithImpl(this._self, this._then);

  final _MccListItem _self;
  final $Res Function(_MccListItem) _then;

/// Create a copy of MccListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mccName = freezed,Object? mccCode = freezed,Object? result = freezed,}) {
  return _then(_MccListItem(
mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,mccCode: freezed == mccCode ? _self.mccCode : mccCode // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsMasterSaveResponse {

@JsonKey(name: 'Response') String? get response;@JsonKey(name: 'Error') String? get error;
/// Create a copy of DcsMasterSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsMasterSaveResponseCopyWith<DcsMasterSaveResponse> get copyWith => _$DcsMasterSaveResponseCopyWithImpl<DcsMasterSaveResponse>(this as DcsMasterSaveResponse, _$identity);

  /// Serializes this DcsMasterSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsMasterSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'DcsMasterSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $DcsMasterSaveResponseCopyWith<$Res>  {
  factory $DcsMasterSaveResponseCopyWith(DcsMasterSaveResponse value, $Res Function(DcsMasterSaveResponse) _then) = _$DcsMasterSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$DcsMasterSaveResponseCopyWithImpl<$Res>
    implements $DcsMasterSaveResponseCopyWith<$Res> {
  _$DcsMasterSaveResponseCopyWithImpl(this._self, this._then);

  final DcsMasterSaveResponse _self;
  final $Res Function(DcsMasterSaveResponse) _then;

/// Create a copy of DcsMasterSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsMasterSaveResponse].
extension DcsMasterSaveResponsePatterns on DcsMasterSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsMasterSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsMasterSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsMasterSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _DcsMasterSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsMasterSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DcsMasterSaveResponse() when $default != null:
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
case _DcsMasterSaveResponse() when $default != null:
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
case _DcsMasterSaveResponse():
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
case _DcsMasterSaveResponse() when $default != null:
return $default(_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsMasterSaveResponse implements DcsMasterSaveResponse {
  const _DcsMasterSaveResponse({@JsonKey(name: 'Response') this.response, @JsonKey(name: 'Error') this.error});
  factory _DcsMasterSaveResponse.fromJson(Map<String, dynamic> json) => _$DcsMasterSaveResponseFromJson(json);

@override@JsonKey(name: 'Response') final  String? response;
@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of DcsMasterSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsMasterSaveResponseCopyWith<_DcsMasterSaveResponse> get copyWith => __$DcsMasterSaveResponseCopyWithImpl<_DcsMasterSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsMasterSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsMasterSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'DcsMasterSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$DcsMasterSaveResponseCopyWith<$Res> implements $DcsMasterSaveResponseCopyWith<$Res> {
  factory _$DcsMasterSaveResponseCopyWith(_DcsMasterSaveResponse value, $Res Function(_DcsMasterSaveResponse) _then) = __$DcsMasterSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$DcsMasterSaveResponseCopyWithImpl<$Res>
    implements _$DcsMasterSaveResponseCopyWith<$Res> {
  __$DcsMasterSaveResponseCopyWithImpl(this._self, this._then);

  final _DcsMasterSaveResponse _self;
  final $Res Function(_DcsMasterSaveResponse) _then;

/// Create a copy of DcsMasterSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_DcsMasterSaveResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
