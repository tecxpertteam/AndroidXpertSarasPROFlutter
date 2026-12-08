// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dbt_admin_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NewVlcListResponse {

@JsonKey(name: 'VLCData') List<VlcDataItem>? get vlcData;
/// Create a copy of NewVlcListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewVlcListResponseCopyWith<NewVlcListResponse> get copyWith => _$NewVlcListResponseCopyWithImpl<NewVlcListResponse>(this as NewVlcListResponse, _$identity);

  /// Serializes this NewVlcListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewVlcListResponse&&const DeepCollectionEquality().equals(other.vlcData, vlcData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(vlcData));

@override
String toString() {
  return 'NewVlcListResponse(vlcData: $vlcData)';
}


}

/// @nodoc
abstract mixin class $NewVlcListResponseCopyWith<$Res>  {
  factory $NewVlcListResponseCopyWith(NewVlcListResponse value, $Res Function(NewVlcListResponse) _then) = _$NewVlcListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VLCData') List<VlcDataItem>? vlcData
});




}
/// @nodoc
class _$NewVlcListResponseCopyWithImpl<$Res>
    implements $NewVlcListResponseCopyWith<$Res> {
  _$NewVlcListResponseCopyWithImpl(this._self, this._then);

  final NewVlcListResponse _self;
  final $Res Function(NewVlcListResponse) _then;

/// Create a copy of NewVlcListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vlcData = freezed,}) {
  return _then(_self.copyWith(
vlcData: freezed == vlcData ? _self.vlcData : vlcData // ignore: cast_nullable_to_non_nullable
as List<VlcDataItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [NewVlcListResponse].
extension NewVlcListResponsePatterns on NewVlcListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewVlcListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewVlcListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewVlcListResponse value)  $default,){
final _that = this;
switch (_that) {
case _NewVlcListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewVlcListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _NewVlcListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLCData')  List<VlcDataItem>? vlcData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewVlcListResponse() when $default != null:
return $default(_that.vlcData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLCData')  List<VlcDataItem>? vlcData)  $default,) {final _that = this;
switch (_that) {
case _NewVlcListResponse():
return $default(_that.vlcData);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VLCData')  List<VlcDataItem>? vlcData)?  $default,) {final _that = this;
switch (_that) {
case _NewVlcListResponse() when $default != null:
return $default(_that.vlcData);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _NewVlcListResponse implements NewVlcListResponse {
  const _NewVlcListResponse({@JsonKey(name: 'VLCData') final  List<VlcDataItem>? vlcData}): _vlcData = vlcData;
  factory _NewVlcListResponse.fromJson(Map<String, dynamic> json) => _$NewVlcListResponseFromJson(json);

 final  List<VlcDataItem>? _vlcData;
@override@JsonKey(name: 'VLCData') List<VlcDataItem>? get vlcData {
  final value = _vlcData;
  if (value == null) return null;
  if (_vlcData is EqualUnmodifiableListView) return _vlcData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of NewVlcListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewVlcListResponseCopyWith<_NewVlcListResponse> get copyWith => __$NewVlcListResponseCopyWithImpl<_NewVlcListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NewVlcListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewVlcListResponse&&const DeepCollectionEquality().equals(other._vlcData, _vlcData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_vlcData));

@override
String toString() {
  return 'NewVlcListResponse(vlcData: $vlcData)';
}


}

/// @nodoc
abstract mixin class _$NewVlcListResponseCopyWith<$Res> implements $NewVlcListResponseCopyWith<$Res> {
  factory _$NewVlcListResponseCopyWith(_NewVlcListResponse value, $Res Function(_NewVlcListResponse) _then) = __$NewVlcListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VLCData') List<VlcDataItem>? vlcData
});




}
/// @nodoc
class __$NewVlcListResponseCopyWithImpl<$Res>
    implements _$NewVlcListResponseCopyWith<$Res> {
  __$NewVlcListResponseCopyWithImpl(this._self, this._then);

  final _NewVlcListResponse _self;
  final $Res Function(_NewVlcListResponse) _then;

/// Create a copy of NewVlcListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vlcData = freezed,}) {
  return _then(_NewVlcListResponse(
vlcData: freezed == vlcData ? _self._vlcData : vlcData // ignore: cast_nullable_to_non_nullable
as List<VlcDataItem>?,
  ));
}


}


/// @nodoc
mixin _$VlcListAllResponse {

@JsonKey(name: 'GetVLCListWithALL') List<VlcDataItem>? get vlcList;
/// Create a copy of VlcListAllResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VlcListAllResponseCopyWith<VlcListAllResponse> get copyWith => _$VlcListAllResponseCopyWithImpl<VlcListAllResponse>(this as VlcListAllResponse, _$identity);

  /// Serializes this VlcListAllResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VlcListAllResponse&&const DeepCollectionEquality().equals(other.vlcList, vlcList));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(vlcList));

@override
String toString() {
  return 'VlcListAllResponse(vlcList: $vlcList)';
}


}

/// @nodoc
abstract mixin class $VlcListAllResponseCopyWith<$Res>  {
  factory $VlcListAllResponseCopyWith(VlcListAllResponse value, $Res Function(VlcListAllResponse) _then) = _$VlcListAllResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetVLCListWithALL') List<VlcDataItem>? vlcList
});




}
/// @nodoc
class _$VlcListAllResponseCopyWithImpl<$Res>
    implements $VlcListAllResponseCopyWith<$Res> {
  _$VlcListAllResponseCopyWithImpl(this._self, this._then);

  final VlcListAllResponse _self;
  final $Res Function(VlcListAllResponse) _then;

/// Create a copy of VlcListAllResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vlcList = freezed,}) {
  return _then(_self.copyWith(
vlcList: freezed == vlcList ? _self.vlcList : vlcList // ignore: cast_nullable_to_non_nullable
as List<VlcDataItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [VlcListAllResponse].
extension VlcListAllResponsePatterns on VlcListAllResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VlcListAllResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VlcListAllResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VlcListAllResponse value)  $default,){
final _that = this;
switch (_that) {
case _VlcListAllResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VlcListAllResponse value)?  $default,){
final _that = this;
switch (_that) {
case _VlcListAllResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetVLCListWithALL')  List<VlcDataItem>? vlcList)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VlcListAllResponse() when $default != null:
return $default(_that.vlcList);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetVLCListWithALL')  List<VlcDataItem>? vlcList)  $default,) {final _that = this;
switch (_that) {
case _VlcListAllResponse():
return $default(_that.vlcList);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetVLCListWithALL')  List<VlcDataItem>? vlcList)?  $default,) {final _that = this;
switch (_that) {
case _VlcListAllResponse() when $default != null:
return $default(_that.vlcList);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _VlcListAllResponse implements VlcListAllResponse {
  const _VlcListAllResponse({@JsonKey(name: 'GetVLCListWithALL') final  List<VlcDataItem>? vlcList}): _vlcList = vlcList;
  factory _VlcListAllResponse.fromJson(Map<String, dynamic> json) => _$VlcListAllResponseFromJson(json);

 final  List<VlcDataItem>? _vlcList;
@override@JsonKey(name: 'GetVLCListWithALL') List<VlcDataItem>? get vlcList {
  final value = _vlcList;
  if (value == null) return null;
  if (_vlcList is EqualUnmodifiableListView) return _vlcList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of VlcListAllResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VlcListAllResponseCopyWith<_VlcListAllResponse> get copyWith => __$VlcListAllResponseCopyWithImpl<_VlcListAllResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VlcListAllResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VlcListAllResponse&&const DeepCollectionEquality().equals(other._vlcList, _vlcList));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_vlcList));

@override
String toString() {
  return 'VlcListAllResponse(vlcList: $vlcList)';
}


}

/// @nodoc
abstract mixin class _$VlcListAllResponseCopyWith<$Res> implements $VlcListAllResponseCopyWith<$Res> {
  factory _$VlcListAllResponseCopyWith(_VlcListAllResponse value, $Res Function(_VlcListAllResponse) _then) = __$VlcListAllResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetVLCListWithALL') List<VlcDataItem>? vlcList
});




}
/// @nodoc
class __$VlcListAllResponseCopyWithImpl<$Res>
    implements _$VlcListAllResponseCopyWith<$Res> {
  __$VlcListAllResponseCopyWithImpl(this._self, this._then);

  final _VlcListAllResponse _self;
  final $Res Function(_VlcListAllResponse) _then;

/// Create a copy of VlcListAllResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vlcList = freezed,}) {
  return _then(_VlcListAllResponse(
vlcList: freezed == vlcList ? _self._vlcList : vlcList // ignore: cast_nullable_to_non_nullable
as List<VlcDataItem>?,
  ));
}


}


/// @nodoc
mixin _$VlcDataItem {

@JsonKey(name: 'VLC_Code') String? get vlcCode;@JsonKey(name: 'VSP_Code') String? get vspCode;@JsonKey(name: 'VLC_Code_VLC_Uploader') String? get vlcCodeUploader;@JsonKey(name: 'VSP_Name') String? get vspName;@JsonKey(name: 'VLC_Name') String? get vlcName;@JsonKey(name: 'Latitude') String? get latitude;@JsonKey(name: 'Longitude') String? get longitude;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'MCC') String? get mcc;@JsonKey(name: 'MCC_NAME') String? get mccName;
/// Create a copy of VlcDataItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VlcDataItemCopyWith<VlcDataItem> get copyWith => _$VlcDataItemCopyWithImpl<VlcDataItem>(this as VlcDataItem, _$identity);

  /// Serializes this VlcDataItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VlcDataItem&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vspCode, vspCode) || other.vspCode == vspCode)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vspName, vspName) || other.vspName == vspName)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.result, result) || other.result == result)&&(identical(other.mcc, mcc) || other.mcc == mcc)&&(identical(other.mccName, mccName) || other.mccName == mccName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vlcCode,vspCode,vlcCodeUploader,vspName,vlcName,latitude,longitude,result,mcc,mccName);

@override
String toString() {
  return 'VlcDataItem(vlcCode: $vlcCode, vspCode: $vspCode, vlcCodeUploader: $vlcCodeUploader, vspName: $vspName, vlcName: $vlcName, latitude: $latitude, longitude: $longitude, result: $result, mcc: $mcc, mccName: $mccName)';
}


}

/// @nodoc
abstract mixin class $VlcDataItemCopyWith<$Res>  {
  factory $VlcDataItemCopyWith(VlcDataItem value, $Res Function(VlcDataItem) _then) = _$VlcDataItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VSP_Code') String? vspCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'VSP_Name') String? vspName,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Latitude') String? latitude,@JsonKey(name: 'Longitude') String? longitude,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'MCC') String? mcc,@JsonKey(name: 'MCC_NAME') String? mccName
});




}
/// @nodoc
class _$VlcDataItemCopyWithImpl<$Res>
    implements $VlcDataItemCopyWith<$Res> {
  _$VlcDataItemCopyWithImpl(this._self, this._then);

  final VlcDataItem _self;
  final $Res Function(VlcDataItem) _then;

/// Create a copy of VlcDataItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vlcCode = freezed,Object? vspCode = freezed,Object? vlcCodeUploader = freezed,Object? vspName = freezed,Object? vlcName = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? result = freezed,Object? mcc = freezed,Object? mccName = freezed,}) {
  return _then(_self.copyWith(
vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vspCode: freezed == vspCode ? _self.vspCode : vspCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vspName: freezed == vspName ? _self.vspName : vspName // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,mcc: freezed == mcc ? _self.mcc : mcc // ignore: cast_nullable_to_non_nullable
as String?,mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VlcDataItem].
extension VlcDataItemPatterns on VlcDataItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VlcDataItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VlcDataItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VlcDataItem value)  $default,){
final _that = this;
switch (_that) {
case _VlcDataItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VlcDataItem value)?  $default,){
final _that = this;
switch (_that) {
case _VlcDataItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VSP_Code')  String? vspCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VSP_Name')  String? vspName, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Latitude')  String? latitude, @JsonKey(name: 'Longitude')  String? longitude, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'MCC_NAME')  String? mccName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VlcDataItem() when $default != null:
return $default(_that.vlcCode,_that.vspCode,_that.vlcCodeUploader,_that.vspName,_that.vlcName,_that.latitude,_that.longitude,_that.result,_that.mcc,_that.mccName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VSP_Code')  String? vspCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VSP_Name')  String? vspName, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Latitude')  String? latitude, @JsonKey(name: 'Longitude')  String? longitude, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'MCC_NAME')  String? mccName)  $default,) {final _that = this;
switch (_that) {
case _VlcDataItem():
return $default(_that.vlcCode,_that.vspCode,_that.vlcCodeUploader,_that.vspName,_that.vlcName,_that.latitude,_that.longitude,_that.result,_that.mcc,_that.mccName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VSP_Code')  String? vspCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VSP_Name')  String? vspName, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Latitude')  String? latitude, @JsonKey(name: 'Longitude')  String? longitude, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'MCC_NAME')  String? mccName)?  $default,) {final _that = this;
switch (_that) {
case _VlcDataItem() when $default != null:
return $default(_that.vlcCode,_that.vspCode,_that.vlcCodeUploader,_that.vspName,_that.vlcName,_that.latitude,_that.longitude,_that.result,_that.mcc,_that.mccName);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _VlcDataItem implements VlcDataItem {
  const _VlcDataItem({@JsonKey(name: 'VLC_Code') this.vlcCode, @JsonKey(name: 'VSP_Code') this.vspCode, @JsonKey(name: 'VLC_Code_VLC_Uploader') this.vlcCodeUploader, @JsonKey(name: 'VSP_Name') this.vspName, @JsonKey(name: 'VLC_Name') this.vlcName, @JsonKey(name: 'Latitude') this.latitude, @JsonKey(name: 'Longitude') this.longitude, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'MCC') this.mcc, @JsonKey(name: 'MCC_NAME') this.mccName});
  factory _VlcDataItem.fromJson(Map<String, dynamic> json) => _$VlcDataItemFromJson(json);

@override@JsonKey(name: 'VLC_Code') final  String? vlcCode;
@override@JsonKey(name: 'VSP_Code') final  String? vspCode;
@override@JsonKey(name: 'VLC_Code_VLC_Uploader') final  String? vlcCodeUploader;
@override@JsonKey(name: 'VSP_Name') final  String? vspName;
@override@JsonKey(name: 'VLC_Name') final  String? vlcName;
@override@JsonKey(name: 'Latitude') final  String? latitude;
@override@JsonKey(name: 'Longitude') final  String? longitude;
@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'MCC') final  String? mcc;
@override@JsonKey(name: 'MCC_NAME') final  String? mccName;

/// Create a copy of VlcDataItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VlcDataItemCopyWith<_VlcDataItem> get copyWith => __$VlcDataItemCopyWithImpl<_VlcDataItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VlcDataItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VlcDataItem&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vspCode, vspCode) || other.vspCode == vspCode)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vspName, vspName) || other.vspName == vspName)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.result, result) || other.result == result)&&(identical(other.mcc, mcc) || other.mcc == mcc)&&(identical(other.mccName, mccName) || other.mccName == mccName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vlcCode,vspCode,vlcCodeUploader,vspName,vlcName,latitude,longitude,result,mcc,mccName);

@override
String toString() {
  return 'VlcDataItem(vlcCode: $vlcCode, vspCode: $vspCode, vlcCodeUploader: $vlcCodeUploader, vspName: $vspName, vlcName: $vlcName, latitude: $latitude, longitude: $longitude, result: $result, mcc: $mcc, mccName: $mccName)';
}


}

/// @nodoc
abstract mixin class _$VlcDataItemCopyWith<$Res> implements $VlcDataItemCopyWith<$Res> {
  factory _$VlcDataItemCopyWith(_VlcDataItem value, $Res Function(_VlcDataItem) _then) = __$VlcDataItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VSP_Code') String? vspCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'VSP_Name') String? vspName,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Latitude') String? latitude,@JsonKey(name: 'Longitude') String? longitude,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'MCC') String? mcc,@JsonKey(name: 'MCC_NAME') String? mccName
});




}
/// @nodoc
class __$VlcDataItemCopyWithImpl<$Res>
    implements _$VlcDataItemCopyWith<$Res> {
  __$VlcDataItemCopyWithImpl(this._self, this._then);

  final _VlcDataItem _self;
  final $Res Function(_VlcDataItem) _then;

/// Create a copy of VlcDataItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vlcCode = freezed,Object? vspCode = freezed,Object? vlcCodeUploader = freezed,Object? vspName = freezed,Object? vlcName = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? result = freezed,Object? mcc = freezed,Object? mccName = freezed,}) {
  return _then(_VlcDataItem(
vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vspCode: freezed == vspCode ? _self.vspCode : vspCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vspName: freezed == vspName ? _self.vspName : vspName // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,mcc: freezed == mcc ? _self.mcc : mcc // ignore: cast_nullable_to_non_nullable
as String?,mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
