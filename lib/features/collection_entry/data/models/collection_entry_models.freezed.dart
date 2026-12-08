// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collection_entry_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShiftListResponse {

@JsonKey(name: 'VLCData') List<ShiftVlcItem>? get vlcData;
/// Create a copy of ShiftListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShiftListResponseCopyWith<ShiftListResponse> get copyWith => _$ShiftListResponseCopyWithImpl<ShiftListResponse>(this as ShiftListResponse, _$identity);

  /// Serializes this ShiftListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShiftListResponse&&const DeepCollectionEquality().equals(other.vlcData, vlcData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(vlcData));

@override
String toString() {
  return 'ShiftListResponse(vlcData: $vlcData)';
}


}

/// @nodoc
abstract mixin class $ShiftListResponseCopyWith<$Res>  {
  factory $ShiftListResponseCopyWith(ShiftListResponse value, $Res Function(ShiftListResponse) _then) = _$ShiftListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VLCData') List<ShiftVlcItem>? vlcData
});




}
/// @nodoc
class _$ShiftListResponseCopyWithImpl<$Res>
    implements $ShiftListResponseCopyWith<$Res> {
  _$ShiftListResponseCopyWithImpl(this._self, this._then);

  final ShiftListResponse _self;
  final $Res Function(ShiftListResponse) _then;

/// Create a copy of ShiftListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vlcData = freezed,}) {
  return _then(_self.copyWith(
vlcData: freezed == vlcData ? _self.vlcData : vlcData // ignore: cast_nullable_to_non_nullable
as List<ShiftVlcItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShiftListResponse].
extension ShiftListResponsePatterns on ShiftListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShiftListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShiftListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShiftListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ShiftListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShiftListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ShiftListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLCData')  List<ShiftVlcItem>? vlcData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShiftListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLCData')  List<ShiftVlcItem>? vlcData)  $default,) {final _that = this;
switch (_that) {
case _ShiftListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VLCData')  List<ShiftVlcItem>? vlcData)?  $default,) {final _that = this;
switch (_that) {
case _ShiftListResponse() when $default != null:
return $default(_that.vlcData);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ShiftListResponse implements ShiftListResponse {
  const _ShiftListResponse({@JsonKey(name: 'VLCData') final  List<ShiftVlcItem>? vlcData}): _vlcData = vlcData;
  factory _ShiftListResponse.fromJson(Map<String, dynamic> json) => _$ShiftListResponseFromJson(json);

 final  List<ShiftVlcItem>? _vlcData;
@override@JsonKey(name: 'VLCData') List<ShiftVlcItem>? get vlcData {
  final value = _vlcData;
  if (value == null) return null;
  if (_vlcData is EqualUnmodifiableListView) return _vlcData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ShiftListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftListResponseCopyWith<_ShiftListResponse> get copyWith => __$ShiftListResponseCopyWithImpl<_ShiftListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShiftListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftListResponse&&const DeepCollectionEquality().equals(other._vlcData, _vlcData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_vlcData));

@override
String toString() {
  return 'ShiftListResponse(vlcData: $vlcData)';
}


}

/// @nodoc
abstract mixin class _$ShiftListResponseCopyWith<$Res> implements $ShiftListResponseCopyWith<$Res> {
  factory _$ShiftListResponseCopyWith(_ShiftListResponse value, $Res Function(_ShiftListResponse) _then) = __$ShiftListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VLCData') List<ShiftVlcItem>? vlcData
});




}
/// @nodoc
class __$ShiftListResponseCopyWithImpl<$Res>
    implements _$ShiftListResponseCopyWith<$Res> {
  __$ShiftListResponseCopyWithImpl(this._self, this._then);

  final _ShiftListResponse _self;
  final $Res Function(_ShiftListResponse) _then;

/// Create a copy of ShiftListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vlcData = freezed,}) {
  return _then(_ShiftListResponse(
vlcData: freezed == vlcData ? _self._vlcData : vlcData // ignore: cast_nullable_to_non_nullable
as List<ShiftVlcItem>?,
  ));
}


}


/// @nodoc
mixin _$ShiftVlcItem {

@JsonKey(name: 'VLC_Code') String? get vlcCode;@JsonKey(name: 'VLC_Code_VLC_Uploader') String? get vlcCodeUploader;@JsonKey(name: 'IShift') String? get iShift;@JsonKey(name: 'VLC_Name') String? get vlcName;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'Fat') String? get fat;@JsonKey(name: 'Snf') String? get snf;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ShiftVlcItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShiftVlcItemCopyWith<ShiftVlcItem> get copyWith => _$ShiftVlcItemCopyWithImpl<ShiftVlcItem>(this as ShiftVlcItem, _$identity);

  /// Serializes this ShiftVlcItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShiftVlcItem&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.iShift, iShift) || other.iShift == iShift)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vlcCode,vlcCodeUploader,iShift,vlcName,qty,fat,snf,result);

@override
String toString() {
  return 'ShiftVlcItem(vlcCode: $vlcCode, vlcCodeUploader: $vlcCodeUploader, iShift: $iShift, vlcName: $vlcName, qty: $qty, fat: $fat, snf: $snf, result: $result)';
}


}

/// @nodoc
abstract mixin class $ShiftVlcItemCopyWith<$Res>  {
  factory $ShiftVlcItemCopyWith(ShiftVlcItem value, $Res Function(ShiftVlcItem) _then) = _$ShiftVlcItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'IShift') String? iShift,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Fat') String? fat,@JsonKey(name: 'Snf') String? snf,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ShiftVlcItemCopyWithImpl<$Res>
    implements $ShiftVlcItemCopyWith<$Res> {
  _$ShiftVlcItemCopyWithImpl(this._self, this._then);

  final ShiftVlcItem _self;
  final $Res Function(ShiftVlcItem) _then;

/// Create a copy of ShiftVlcItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vlcCode = freezed,Object? vlcCodeUploader = freezed,Object? iShift = freezed,Object? vlcName = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,iShift: freezed == iShift ? _self.iShift : iShift // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShiftVlcItem].
extension ShiftVlcItemPatterns on ShiftVlcItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShiftVlcItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShiftVlcItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShiftVlcItem value)  $default,){
final _that = this;
switch (_that) {
case _ShiftVlcItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShiftVlcItem value)?  $default,){
final _that = this;
switch (_that) {
case _ShiftVlcItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'IShift')  String? iShift, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Fat')  String? fat, @JsonKey(name: 'Snf')  String? snf, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShiftVlcItem() when $default != null:
return $default(_that.vlcCode,_that.vlcCodeUploader,_that.iShift,_that.vlcName,_that.qty,_that.fat,_that.snf,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'IShift')  String? iShift, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Fat')  String? fat, @JsonKey(name: 'Snf')  String? snf, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ShiftVlcItem():
return $default(_that.vlcCode,_that.vlcCodeUploader,_that.iShift,_that.vlcName,_that.qty,_that.fat,_that.snf,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'IShift')  String? iShift, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Fat')  String? fat, @JsonKey(name: 'Snf')  String? snf, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ShiftVlcItem() when $default != null:
return $default(_that.vlcCode,_that.vlcCodeUploader,_that.iShift,_that.vlcName,_that.qty,_that.fat,_that.snf,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ShiftVlcItem implements ShiftVlcItem {
  const _ShiftVlcItem({@JsonKey(name: 'VLC_Code') this.vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader') this.vlcCodeUploader, @JsonKey(name: 'IShift') this.iShift, @JsonKey(name: 'VLC_Name') this.vlcName, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'Fat') this.fat, @JsonKey(name: 'Snf') this.snf, @JsonKey(name: 'Result') this.result});
  factory _ShiftVlcItem.fromJson(Map<String, dynamic> json) => _$ShiftVlcItemFromJson(json);

@override@JsonKey(name: 'VLC_Code') final  String? vlcCode;
@override@JsonKey(name: 'VLC_Code_VLC_Uploader') final  String? vlcCodeUploader;
@override@JsonKey(name: 'IShift') final  String? iShift;
@override@JsonKey(name: 'VLC_Name') final  String? vlcName;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'Fat') final  String? fat;
@override@JsonKey(name: 'Snf') final  String? snf;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ShiftVlcItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftVlcItemCopyWith<_ShiftVlcItem> get copyWith => __$ShiftVlcItemCopyWithImpl<_ShiftVlcItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShiftVlcItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftVlcItem&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.iShift, iShift) || other.iShift == iShift)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vlcCode,vlcCodeUploader,iShift,vlcName,qty,fat,snf,result);

@override
String toString() {
  return 'ShiftVlcItem(vlcCode: $vlcCode, vlcCodeUploader: $vlcCodeUploader, iShift: $iShift, vlcName: $vlcName, qty: $qty, fat: $fat, snf: $snf, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ShiftVlcItemCopyWith<$Res> implements $ShiftVlcItemCopyWith<$Res> {
  factory _$ShiftVlcItemCopyWith(_ShiftVlcItem value, $Res Function(_ShiftVlcItem) _then) = __$ShiftVlcItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'IShift') String? iShift,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Fat') String? fat,@JsonKey(name: 'Snf') String? snf,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ShiftVlcItemCopyWithImpl<$Res>
    implements _$ShiftVlcItemCopyWith<$Res> {
  __$ShiftVlcItemCopyWithImpl(this._self, this._then);

  final _ShiftVlcItem _self;
  final $Res Function(_ShiftVlcItem) _then;

/// Create a copy of ShiftVlcItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vlcCode = freezed,Object? vlcCodeUploader = freezed,Object? iShift = freezed,Object? vlcName = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? result = freezed,}) {
  return _then(_ShiftVlcItem(
vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,iShift: freezed == iShift ? _self.iShift : iShift // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$VlcListOtherResponse {

@JsonKey(name: 'VLCData') List<VlcListOtherItem>? get vlcData;
/// Create a copy of VlcListOtherResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VlcListOtherResponseCopyWith<VlcListOtherResponse> get copyWith => _$VlcListOtherResponseCopyWithImpl<VlcListOtherResponse>(this as VlcListOtherResponse, _$identity);

  /// Serializes this VlcListOtherResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VlcListOtherResponse&&const DeepCollectionEquality().equals(other.vlcData, vlcData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(vlcData));

@override
String toString() {
  return 'VlcListOtherResponse(vlcData: $vlcData)';
}


}

/// @nodoc
abstract mixin class $VlcListOtherResponseCopyWith<$Res>  {
  factory $VlcListOtherResponseCopyWith(VlcListOtherResponse value, $Res Function(VlcListOtherResponse) _then) = _$VlcListOtherResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VLCData') List<VlcListOtherItem>? vlcData
});




}
/// @nodoc
class _$VlcListOtherResponseCopyWithImpl<$Res>
    implements $VlcListOtherResponseCopyWith<$Res> {
  _$VlcListOtherResponseCopyWithImpl(this._self, this._then);

  final VlcListOtherResponse _self;
  final $Res Function(VlcListOtherResponse) _then;

/// Create a copy of VlcListOtherResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vlcData = freezed,}) {
  return _then(_self.copyWith(
vlcData: freezed == vlcData ? _self.vlcData : vlcData // ignore: cast_nullable_to_non_nullable
as List<VlcListOtherItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [VlcListOtherResponse].
extension VlcListOtherResponsePatterns on VlcListOtherResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VlcListOtherResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VlcListOtherResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VlcListOtherResponse value)  $default,){
final _that = this;
switch (_that) {
case _VlcListOtherResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VlcListOtherResponse value)?  $default,){
final _that = this;
switch (_that) {
case _VlcListOtherResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLCData')  List<VlcListOtherItem>? vlcData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VlcListOtherResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLCData')  List<VlcListOtherItem>? vlcData)  $default,) {final _that = this;
switch (_that) {
case _VlcListOtherResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VLCData')  List<VlcListOtherItem>? vlcData)?  $default,) {final _that = this;
switch (_that) {
case _VlcListOtherResponse() when $default != null:
return $default(_that.vlcData);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _VlcListOtherResponse implements VlcListOtherResponse {
  const _VlcListOtherResponse({@JsonKey(name: 'VLCData') final  List<VlcListOtherItem>? vlcData}): _vlcData = vlcData;
  factory _VlcListOtherResponse.fromJson(Map<String, dynamic> json) => _$VlcListOtherResponseFromJson(json);

 final  List<VlcListOtherItem>? _vlcData;
@override@JsonKey(name: 'VLCData') List<VlcListOtherItem>? get vlcData {
  final value = _vlcData;
  if (value == null) return null;
  if (_vlcData is EqualUnmodifiableListView) return _vlcData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of VlcListOtherResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VlcListOtherResponseCopyWith<_VlcListOtherResponse> get copyWith => __$VlcListOtherResponseCopyWithImpl<_VlcListOtherResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VlcListOtherResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VlcListOtherResponse&&const DeepCollectionEquality().equals(other._vlcData, _vlcData));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_vlcData));

@override
String toString() {
  return 'VlcListOtherResponse(vlcData: $vlcData)';
}


}

/// @nodoc
abstract mixin class _$VlcListOtherResponseCopyWith<$Res> implements $VlcListOtherResponseCopyWith<$Res> {
  factory _$VlcListOtherResponseCopyWith(_VlcListOtherResponse value, $Res Function(_VlcListOtherResponse) _then) = __$VlcListOtherResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VLCData') List<VlcListOtherItem>? vlcData
});




}
/// @nodoc
class __$VlcListOtherResponseCopyWithImpl<$Res>
    implements _$VlcListOtherResponseCopyWith<$Res> {
  __$VlcListOtherResponseCopyWithImpl(this._self, this._then);

  final _VlcListOtherResponse _self;
  final $Res Function(_VlcListOtherResponse) _then;

/// Create a copy of VlcListOtherResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vlcData = freezed,}) {
  return _then(_VlcListOtherResponse(
vlcData: freezed == vlcData ? _self._vlcData : vlcData // ignore: cast_nullable_to_non_nullable
as List<VlcListOtherItem>?,
  ));
}


}


/// @nodoc
mixin _$VlcListOtherItem {

@JsonKey(name: 'VLC_Code') String? get vlcCode;@JsonKey(name: 'VSP_Code') String? get vspCode;@JsonKey(name: 'MCC_NAME') String? get mccName;@JsonKey(name: 'VLC_Code_VLC_Uploader') String? get vlcCodeUploader;@JsonKey(name: 'VSP_Name') String? get vspName;@JsonKey(name: 'MCC') String? get mcc;@JsonKey(name: 'VLC_Name') String? get vlcName;@JsonKey(name: 'Result') String? get result;
/// Create a copy of VlcListOtherItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VlcListOtherItemCopyWith<VlcListOtherItem> get copyWith => _$VlcListOtherItemCopyWithImpl<VlcListOtherItem>(this as VlcListOtherItem, _$identity);

  /// Serializes this VlcListOtherItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VlcListOtherItem&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vspCode, vspCode) || other.vspCode == vspCode)&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vspName, vspName) || other.vspName == vspName)&&(identical(other.mcc, mcc) || other.mcc == mcc)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vlcCode,vspCode,mccName,vlcCodeUploader,vspName,mcc,vlcName,result);

@override
String toString() {
  return 'VlcListOtherItem(vlcCode: $vlcCode, vspCode: $vspCode, mccName: $mccName, vlcCodeUploader: $vlcCodeUploader, vspName: $vspName, mcc: $mcc, vlcName: $vlcName, result: $result)';
}


}

/// @nodoc
abstract mixin class $VlcListOtherItemCopyWith<$Res>  {
  factory $VlcListOtherItemCopyWith(VlcListOtherItem value, $Res Function(VlcListOtherItem) _then) = _$VlcListOtherItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VSP_Code') String? vspCode,@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'VSP_Name') String? vspName,@JsonKey(name: 'MCC') String? mcc,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$VlcListOtherItemCopyWithImpl<$Res>
    implements $VlcListOtherItemCopyWith<$Res> {
  _$VlcListOtherItemCopyWithImpl(this._self, this._then);

  final VlcListOtherItem _self;
  final $Res Function(VlcListOtherItem) _then;

/// Create a copy of VlcListOtherItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vlcCode = freezed,Object? vspCode = freezed,Object? mccName = freezed,Object? vlcCodeUploader = freezed,Object? vspName = freezed,Object? mcc = freezed,Object? vlcName = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vspCode: freezed == vspCode ? _self.vspCode : vspCode // ignore: cast_nullable_to_non_nullable
as String?,mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vspName: freezed == vspName ? _self.vspName : vspName // ignore: cast_nullable_to_non_nullable
as String?,mcc: freezed == mcc ? _self.mcc : mcc // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VlcListOtherItem].
extension VlcListOtherItemPatterns on VlcListOtherItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VlcListOtherItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VlcListOtherItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VlcListOtherItem value)  $default,){
final _that = this;
switch (_that) {
case _VlcListOtherItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VlcListOtherItem value)?  $default,){
final _that = this;
switch (_that) {
case _VlcListOtherItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VSP_Code')  String? vspCode, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VSP_Name')  String? vspName, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VlcListOtherItem() when $default != null:
return $default(_that.vlcCode,_that.vspCode,_that.mccName,_that.vlcCodeUploader,_that.vspName,_that.mcc,_that.vlcName,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VSP_Code')  String? vspCode, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VSP_Name')  String? vspName, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _VlcListOtherItem():
return $default(_that.vlcCode,_that.vspCode,_that.mccName,_that.vlcCodeUploader,_that.vspName,_that.mcc,_that.vlcName,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VSP_Code')  String? vspCode, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VSP_Name')  String? vspName, @JsonKey(name: 'MCC')  String? mcc, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _VlcListOtherItem() when $default != null:
return $default(_that.vlcCode,_that.vspCode,_that.mccName,_that.vlcCodeUploader,_that.vspName,_that.mcc,_that.vlcName,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _VlcListOtherItem implements VlcListOtherItem {
  const _VlcListOtherItem({@JsonKey(name: 'VLC_Code') this.vlcCode, @JsonKey(name: 'VSP_Code') this.vspCode, @JsonKey(name: 'MCC_NAME') this.mccName, @JsonKey(name: 'VLC_Code_VLC_Uploader') this.vlcCodeUploader, @JsonKey(name: 'VSP_Name') this.vspName, @JsonKey(name: 'MCC') this.mcc, @JsonKey(name: 'VLC_Name') this.vlcName, @JsonKey(name: 'Result') this.result});
  factory _VlcListOtherItem.fromJson(Map<String, dynamic> json) => _$VlcListOtherItemFromJson(json);

@override@JsonKey(name: 'VLC_Code') final  String? vlcCode;
@override@JsonKey(name: 'VSP_Code') final  String? vspCode;
@override@JsonKey(name: 'MCC_NAME') final  String? mccName;
@override@JsonKey(name: 'VLC_Code_VLC_Uploader') final  String? vlcCodeUploader;
@override@JsonKey(name: 'VSP_Name') final  String? vspName;
@override@JsonKey(name: 'MCC') final  String? mcc;
@override@JsonKey(name: 'VLC_Name') final  String? vlcName;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of VlcListOtherItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VlcListOtherItemCopyWith<_VlcListOtherItem> get copyWith => __$VlcListOtherItemCopyWithImpl<_VlcListOtherItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VlcListOtherItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VlcListOtherItem&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vspCode, vspCode) || other.vspCode == vspCode)&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vspName, vspName) || other.vspName == vspName)&&(identical(other.mcc, mcc) || other.mcc == mcc)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vlcCode,vspCode,mccName,vlcCodeUploader,vspName,mcc,vlcName,result);

@override
String toString() {
  return 'VlcListOtherItem(vlcCode: $vlcCode, vspCode: $vspCode, mccName: $mccName, vlcCodeUploader: $vlcCodeUploader, vspName: $vspName, mcc: $mcc, vlcName: $vlcName, result: $result)';
}


}

/// @nodoc
abstract mixin class _$VlcListOtherItemCopyWith<$Res> implements $VlcListOtherItemCopyWith<$Res> {
  factory _$VlcListOtherItemCopyWith(_VlcListOtherItem value, $Res Function(_VlcListOtherItem) _then) = __$VlcListOtherItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VSP_Code') String? vspCode,@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'VSP_Name') String? vspName,@JsonKey(name: 'MCC') String? mcc,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$VlcListOtherItemCopyWithImpl<$Res>
    implements _$VlcListOtherItemCopyWith<$Res> {
  __$VlcListOtherItemCopyWithImpl(this._self, this._then);

  final _VlcListOtherItem _self;
  final $Res Function(_VlcListOtherItem) _then;

/// Create a copy of VlcListOtherItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vlcCode = freezed,Object? vspCode = freezed,Object? mccName = freezed,Object? vlcCodeUploader = freezed,Object? vspName = freezed,Object? mcc = freezed,Object? vlcName = freezed,Object? result = freezed,}) {
  return _then(_VlcListOtherItem(
vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vspCode: freezed == vspCode ? _self.vspCode : vspCode // ignore: cast_nullable_to_non_nullable
as String?,mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vspName: freezed == vspName ? _self.vspName : vspName // ignore: cast_nullable_to_non_nullable
as String?,mcc: freezed == mcc ? _self.mcc : mcc // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsMobileGetResponse {

@JsonKey(name: 'Loving') List<DcsMobileLoving>? get loving;
/// Create a copy of DcsMobileGetResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsMobileGetResponseCopyWith<DcsMobileGetResponse> get copyWith => _$DcsMobileGetResponseCopyWithImpl<DcsMobileGetResponse>(this as DcsMobileGetResponse, _$identity);

  /// Serializes this DcsMobileGetResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsMobileGetResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'DcsMobileGetResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $DcsMobileGetResponseCopyWith<$Res>  {
  factory $DcsMobileGetResponseCopyWith(DcsMobileGetResponse value, $Res Function(DcsMobileGetResponse) _then) = _$DcsMobileGetResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<DcsMobileLoving>? loving
});




}
/// @nodoc
class _$DcsMobileGetResponseCopyWithImpl<$Res>
    implements $DcsMobileGetResponseCopyWith<$Res> {
  _$DcsMobileGetResponseCopyWithImpl(this._self, this._then);

  final DcsMobileGetResponse _self;
  final $Res Function(DcsMobileGetResponse) _then;

/// Create a copy of DcsMobileGetResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<DcsMobileLoving>?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsMobileGetResponse].
extension DcsMobileGetResponsePatterns on DcsMobileGetResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsMobileGetResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsMobileGetResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsMobileGetResponse value)  $default,){
final _that = this;
switch (_that) {
case _DcsMobileGetResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsMobileGetResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DcsMobileGetResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DcsMobileLoving>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsMobileGetResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DcsMobileLoving>? loving)  $default,) {final _that = this;
switch (_that) {
case _DcsMobileGetResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<DcsMobileLoving>? loving)?  $default,) {final _that = this;
switch (_that) {
case _DcsMobileGetResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsMobileGetResponse implements DcsMobileGetResponse {
  const _DcsMobileGetResponse({@JsonKey(name: 'Loving') final  List<DcsMobileLoving>? loving}): _loving = loving;
  factory _DcsMobileGetResponse.fromJson(Map<String, dynamic> json) => _$DcsMobileGetResponseFromJson(json);

 final  List<DcsMobileLoving>? _loving;
@override@JsonKey(name: 'Loving') List<DcsMobileLoving>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of DcsMobileGetResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsMobileGetResponseCopyWith<_DcsMobileGetResponse> get copyWith => __$DcsMobileGetResponseCopyWithImpl<_DcsMobileGetResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsMobileGetResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsMobileGetResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'DcsMobileGetResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$DcsMobileGetResponseCopyWith<$Res> implements $DcsMobileGetResponseCopyWith<$Res> {
  factory _$DcsMobileGetResponseCopyWith(_DcsMobileGetResponse value, $Res Function(_DcsMobileGetResponse) _then) = __$DcsMobileGetResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<DcsMobileLoving>? loving
});




}
/// @nodoc
class __$DcsMobileGetResponseCopyWithImpl<$Res>
    implements _$DcsMobileGetResponseCopyWith<$Res> {
  __$DcsMobileGetResponseCopyWithImpl(this._self, this._then);

  final _DcsMobileGetResponse _self;
  final $Res Function(_DcsMobileGetResponse) _then;

/// Create a copy of DcsMobileGetResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_DcsMobileGetResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<DcsMobileLoving>?,
  ));
}


}


/// @nodoc
mixin _$DcsMobileLoving {

@JsonKey(name: 'Result') bool? get result;@JsonKey(name: 'Response_DCS') List<DcsMobileRow>? get responseDcs;@JsonKey(name: 'ERROR_Code') String? get errorCode;
/// Create a copy of DcsMobileLoving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsMobileLovingCopyWith<DcsMobileLoving> get copyWith => _$DcsMobileLovingCopyWithImpl<DcsMobileLoving>(this as DcsMobileLoving, _$identity);

  /// Serializes this DcsMobileLoving to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsMobileLoving&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other.responseDcs, responseDcs)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(responseDcs),errorCode);

@override
String toString() {
  return 'DcsMobileLoving(result: $result, responseDcs: $responseDcs, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $DcsMobileLovingCopyWith<$Res>  {
  factory $DcsMobileLovingCopyWith(DcsMobileLoving value, $Res Function(DcsMobileLoving) _then) = _$DcsMobileLovingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'Response_DCS') List<DcsMobileRow>? responseDcs,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class _$DcsMobileLovingCopyWithImpl<$Res>
    implements $DcsMobileLovingCopyWith<$Res> {
  _$DcsMobileLovingCopyWithImpl(this._self, this._then);

  final DcsMobileLoving _self;
  final $Res Function(DcsMobileLoving) _then;

/// Create a copy of DcsMobileLoving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? responseDcs = freezed,Object? errorCode = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,responseDcs: freezed == responseDcs ? _self.responseDcs : responseDcs // ignore: cast_nullable_to_non_nullable
as List<DcsMobileRow>?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsMobileLoving].
extension DcsMobileLovingPatterns on DcsMobileLoving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsMobileLoving value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsMobileLoving() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsMobileLoving value)  $default,){
final _that = this;
switch (_that) {
case _DcsMobileLoving():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsMobileLoving value)?  $default,){
final _that = this;
switch (_that) {
case _DcsMobileLoving() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_DCS')  List<DcsMobileRow>? responseDcs, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsMobileLoving() when $default != null:
return $default(_that.result,_that.responseDcs,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_DCS')  List<DcsMobileRow>? responseDcs, @JsonKey(name: 'ERROR_Code')  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _DcsMobileLoving():
return $default(_that.result,_that.responseDcs,_that.errorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_DCS')  List<DcsMobileRow>? responseDcs, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _DcsMobileLoving() when $default != null:
return $default(_that.result,_that.responseDcs,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsMobileLoving implements DcsMobileLoving {
  const _DcsMobileLoving({@JsonKey(name: 'Result') this.result, @JsonKey(name: 'Response_DCS') final  List<DcsMobileRow>? responseDcs, @JsonKey(name: 'ERROR_Code') this.errorCode}): _responseDcs = responseDcs;
  factory _DcsMobileLoving.fromJson(Map<String, dynamic> json) => _$DcsMobileLovingFromJson(json);

@override@JsonKey(name: 'Result') final  bool? result;
 final  List<DcsMobileRow>? _responseDcs;
@override@JsonKey(name: 'Response_DCS') List<DcsMobileRow>? get responseDcs {
  final value = _responseDcs;
  if (value == null) return null;
  if (_responseDcs is EqualUnmodifiableListView) return _responseDcs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;

/// Create a copy of DcsMobileLoving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsMobileLovingCopyWith<_DcsMobileLoving> get copyWith => __$DcsMobileLovingCopyWithImpl<_DcsMobileLoving>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsMobileLovingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsMobileLoving&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other._responseDcs, _responseDcs)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(_responseDcs),errorCode);

@override
String toString() {
  return 'DcsMobileLoving(result: $result, responseDcs: $responseDcs, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$DcsMobileLovingCopyWith<$Res> implements $DcsMobileLovingCopyWith<$Res> {
  factory _$DcsMobileLovingCopyWith(_DcsMobileLoving value, $Res Function(_DcsMobileLoving) _then) = __$DcsMobileLovingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'Response_DCS') List<DcsMobileRow>? responseDcs,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class __$DcsMobileLovingCopyWithImpl<$Res>
    implements _$DcsMobileLovingCopyWith<$Res> {
  __$DcsMobileLovingCopyWithImpl(this._self, this._then);

  final _DcsMobileLoving _self;
  final $Res Function(_DcsMobileLoving) _then;

/// Create a copy of DcsMobileLoving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? responseDcs = freezed,Object? errorCode = freezed,}) {
  return _then(_DcsMobileLoving(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,responseDcs: freezed == responseDcs ? _self._responseDcs : responseDcs // ignore: cast_nullable_to_non_nullable
as List<DcsMobileRow>?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsMobileRow {

@JsonKey(name: 'IShift') String? get iShift;@JsonKey(name: 'VLC_Code') String? get vlcCode;@JsonKey(name: 'VLC_Code_VLC_Uploader') String? get vlcCodeUploader;@JsonKey(name: 'VLC_Name') String? get vlcName;@JsonKey(name: 'Qty') dynamic get qty;@JsonKey(name: 'FAT') dynamic get fat;@JsonKey(name: 'SNF') dynamic get snf;
/// Create a copy of DcsMobileRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsMobileRowCopyWith<DcsMobileRow> get copyWith => _$DcsMobileRowCopyWithImpl<DcsMobileRow>(this as DcsMobileRow, _$identity);

  /// Serializes this DcsMobileRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsMobileRow&&(identical(other.iShift, iShift) || other.iShift == iShift)&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&const DeepCollectionEquality().equals(other.qty, qty)&&const DeepCollectionEquality().equals(other.fat, fat)&&const DeepCollectionEquality().equals(other.snf, snf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,iShift,vlcCode,vlcCodeUploader,vlcName,const DeepCollectionEquality().hash(qty),const DeepCollectionEquality().hash(fat),const DeepCollectionEquality().hash(snf));

@override
String toString() {
  return 'DcsMobileRow(iShift: $iShift, vlcCode: $vlcCode, vlcCodeUploader: $vlcCodeUploader, vlcName: $vlcName, qty: $qty, fat: $fat, snf: $snf)';
}


}

/// @nodoc
abstract mixin class $DcsMobileRowCopyWith<$Res>  {
  factory $DcsMobileRowCopyWith(DcsMobileRow value, $Res Function(DcsMobileRow) _then) = _$DcsMobileRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'IShift') String? iShift,@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Qty') dynamic qty,@JsonKey(name: 'FAT') dynamic fat,@JsonKey(name: 'SNF') dynamic snf
});




}
/// @nodoc
class _$DcsMobileRowCopyWithImpl<$Res>
    implements $DcsMobileRowCopyWith<$Res> {
  _$DcsMobileRowCopyWithImpl(this._self, this._then);

  final DcsMobileRow _self;
  final $Res Function(DcsMobileRow) _then;

/// Create a copy of DcsMobileRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? iShift = freezed,Object? vlcCode = freezed,Object? vlcCodeUploader = freezed,Object? vlcName = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,}) {
  return _then(_self.copyWith(
iShift: freezed == iShift ? _self.iShift : iShift // ignore: cast_nullable_to_non_nullable
as String?,vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as dynamic,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as dynamic,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsMobileRow].
extension DcsMobileRowPatterns on DcsMobileRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsMobileRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsMobileRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsMobileRow value)  $default,){
final _that = this;
switch (_that) {
case _DcsMobileRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsMobileRow value)?  $default,){
final _that = this;
switch (_that) {
case _DcsMobileRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'IShift')  String? iShift, @JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'FAT')  dynamic fat, @JsonKey(name: 'SNF')  dynamic snf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsMobileRow() when $default != null:
return $default(_that.iShift,_that.vlcCode,_that.vlcCodeUploader,_that.vlcName,_that.qty,_that.fat,_that.snf);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'IShift')  String? iShift, @JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'FAT')  dynamic fat, @JsonKey(name: 'SNF')  dynamic snf)  $default,) {final _that = this;
switch (_that) {
case _DcsMobileRow():
return $default(_that.iShift,_that.vlcCode,_that.vlcCodeUploader,_that.vlcName,_that.qty,_that.fat,_that.snf);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'IShift')  String? iShift, @JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Qty')  dynamic qty, @JsonKey(name: 'FAT')  dynamic fat, @JsonKey(name: 'SNF')  dynamic snf)?  $default,) {final _that = this;
switch (_that) {
case _DcsMobileRow() when $default != null:
return $default(_that.iShift,_that.vlcCode,_that.vlcCodeUploader,_that.vlcName,_that.qty,_that.fat,_that.snf);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsMobileRow implements DcsMobileRow {
  const _DcsMobileRow({@JsonKey(name: 'IShift') this.iShift, @JsonKey(name: 'VLC_Code') this.vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader') this.vlcCodeUploader, @JsonKey(name: 'VLC_Name') this.vlcName, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'FAT') this.fat, @JsonKey(name: 'SNF') this.snf});
  factory _DcsMobileRow.fromJson(Map<String, dynamic> json) => _$DcsMobileRowFromJson(json);

@override@JsonKey(name: 'IShift') final  String? iShift;
@override@JsonKey(name: 'VLC_Code') final  String? vlcCode;
@override@JsonKey(name: 'VLC_Code_VLC_Uploader') final  String? vlcCodeUploader;
@override@JsonKey(name: 'VLC_Name') final  String? vlcName;
@override@JsonKey(name: 'Qty') final  dynamic qty;
@override@JsonKey(name: 'FAT') final  dynamic fat;
@override@JsonKey(name: 'SNF') final  dynamic snf;

/// Create a copy of DcsMobileRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsMobileRowCopyWith<_DcsMobileRow> get copyWith => __$DcsMobileRowCopyWithImpl<_DcsMobileRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsMobileRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsMobileRow&&(identical(other.iShift, iShift) || other.iShift == iShift)&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&const DeepCollectionEquality().equals(other.qty, qty)&&const DeepCollectionEquality().equals(other.fat, fat)&&const DeepCollectionEquality().equals(other.snf, snf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,iShift,vlcCode,vlcCodeUploader,vlcName,const DeepCollectionEquality().hash(qty),const DeepCollectionEquality().hash(fat),const DeepCollectionEquality().hash(snf));

@override
String toString() {
  return 'DcsMobileRow(iShift: $iShift, vlcCode: $vlcCode, vlcCodeUploader: $vlcCodeUploader, vlcName: $vlcName, qty: $qty, fat: $fat, snf: $snf)';
}


}

/// @nodoc
abstract mixin class _$DcsMobileRowCopyWith<$Res> implements $DcsMobileRowCopyWith<$Res> {
  factory _$DcsMobileRowCopyWith(_DcsMobileRow value, $Res Function(_DcsMobileRow) _then) = __$DcsMobileRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'IShift') String? iShift,@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Qty') dynamic qty,@JsonKey(name: 'FAT') dynamic fat,@JsonKey(name: 'SNF') dynamic snf
});




}
/// @nodoc
class __$DcsMobileRowCopyWithImpl<$Res>
    implements _$DcsMobileRowCopyWith<$Res> {
  __$DcsMobileRowCopyWithImpl(this._self, this._then);

  final _DcsMobileRow _self;
  final $Res Function(_DcsMobileRow) _then;

/// Create a copy of DcsMobileRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? iShift = freezed,Object? vlcCode = freezed,Object? vlcCodeUploader = freezed,Object? vlcName = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,}) {
  return _then(_DcsMobileRow(
iShift: freezed == iShift ? _self.iShift : iShift // ignore: cast_nullable_to_non_nullable
as String?,vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as dynamic,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as dynamic,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}


/// @nodoc
mixin _$DcsMobileSaveResponse {

@JsonKey(name: 'Loving') List<DcsMobileSaveLoving>? get loving;
/// Create a copy of DcsMobileSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsMobileSaveResponseCopyWith<DcsMobileSaveResponse> get copyWith => _$DcsMobileSaveResponseCopyWithImpl<DcsMobileSaveResponse>(this as DcsMobileSaveResponse, _$identity);

  /// Serializes this DcsMobileSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsMobileSaveResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'DcsMobileSaveResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $DcsMobileSaveResponseCopyWith<$Res>  {
  factory $DcsMobileSaveResponseCopyWith(DcsMobileSaveResponse value, $Res Function(DcsMobileSaveResponse) _then) = _$DcsMobileSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<DcsMobileSaveLoving>? loving
});




}
/// @nodoc
class _$DcsMobileSaveResponseCopyWithImpl<$Res>
    implements $DcsMobileSaveResponseCopyWith<$Res> {
  _$DcsMobileSaveResponseCopyWithImpl(this._self, this._then);

  final DcsMobileSaveResponse _self;
  final $Res Function(DcsMobileSaveResponse) _then;

/// Create a copy of DcsMobileSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<DcsMobileSaveLoving>?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsMobileSaveResponse].
extension DcsMobileSaveResponsePatterns on DcsMobileSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsMobileSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsMobileSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsMobileSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _DcsMobileSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsMobileSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DcsMobileSaveResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DcsMobileSaveLoving>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsMobileSaveResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<DcsMobileSaveLoving>? loving)  $default,) {final _that = this;
switch (_that) {
case _DcsMobileSaveResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<DcsMobileSaveLoving>? loving)?  $default,) {final _that = this;
switch (_that) {
case _DcsMobileSaveResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsMobileSaveResponse implements DcsMobileSaveResponse {
  const _DcsMobileSaveResponse({@JsonKey(name: 'Loving') final  List<DcsMobileSaveLoving>? loving}): _loving = loving;
  factory _DcsMobileSaveResponse.fromJson(Map<String, dynamic> json) => _$DcsMobileSaveResponseFromJson(json);

 final  List<DcsMobileSaveLoving>? _loving;
@override@JsonKey(name: 'Loving') List<DcsMobileSaveLoving>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of DcsMobileSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsMobileSaveResponseCopyWith<_DcsMobileSaveResponse> get copyWith => __$DcsMobileSaveResponseCopyWithImpl<_DcsMobileSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsMobileSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsMobileSaveResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'DcsMobileSaveResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$DcsMobileSaveResponseCopyWith<$Res> implements $DcsMobileSaveResponseCopyWith<$Res> {
  factory _$DcsMobileSaveResponseCopyWith(_DcsMobileSaveResponse value, $Res Function(_DcsMobileSaveResponse) _then) = __$DcsMobileSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<DcsMobileSaveLoving>? loving
});




}
/// @nodoc
class __$DcsMobileSaveResponseCopyWithImpl<$Res>
    implements _$DcsMobileSaveResponseCopyWith<$Res> {
  __$DcsMobileSaveResponseCopyWithImpl(this._self, this._then);

  final _DcsMobileSaveResponse _self;
  final $Res Function(_DcsMobileSaveResponse) _then;

/// Create a copy of DcsMobileSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_DcsMobileSaveResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<DcsMobileSaveLoving>?,
  ));
}


}


/// @nodoc
mixin _$DcsMobileSaveLoving {

@JsonKey(name: 'Result') bool? get result;@JsonKey(name: 'ERROR_Code') String? get errorCode;
/// Create a copy of DcsMobileSaveLoving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsMobileSaveLovingCopyWith<DcsMobileSaveLoving> get copyWith => _$DcsMobileSaveLovingCopyWithImpl<DcsMobileSaveLoving>(this as DcsMobileSaveLoving, _$identity);

  /// Serializes this DcsMobileSaveLoving to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsMobileSaveLoving&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,errorCode);

@override
String toString() {
  return 'DcsMobileSaveLoving(result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $DcsMobileSaveLovingCopyWith<$Res>  {
  factory $DcsMobileSaveLovingCopyWith(DcsMobileSaveLoving value, $Res Function(DcsMobileSaveLoving) _then) = _$DcsMobileSaveLovingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class _$DcsMobileSaveLovingCopyWithImpl<$Res>
    implements $DcsMobileSaveLovingCopyWith<$Res> {
  _$DcsMobileSaveLovingCopyWithImpl(this._self, this._then);

  final DcsMobileSaveLoving _self;
  final $Res Function(DcsMobileSaveLoving) _then;

/// Create a copy of DcsMobileSaveLoving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsMobileSaveLoving].
extension DcsMobileSaveLovingPatterns on DcsMobileSaveLoving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsMobileSaveLoving value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsMobileSaveLoving() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsMobileSaveLoving value)  $default,){
final _that = this;
switch (_that) {
case _DcsMobileSaveLoving():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsMobileSaveLoving value)?  $default,){
final _that = this;
switch (_that) {
case _DcsMobileSaveLoving() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsMobileSaveLoving() when $default != null:
return $default(_that.result,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _DcsMobileSaveLoving():
return $default(_that.result,_that.errorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _DcsMobileSaveLoving() when $default != null:
return $default(_that.result,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsMobileSaveLoving implements DcsMobileSaveLoving {
  const _DcsMobileSaveLoving({@JsonKey(name: 'Result') this.result, @JsonKey(name: 'ERROR_Code') this.errorCode});
  factory _DcsMobileSaveLoving.fromJson(Map<String, dynamic> json) => _$DcsMobileSaveLovingFromJson(json);

@override@JsonKey(name: 'Result') final  bool? result;
@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;

/// Create a copy of DcsMobileSaveLoving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsMobileSaveLovingCopyWith<_DcsMobileSaveLoving> get copyWith => __$DcsMobileSaveLovingCopyWithImpl<_DcsMobileSaveLoving>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsMobileSaveLovingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsMobileSaveLoving&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,errorCode);

@override
String toString() {
  return 'DcsMobileSaveLoving(result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$DcsMobileSaveLovingCopyWith<$Res> implements $DcsMobileSaveLovingCopyWith<$Res> {
  factory _$DcsMobileSaveLovingCopyWith(_DcsMobileSaveLoving value, $Res Function(_DcsMobileSaveLoving) _then) = __$DcsMobileSaveLovingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class __$DcsMobileSaveLovingCopyWithImpl<$Res>
    implements _$DcsMobileSaveLovingCopyWith<$Res> {
  __$DcsMobileSaveLovingCopyWithImpl(this._self, this._then);

  final _DcsMobileSaveLoving _self;
  final $Res Function(_DcsMobileSaveLoving) _then;

/// Create a copy of DcsMobileSaveLoving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_DcsMobileSaveLoving(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcDcsFixedParamResponse {

@JsonKey(name: 'GetFixedParameterBMCDCS') List<BmcDcsFixedParamItem>? get items;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of BmcDcsFixedParamResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcDcsFixedParamResponseCopyWith<BmcDcsFixedParamResponse> get copyWith => _$BmcDcsFixedParamResponseCopyWithImpl<BmcDcsFixedParamResponse>(this as BmcDcsFixedParamResponse, _$identity);

  /// Serializes this BmcDcsFixedParamResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcDcsFixedParamResponse&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),errorMsg);

@override
String toString() {
  return 'BmcDcsFixedParamResponse(items: $items, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $BmcDcsFixedParamResponseCopyWith<$Res>  {
  factory $BmcDcsFixedParamResponseCopyWith(BmcDcsFixedParamResponse value, $Res Function(BmcDcsFixedParamResponse) _then) = _$BmcDcsFixedParamResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetFixedParameterBMCDCS') List<BmcDcsFixedParamItem>? items,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$BmcDcsFixedParamResponseCopyWithImpl<$Res>
    implements $BmcDcsFixedParamResponseCopyWith<$Res> {
  _$BmcDcsFixedParamResponseCopyWithImpl(this._self, this._then);

  final BmcDcsFixedParamResponse _self;
  final $Res Function(BmcDcsFixedParamResponse) _then;

/// Create a copy of BmcDcsFixedParamResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<BmcDcsFixedParamItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcDcsFixedParamResponse].
extension BmcDcsFixedParamResponsePatterns on BmcDcsFixedParamResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcDcsFixedParamResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcDcsFixedParamResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcDcsFixedParamResponse value)  $default,){
final _that = this;
switch (_that) {
case _BmcDcsFixedParamResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcDcsFixedParamResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BmcDcsFixedParamResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetFixedParameterBMCDCS')  List<BmcDcsFixedParamItem>? items, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcDcsFixedParamResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetFixedParameterBMCDCS')  List<BmcDcsFixedParamItem>? items, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _BmcDcsFixedParamResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetFixedParameterBMCDCS')  List<BmcDcsFixedParamItem>? items, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _BmcDcsFixedParamResponse() when $default != null:
return $default(_that.items,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcDcsFixedParamResponse implements BmcDcsFixedParamResponse {
  const _BmcDcsFixedParamResponse({@JsonKey(name: 'GetFixedParameterBMCDCS') final  List<BmcDcsFixedParamItem>? items, @JsonKey(name: 'Error_Msg') this.errorMsg}): _items = items;
  factory _BmcDcsFixedParamResponse.fromJson(Map<String, dynamic> json) => _$BmcDcsFixedParamResponseFromJson(json);

 final  List<BmcDcsFixedParamItem>? _items;
@override@JsonKey(name: 'GetFixedParameterBMCDCS') List<BmcDcsFixedParamItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of BmcDcsFixedParamResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcDcsFixedParamResponseCopyWith<_BmcDcsFixedParamResponse> get copyWith => __$BmcDcsFixedParamResponseCopyWithImpl<_BmcDcsFixedParamResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcDcsFixedParamResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcDcsFixedParamResponse&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),errorMsg);

@override
String toString() {
  return 'BmcDcsFixedParamResponse(items: $items, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$BmcDcsFixedParamResponseCopyWith<$Res> implements $BmcDcsFixedParamResponseCopyWith<$Res> {
  factory _$BmcDcsFixedParamResponseCopyWith(_BmcDcsFixedParamResponse value, $Res Function(_BmcDcsFixedParamResponse) _then) = __$BmcDcsFixedParamResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetFixedParameterBMCDCS') List<BmcDcsFixedParamItem>? items,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$BmcDcsFixedParamResponseCopyWithImpl<$Res>
    implements _$BmcDcsFixedParamResponseCopyWith<$Res> {
  __$BmcDcsFixedParamResponseCopyWithImpl(this._self, this._then);

  final _BmcDcsFixedParamResponse _self;
  final $Res Function(_BmcDcsFixedParamResponse) _then;

/// Create a copy of BmcDcsFixedParamResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? errorMsg = freezed,}) {
  return _then(_BmcDcsFixedParamResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<BmcDcsFixedParamItem>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcDcsFixedParamItem {

@JsonKey(name: 'Type') String? get type;@JsonKey(name: 'Code') String? get code;@JsonKey(name: 'Description') String? get description;@JsonKey(name: 'Result') String? get result;
/// Create a copy of BmcDcsFixedParamItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcDcsFixedParamItemCopyWith<BmcDcsFixedParamItem> get copyWith => _$BmcDcsFixedParamItemCopyWithImpl<BmcDcsFixedParamItem>(this as BmcDcsFixedParamItem, _$identity);

  /// Serializes this BmcDcsFixedParamItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcDcsFixedParamItem&&(identical(other.type, type) || other.type == type)&&(identical(other.code, code) || other.code == code)&&(identical(other.description, description) || other.description == description)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,code,description,result);

@override
String toString() {
  return 'BmcDcsFixedParamItem(type: $type, code: $code, description: $description, result: $result)';
}


}

/// @nodoc
abstract mixin class $BmcDcsFixedParamItemCopyWith<$Res>  {
  factory $BmcDcsFixedParamItemCopyWith(BmcDcsFixedParamItem value, $Res Function(BmcDcsFixedParamItem) _then) = _$BmcDcsFixedParamItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Type') String? type,@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$BmcDcsFixedParamItemCopyWithImpl<$Res>
    implements $BmcDcsFixedParamItemCopyWith<$Res> {
  _$BmcDcsFixedParamItemCopyWithImpl(this._self, this._then);

  final BmcDcsFixedParamItem _self;
  final $Res Function(BmcDcsFixedParamItem) _then;

/// Create a copy of BmcDcsFixedParamItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = freezed,Object? code = freezed,Object? description = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcDcsFixedParamItem].
extension BmcDcsFixedParamItemPatterns on BmcDcsFixedParamItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcDcsFixedParamItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcDcsFixedParamItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcDcsFixedParamItem value)  $default,){
final _that = this;
switch (_that) {
case _BmcDcsFixedParamItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcDcsFixedParamItem value)?  $default,){
final _that = this;
switch (_that) {
case _BmcDcsFixedParamItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Type')  String? type, @JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcDcsFixedParamItem() when $default != null:
return $default(_that.type,_that.code,_that.description,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Type')  String? type, @JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _BmcDcsFixedParamItem():
return $default(_that.type,_that.code,_that.description,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Type')  String? type, @JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _BmcDcsFixedParamItem() when $default != null:
return $default(_that.type,_that.code,_that.description,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcDcsFixedParamItem implements BmcDcsFixedParamItem {
  const _BmcDcsFixedParamItem({@JsonKey(name: 'Type') this.type, @JsonKey(name: 'Code') this.code, @JsonKey(name: 'Description') this.description, @JsonKey(name: 'Result') this.result});
  factory _BmcDcsFixedParamItem.fromJson(Map<String, dynamic> json) => _$BmcDcsFixedParamItemFromJson(json);

@override@JsonKey(name: 'Type') final  String? type;
@override@JsonKey(name: 'Code') final  String? code;
@override@JsonKey(name: 'Description') final  String? description;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of BmcDcsFixedParamItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcDcsFixedParamItemCopyWith<_BmcDcsFixedParamItem> get copyWith => __$BmcDcsFixedParamItemCopyWithImpl<_BmcDcsFixedParamItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcDcsFixedParamItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcDcsFixedParamItem&&(identical(other.type, type) || other.type == type)&&(identical(other.code, code) || other.code == code)&&(identical(other.description, description) || other.description == description)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,code,description,result);

@override
String toString() {
  return 'BmcDcsFixedParamItem(type: $type, code: $code, description: $description, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BmcDcsFixedParamItemCopyWith<$Res> implements $BmcDcsFixedParamItemCopyWith<$Res> {
  factory _$BmcDcsFixedParamItemCopyWith(_BmcDcsFixedParamItem value, $Res Function(_BmcDcsFixedParamItem) _then) = __$BmcDcsFixedParamItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Type') String? type,@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$BmcDcsFixedParamItemCopyWithImpl<$Res>
    implements _$BmcDcsFixedParamItemCopyWith<$Res> {
  __$BmcDcsFixedParamItemCopyWithImpl(this._self, this._then);

  final _BmcDcsFixedParamItem _self;
  final $Res Function(_BmcDcsFixedParamItem) _then;

/// Create a copy of BmcDcsFixedParamItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = freezed,Object? code = freezed,Object? description = freezed,Object? result = freezed,}) {
  return _then(_BmcDcsFixedParamItem(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ServerDateTimeResponse {

@JsonKey(name: 'Loving') List<ServerDateLoving>? get loving;
/// Create a copy of ServerDateTimeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerDateTimeResponseCopyWith<ServerDateTimeResponse> get copyWith => _$ServerDateTimeResponseCopyWithImpl<ServerDateTimeResponse>(this as ServerDateTimeResponse, _$identity);

  /// Serializes this ServerDateTimeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerDateTimeResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'ServerDateTimeResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $ServerDateTimeResponseCopyWith<$Res>  {
  factory $ServerDateTimeResponseCopyWith(ServerDateTimeResponse value, $Res Function(ServerDateTimeResponse) _then) = _$ServerDateTimeResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<ServerDateLoving>? loving
});




}
/// @nodoc
class _$ServerDateTimeResponseCopyWithImpl<$Res>
    implements $ServerDateTimeResponseCopyWith<$Res> {
  _$ServerDateTimeResponseCopyWithImpl(this._self, this._then);

  final ServerDateTimeResponse _self;
  final $Res Function(ServerDateTimeResponse) _then;

/// Create a copy of ServerDateTimeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<ServerDateLoving>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerDateTimeResponse].
extension ServerDateTimeResponsePatterns on ServerDateTimeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerDateTimeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerDateTimeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerDateTimeResponse value)  $default,){
final _that = this;
switch (_that) {
case _ServerDateTimeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerDateTimeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ServerDateTimeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<ServerDateLoving>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerDateTimeResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<ServerDateLoving>? loving)  $default,) {final _that = this;
switch (_that) {
case _ServerDateTimeResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<ServerDateLoving>? loving)?  $default,) {final _that = this;
switch (_that) {
case _ServerDateTimeResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ServerDateTimeResponse implements ServerDateTimeResponse {
  const _ServerDateTimeResponse({@JsonKey(name: 'Loving') final  List<ServerDateLoving>? loving}): _loving = loving;
  factory _ServerDateTimeResponse.fromJson(Map<String, dynamic> json) => _$ServerDateTimeResponseFromJson(json);

 final  List<ServerDateLoving>? _loving;
@override@JsonKey(name: 'Loving') List<ServerDateLoving>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ServerDateTimeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerDateTimeResponseCopyWith<_ServerDateTimeResponse> get copyWith => __$ServerDateTimeResponseCopyWithImpl<_ServerDateTimeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerDateTimeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerDateTimeResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'ServerDateTimeResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$ServerDateTimeResponseCopyWith<$Res> implements $ServerDateTimeResponseCopyWith<$Res> {
  factory _$ServerDateTimeResponseCopyWith(_ServerDateTimeResponse value, $Res Function(_ServerDateTimeResponse) _then) = __$ServerDateTimeResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<ServerDateLoving>? loving
});




}
/// @nodoc
class __$ServerDateTimeResponseCopyWithImpl<$Res>
    implements _$ServerDateTimeResponseCopyWith<$Res> {
  __$ServerDateTimeResponseCopyWithImpl(this._self, this._then);

  final _ServerDateTimeResponse _self;
  final $Res Function(_ServerDateTimeResponse) _then;

/// Create a copy of ServerDateTimeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_ServerDateTimeResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<ServerDateLoving>?,
  ));
}


}


/// @nodoc
mixin _$ServerDateLoving {

@JsonKey(name: 'Response_Date') String? get responseDate;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ServerDateLoving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerDateLovingCopyWith<ServerDateLoving> get copyWith => _$ServerDateLovingCopyWithImpl<ServerDateLoving>(this as ServerDateLoving, _$identity);

  /// Serializes this ServerDateLoving to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerDateLoving&&(identical(other.responseDate, responseDate) || other.responseDate == responseDate)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,responseDate,result);

@override
String toString() {
  return 'ServerDateLoving(responseDate: $responseDate, result: $result)';
}


}

/// @nodoc
abstract mixin class $ServerDateLovingCopyWith<$Res>  {
  factory $ServerDateLovingCopyWith(ServerDateLoving value, $Res Function(ServerDateLoving) _then) = _$ServerDateLovingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response_Date') String? responseDate,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ServerDateLovingCopyWithImpl<$Res>
    implements $ServerDateLovingCopyWith<$Res> {
  _$ServerDateLovingCopyWithImpl(this._self, this._then);

  final ServerDateLoving _self;
  final $Res Function(ServerDateLoving) _then;

/// Create a copy of ServerDateLoving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? responseDate = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
responseDate: freezed == responseDate ? _self.responseDate : responseDate // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerDateLoving].
extension ServerDateLovingPatterns on ServerDateLoving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerDateLoving value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerDateLoving() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerDateLoving value)  $default,){
final _that = this;
switch (_that) {
case _ServerDateLoving():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerDateLoving value)?  $default,){
final _that = this;
switch (_that) {
case _ServerDateLoving() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Date')  String? responseDate, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerDateLoving() when $default != null:
return $default(_that.responseDate,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Date')  String? responseDate, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ServerDateLoving():
return $default(_that.responseDate,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response_Date')  String? responseDate, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ServerDateLoving() when $default != null:
return $default(_that.responseDate,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ServerDateLoving implements ServerDateLoving {
  const _ServerDateLoving({@JsonKey(name: 'Response_Date') this.responseDate, @JsonKey(name: 'Result') this.result});
  factory _ServerDateLoving.fromJson(Map<String, dynamic> json) => _$ServerDateLovingFromJson(json);

@override@JsonKey(name: 'Response_Date') final  String? responseDate;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ServerDateLoving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerDateLovingCopyWith<_ServerDateLoving> get copyWith => __$ServerDateLovingCopyWithImpl<_ServerDateLoving>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerDateLovingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerDateLoving&&(identical(other.responseDate, responseDate) || other.responseDate == responseDate)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,responseDate,result);

@override
String toString() {
  return 'ServerDateLoving(responseDate: $responseDate, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ServerDateLovingCopyWith<$Res> implements $ServerDateLovingCopyWith<$Res> {
  factory _$ServerDateLovingCopyWith(_ServerDateLoving value, $Res Function(_ServerDateLoving) _then) = __$ServerDateLovingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response_Date') String? responseDate,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ServerDateLovingCopyWithImpl<$Res>
    implements _$ServerDateLovingCopyWith<$Res> {
  __$ServerDateLovingCopyWithImpl(this._self, this._then);

  final _ServerDateLoving _self;
  final $Res Function(_ServerDateLoving) _then;

/// Create a copy of ServerDateLoving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? responseDate = freezed,Object? result = freezed,}) {
  return _then(_ServerDateLoving(
responseDate: freezed == responseDate ? _self.responseDate : responseDate // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcBulkRouteResponse {

@JsonKey(name: 'MilkcollectionBMCGetBulkRoute') List<BmcRouteItem>? get routes;@JsonKey(name: 'Error') String? get error;
/// Create a copy of BmcBulkRouteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcBulkRouteResponseCopyWith<BmcBulkRouteResponse> get copyWith => _$BmcBulkRouteResponseCopyWithImpl<BmcBulkRouteResponse>(this as BmcBulkRouteResponse, _$identity);

  /// Serializes this BmcBulkRouteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcBulkRouteResponse&&const DeepCollectionEquality().equals(other.routes, routes)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(routes),error);

@override
String toString() {
  return 'BmcBulkRouteResponse(routes: $routes, error: $error)';
}


}

/// @nodoc
abstract mixin class $BmcBulkRouteResponseCopyWith<$Res>  {
  factory $BmcBulkRouteResponseCopyWith(BmcBulkRouteResponse value, $Res Function(BmcBulkRouteResponse) _then) = _$BmcBulkRouteResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCGetBulkRoute') List<BmcRouteItem>? routes,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$BmcBulkRouteResponseCopyWithImpl<$Res>
    implements $BmcBulkRouteResponseCopyWith<$Res> {
  _$BmcBulkRouteResponseCopyWithImpl(this._self, this._then);

  final BmcBulkRouteResponse _self;
  final $Res Function(BmcBulkRouteResponse) _then;

/// Create a copy of BmcBulkRouteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? routes = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
routes: freezed == routes ? _self.routes : routes // ignore: cast_nullable_to_non_nullable
as List<BmcRouteItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcBulkRouteResponse].
extension BmcBulkRouteResponsePatterns on BmcBulkRouteResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcBulkRouteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcBulkRouteResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcBulkRouteResponse value)  $default,){
final _that = this;
switch (_that) {
case _BmcBulkRouteResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcBulkRouteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BmcBulkRouteResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCGetBulkRoute')  List<BmcRouteItem>? routes, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcBulkRouteResponse() when $default != null:
return $default(_that.routes,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCGetBulkRoute')  List<BmcRouteItem>? routes, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _BmcBulkRouteResponse():
return $default(_that.routes,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MilkcollectionBMCGetBulkRoute')  List<BmcRouteItem>? routes, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _BmcBulkRouteResponse() when $default != null:
return $default(_that.routes,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcBulkRouteResponse implements BmcBulkRouteResponse {
  const _BmcBulkRouteResponse({@JsonKey(name: 'MilkcollectionBMCGetBulkRoute') final  List<BmcRouteItem>? routes, @JsonKey(name: 'Error') this.error}): _routes = routes;
  factory _BmcBulkRouteResponse.fromJson(Map<String, dynamic> json) => _$BmcBulkRouteResponseFromJson(json);

 final  List<BmcRouteItem>? _routes;
@override@JsonKey(name: 'MilkcollectionBMCGetBulkRoute') List<BmcRouteItem>? get routes {
  final value = _routes;
  if (value == null) return null;
  if (_routes is EqualUnmodifiableListView) return _routes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of BmcBulkRouteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcBulkRouteResponseCopyWith<_BmcBulkRouteResponse> get copyWith => __$BmcBulkRouteResponseCopyWithImpl<_BmcBulkRouteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcBulkRouteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcBulkRouteResponse&&const DeepCollectionEquality().equals(other._routes, _routes)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_routes),error);

@override
String toString() {
  return 'BmcBulkRouteResponse(routes: $routes, error: $error)';
}


}

/// @nodoc
abstract mixin class _$BmcBulkRouteResponseCopyWith<$Res> implements $BmcBulkRouteResponseCopyWith<$Res> {
  factory _$BmcBulkRouteResponseCopyWith(_BmcBulkRouteResponse value, $Res Function(_BmcBulkRouteResponse) _then) = __$BmcBulkRouteResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCGetBulkRoute') List<BmcRouteItem>? routes,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$BmcBulkRouteResponseCopyWithImpl<$Res>
    implements _$BmcBulkRouteResponseCopyWith<$Res> {
  __$BmcBulkRouteResponseCopyWithImpl(this._self, this._then);

  final _BmcBulkRouteResponse _self;
  final $Res Function(_BmcBulkRouteResponse) _then;

/// Create a copy of BmcBulkRouteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? routes = freezed,Object? error = freezed,}) {
  return _then(_BmcBulkRouteResponse(
routes: freezed == routes ? _self._routes : routes // ignore: cast_nullable_to_non_nullable
as List<BmcRouteItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcRouteItem {

@JsonKey(name: 'Code') String? get code;@JsonKey(name: 'Name') String? get name;@JsonKey(name: 'TANKER_NAME') String? get tankerName;@JsonKey(name: 'Result') String? get result;
/// Create a copy of BmcRouteItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcRouteItemCopyWith<BmcRouteItem> get copyWith => _$BmcRouteItemCopyWithImpl<BmcRouteItem>(this as BmcRouteItem, _$identity);

  /// Serializes this BmcRouteItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcRouteItem&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.tankerName, tankerName) || other.tankerName == tankerName)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,name,tankerName,result);

@override
String toString() {
  return 'BmcRouteItem(code: $code, name: $name, tankerName: $tankerName, result: $result)';
}


}

/// @nodoc
abstract mixin class $BmcRouteItemCopyWith<$Res>  {
  factory $BmcRouteItemCopyWith(BmcRouteItem value, $Res Function(BmcRouteItem) _then) = _$BmcRouteItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'TANKER_NAME') String? tankerName,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$BmcRouteItemCopyWithImpl<$Res>
    implements $BmcRouteItemCopyWith<$Res> {
  _$BmcRouteItemCopyWithImpl(this._self, this._then);

  final BmcRouteItem _self;
  final $Res Function(BmcRouteItem) _then;

/// Create a copy of BmcRouteItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? name = freezed,Object? tankerName = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,tankerName: freezed == tankerName ? _self.tankerName : tankerName // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcRouteItem].
extension BmcRouteItemPatterns on BmcRouteItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcRouteItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcRouteItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcRouteItem value)  $default,){
final _that = this;
switch (_that) {
case _BmcRouteItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcRouteItem value)?  $default,){
final _that = this;
switch (_that) {
case _BmcRouteItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'TANKER_NAME')  String? tankerName, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcRouteItem() when $default != null:
return $default(_that.code,_that.name,_that.tankerName,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'TANKER_NAME')  String? tankerName, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _BmcRouteItem():
return $default(_that.code,_that.name,_that.tankerName,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'TANKER_NAME')  String? tankerName, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _BmcRouteItem() when $default != null:
return $default(_that.code,_that.name,_that.tankerName,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcRouteItem implements BmcRouteItem {
  const _BmcRouteItem({@JsonKey(name: 'Code') this.code, @JsonKey(name: 'Name') this.name, @JsonKey(name: 'TANKER_NAME') this.tankerName, @JsonKey(name: 'Result') this.result});
  factory _BmcRouteItem.fromJson(Map<String, dynamic> json) => _$BmcRouteItemFromJson(json);

@override@JsonKey(name: 'Code') final  String? code;
@override@JsonKey(name: 'Name') final  String? name;
@override@JsonKey(name: 'TANKER_NAME') final  String? tankerName;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of BmcRouteItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcRouteItemCopyWith<_BmcRouteItem> get copyWith => __$BmcRouteItemCopyWithImpl<_BmcRouteItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcRouteItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcRouteItem&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.tankerName, tankerName) || other.tankerName == tankerName)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,name,tankerName,result);

@override
String toString() {
  return 'BmcRouteItem(code: $code, name: $name, tankerName: $tankerName, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BmcRouteItemCopyWith<$Res> implements $BmcRouteItemCopyWith<$Res> {
  factory _$BmcRouteItemCopyWith(_BmcRouteItem value, $Res Function(_BmcRouteItem) _then) = __$BmcRouteItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'TANKER_NAME') String? tankerName,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$BmcRouteItemCopyWithImpl<$Res>
    implements _$BmcRouteItemCopyWith<$Res> {
  __$BmcRouteItemCopyWithImpl(this._self, this._then);

  final _BmcRouteItem _self;
  final $Res Function(_BmcRouteItem) _then;

/// Create a copy of BmcRouteItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? name = freezed,Object? tankerName = freezed,Object? result = freezed,}) {
  return _then(_BmcRouteItem(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,tankerName: freezed == tankerName ? _self.tankerName : tankerName // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcSaveResponse {

@JsonKey(name: 'Response') String? get response;@JsonKey(name: 'Error') String? get error;
/// Create a copy of BmcSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcSaveResponseCopyWith<BmcSaveResponse> get copyWith => _$BmcSaveResponseCopyWithImpl<BmcSaveResponse>(this as BmcSaveResponse, _$identity);

  /// Serializes this BmcSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'BmcSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $BmcSaveResponseCopyWith<$Res>  {
  factory $BmcSaveResponseCopyWith(BmcSaveResponse value, $Res Function(BmcSaveResponse) _then) = _$BmcSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$BmcSaveResponseCopyWithImpl<$Res>
    implements $BmcSaveResponseCopyWith<$Res> {
  _$BmcSaveResponseCopyWithImpl(this._self, this._then);

  final BmcSaveResponse _self;
  final $Res Function(BmcSaveResponse) _then;

/// Create a copy of BmcSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcSaveResponse].
extension BmcSaveResponsePatterns on BmcSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _BmcSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BmcSaveResponse() when $default != null:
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
case _BmcSaveResponse() when $default != null:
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
case _BmcSaveResponse():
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
case _BmcSaveResponse() when $default != null:
return $default(_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcSaveResponse implements BmcSaveResponse {
  const _BmcSaveResponse({@JsonKey(name: 'Response') this.response, @JsonKey(name: 'Error') this.error});
  factory _BmcSaveResponse.fromJson(Map<String, dynamic> json) => _$BmcSaveResponseFromJson(json);

@override@JsonKey(name: 'Response') final  String? response;
@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of BmcSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcSaveResponseCopyWith<_BmcSaveResponse> get copyWith => __$BmcSaveResponseCopyWithImpl<_BmcSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'BmcSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$BmcSaveResponseCopyWith<$Res> implements $BmcSaveResponseCopyWith<$Res> {
  factory _$BmcSaveResponseCopyWith(_BmcSaveResponse value, $Res Function(_BmcSaveResponse) _then) = __$BmcSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$BmcSaveResponseCopyWithImpl<$Res>
    implements _$BmcSaveResponseCopyWith<$Res> {
  __$BmcSaveResponseCopyWithImpl(this._self, this._then);

  final _BmcSaveResponse _self;
  final $Res Function(_BmcSaveResponse) _then;

/// Create a copy of BmcSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_BmcSaveResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TankerListResponse {

@JsonKey(name: 'TankerNumber') List<TankerListItem>? get tankers;
/// Create a copy of TankerListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TankerListResponseCopyWith<TankerListResponse> get copyWith => _$TankerListResponseCopyWithImpl<TankerListResponse>(this as TankerListResponse, _$identity);

  /// Serializes this TankerListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TankerListResponse&&const DeepCollectionEquality().equals(other.tankers, tankers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(tankers));

@override
String toString() {
  return 'TankerListResponse(tankers: $tankers)';
}


}

/// @nodoc
abstract mixin class $TankerListResponseCopyWith<$Res>  {
  factory $TankerListResponseCopyWith(TankerListResponse value, $Res Function(TankerListResponse) _then) = _$TankerListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'TankerNumber') List<TankerListItem>? tankers
});




}
/// @nodoc
class _$TankerListResponseCopyWithImpl<$Res>
    implements $TankerListResponseCopyWith<$Res> {
  _$TankerListResponseCopyWithImpl(this._self, this._then);

  final TankerListResponse _self;
  final $Res Function(TankerListResponse) _then;

/// Create a copy of TankerListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tankers = freezed,}) {
  return _then(_self.copyWith(
tankers: freezed == tankers ? _self.tankers : tankers // ignore: cast_nullable_to_non_nullable
as List<TankerListItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [TankerListResponse].
extension TankerListResponsePatterns on TankerListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TankerListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TankerListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TankerListResponse value)  $default,){
final _that = this;
switch (_that) {
case _TankerListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TankerListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TankerListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'TankerNumber')  List<TankerListItem>? tankers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TankerListResponse() when $default != null:
return $default(_that.tankers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'TankerNumber')  List<TankerListItem>? tankers)  $default,) {final _that = this;
switch (_that) {
case _TankerListResponse():
return $default(_that.tankers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'TankerNumber')  List<TankerListItem>? tankers)?  $default,) {final _that = this;
switch (_that) {
case _TankerListResponse() when $default != null:
return $default(_that.tankers);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TankerListResponse implements TankerListResponse {
  const _TankerListResponse({@JsonKey(name: 'TankerNumber') final  List<TankerListItem>? tankers}): _tankers = tankers;
  factory _TankerListResponse.fromJson(Map<String, dynamic> json) => _$TankerListResponseFromJson(json);

 final  List<TankerListItem>? _tankers;
@override@JsonKey(name: 'TankerNumber') List<TankerListItem>? get tankers {
  final value = _tankers;
  if (value == null) return null;
  if (_tankers is EqualUnmodifiableListView) return _tankers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TankerListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TankerListResponseCopyWith<_TankerListResponse> get copyWith => __$TankerListResponseCopyWithImpl<_TankerListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TankerListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TankerListResponse&&const DeepCollectionEquality().equals(other._tankers, _tankers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tankers));

@override
String toString() {
  return 'TankerListResponse(tankers: $tankers)';
}


}

/// @nodoc
abstract mixin class _$TankerListResponseCopyWith<$Res> implements $TankerListResponseCopyWith<$Res> {
  factory _$TankerListResponseCopyWith(_TankerListResponse value, $Res Function(_TankerListResponse) _then) = __$TankerListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'TankerNumber') List<TankerListItem>? tankers
});




}
/// @nodoc
class __$TankerListResponseCopyWithImpl<$Res>
    implements _$TankerListResponseCopyWith<$Res> {
  __$TankerListResponseCopyWithImpl(this._self, this._then);

  final _TankerListResponse _self;
  final $Res Function(_TankerListResponse) _then;

/// Create a copy of TankerListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tankers = freezed,}) {
  return _then(_TankerListResponse(
tankers: freezed == tankers ? _self._tankers : tankers // ignore: cast_nullable_to_non_nullable
as List<TankerListItem>?,
  ));
}


}


/// @nodoc
mixin _$TankerListItem {

@JsonKey(name: 'Tanker_No') String? get tankerNo;@JsonKey(name: 'Result') String? get result;
/// Create a copy of TankerListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TankerListItemCopyWith<TankerListItem> get copyWith => _$TankerListItemCopyWithImpl<TankerListItem>(this as TankerListItem, _$identity);

  /// Serializes this TankerListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TankerListItem&&(identical(other.tankerNo, tankerNo) || other.tankerNo == tankerNo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tankerNo,result);

@override
String toString() {
  return 'TankerListItem(tankerNo: $tankerNo, result: $result)';
}


}

/// @nodoc
abstract mixin class $TankerListItemCopyWith<$Res>  {
  factory $TankerListItemCopyWith(TankerListItem value, $Res Function(TankerListItem) _then) = _$TankerListItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Tanker_No') String? tankerNo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$TankerListItemCopyWithImpl<$Res>
    implements $TankerListItemCopyWith<$Res> {
  _$TankerListItemCopyWithImpl(this._self, this._then);

  final TankerListItem _self;
  final $Res Function(TankerListItem) _then;

/// Create a copy of TankerListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tankerNo = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
tankerNo: freezed == tankerNo ? _self.tankerNo : tankerNo // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TankerListItem].
extension TankerListItemPatterns on TankerListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TankerListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TankerListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TankerListItem value)  $default,){
final _that = this;
switch (_that) {
case _TankerListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TankerListItem value)?  $default,){
final _that = this;
switch (_that) {
case _TankerListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Tanker_No')  String? tankerNo, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TankerListItem() when $default != null:
return $default(_that.tankerNo,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Tanker_No')  String? tankerNo, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _TankerListItem():
return $default(_that.tankerNo,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Tanker_No')  String? tankerNo, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _TankerListItem() when $default != null:
return $default(_that.tankerNo,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TankerListItem implements TankerListItem {
  const _TankerListItem({@JsonKey(name: 'Tanker_No') this.tankerNo, @JsonKey(name: 'Result') this.result});
  factory _TankerListItem.fromJson(Map<String, dynamic> json) => _$TankerListItemFromJson(json);

@override@JsonKey(name: 'Tanker_No') final  String? tankerNo;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of TankerListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TankerListItemCopyWith<_TankerListItem> get copyWith => __$TankerListItemCopyWithImpl<_TankerListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TankerListItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TankerListItem&&(identical(other.tankerNo, tankerNo) || other.tankerNo == tankerNo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tankerNo,result);

@override
String toString() {
  return 'TankerListItem(tankerNo: $tankerNo, result: $result)';
}


}

/// @nodoc
abstract mixin class _$TankerListItemCopyWith<$Res> implements $TankerListItemCopyWith<$Res> {
  factory _$TankerListItemCopyWith(_TankerListItem value, $Res Function(_TankerListItem) _then) = __$TankerListItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Tanker_No') String? tankerNo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$TankerListItemCopyWithImpl<$Res>
    implements _$TankerListItemCopyWith<$Res> {
  __$TankerListItemCopyWithImpl(this._self, this._then);

  final _TankerListItem _self;
  final $Res Function(_TankerListItem) _then;

/// Create a copy of TankerListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tankerNo = freezed,Object? result = freezed,}) {
  return _then(_TankerListItem(
tankerNo: freezed == tankerNo ? _self.tankerNo : tankerNo // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcSiloDetailResponse {

@JsonKey(name: 'GetBMCSiloDetail') List<BmcSiloDetailItem>? get items;
/// Create a copy of BmcSiloDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcSiloDetailResponseCopyWith<BmcSiloDetailResponse> get copyWith => _$BmcSiloDetailResponseCopyWithImpl<BmcSiloDetailResponse>(this as BmcSiloDetailResponse, _$identity);

  /// Serializes this BmcSiloDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcSiloDetailResponse&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'BmcSiloDetailResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class $BmcSiloDetailResponseCopyWith<$Res>  {
  factory $BmcSiloDetailResponseCopyWith(BmcSiloDetailResponse value, $Res Function(BmcSiloDetailResponse) _then) = _$BmcSiloDetailResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetBMCSiloDetail') List<BmcSiloDetailItem>? items
});




}
/// @nodoc
class _$BmcSiloDetailResponseCopyWithImpl<$Res>
    implements $BmcSiloDetailResponseCopyWith<$Res> {
  _$BmcSiloDetailResponseCopyWithImpl(this._self, this._then);

  final BmcSiloDetailResponse _self;
  final $Res Function(BmcSiloDetailResponse) _then;

/// Create a copy of BmcSiloDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<BmcSiloDetailItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcSiloDetailResponse].
extension BmcSiloDetailResponsePatterns on BmcSiloDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcSiloDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcSiloDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcSiloDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _BmcSiloDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcSiloDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BmcSiloDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetBMCSiloDetail')  List<BmcSiloDetailItem>? items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcSiloDetailResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetBMCSiloDetail')  List<BmcSiloDetailItem>? items)  $default,) {final _that = this;
switch (_that) {
case _BmcSiloDetailResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetBMCSiloDetail')  List<BmcSiloDetailItem>? items)?  $default,) {final _that = this;
switch (_that) {
case _BmcSiloDetailResponse() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcSiloDetailResponse implements BmcSiloDetailResponse {
  const _BmcSiloDetailResponse({@JsonKey(name: 'GetBMCSiloDetail') final  List<BmcSiloDetailItem>? items}): _items = items;
  factory _BmcSiloDetailResponse.fromJson(Map<String, dynamic> json) => _$BmcSiloDetailResponseFromJson(json);

 final  List<BmcSiloDetailItem>? _items;
@override@JsonKey(name: 'GetBMCSiloDetail') List<BmcSiloDetailItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of BmcSiloDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcSiloDetailResponseCopyWith<_BmcSiloDetailResponse> get copyWith => __$BmcSiloDetailResponseCopyWithImpl<_BmcSiloDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcSiloDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcSiloDetailResponse&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'BmcSiloDetailResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class _$BmcSiloDetailResponseCopyWith<$Res> implements $BmcSiloDetailResponseCopyWith<$Res> {
  factory _$BmcSiloDetailResponseCopyWith(_BmcSiloDetailResponse value, $Res Function(_BmcSiloDetailResponse) _then) = __$BmcSiloDetailResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetBMCSiloDetail') List<BmcSiloDetailItem>? items
});




}
/// @nodoc
class __$BmcSiloDetailResponseCopyWithImpl<$Res>
    implements _$BmcSiloDetailResponseCopyWith<$Res> {
  __$BmcSiloDetailResponseCopyWithImpl(this._self, this._then);

  final _BmcSiloDetailResponse _self;
  final $Res Function(_BmcSiloDetailResponse) _then;

/// Create a copy of BmcSiloDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,}) {
  return _then(_BmcSiloDetailResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<BmcSiloDetailItem>?,
  ));
}


}


/// @nodoc
mixin _$BmcSiloDetailItem {

@JsonKey(name: 'Silo_Area') String? get siloArea;@JsonKey(name: 'Gaze_Reading_Code') String? get gazeReadingCode;@JsonKey(name: 'Silo_Desc') String? get siloDesc;@JsonKey(name: 'Result') String? get result;
/// Create a copy of BmcSiloDetailItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcSiloDetailItemCopyWith<BmcSiloDetailItem> get copyWith => _$BmcSiloDetailItemCopyWithImpl<BmcSiloDetailItem>(this as BmcSiloDetailItem, _$identity);

  /// Serializes this BmcSiloDetailItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcSiloDetailItem&&(identical(other.siloArea, siloArea) || other.siloArea == siloArea)&&(identical(other.gazeReadingCode, gazeReadingCode) || other.gazeReadingCode == gazeReadingCode)&&(identical(other.siloDesc, siloDesc) || other.siloDesc == siloDesc)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,siloArea,gazeReadingCode,siloDesc,result);

@override
String toString() {
  return 'BmcSiloDetailItem(siloArea: $siloArea, gazeReadingCode: $gazeReadingCode, siloDesc: $siloDesc, result: $result)';
}


}

/// @nodoc
abstract mixin class $BmcSiloDetailItemCopyWith<$Res>  {
  factory $BmcSiloDetailItemCopyWith(BmcSiloDetailItem value, $Res Function(BmcSiloDetailItem) _then) = _$BmcSiloDetailItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Silo_Area') String? siloArea,@JsonKey(name: 'Gaze_Reading_Code') String? gazeReadingCode,@JsonKey(name: 'Silo_Desc') String? siloDesc,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$BmcSiloDetailItemCopyWithImpl<$Res>
    implements $BmcSiloDetailItemCopyWith<$Res> {
  _$BmcSiloDetailItemCopyWithImpl(this._self, this._then);

  final BmcSiloDetailItem _self;
  final $Res Function(BmcSiloDetailItem) _then;

/// Create a copy of BmcSiloDetailItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? siloArea = freezed,Object? gazeReadingCode = freezed,Object? siloDesc = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
siloArea: freezed == siloArea ? _self.siloArea : siloArea // ignore: cast_nullable_to_non_nullable
as String?,gazeReadingCode: freezed == gazeReadingCode ? _self.gazeReadingCode : gazeReadingCode // ignore: cast_nullable_to_non_nullable
as String?,siloDesc: freezed == siloDesc ? _self.siloDesc : siloDesc // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcSiloDetailItem].
extension BmcSiloDetailItemPatterns on BmcSiloDetailItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcSiloDetailItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcSiloDetailItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcSiloDetailItem value)  $default,){
final _that = this;
switch (_that) {
case _BmcSiloDetailItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcSiloDetailItem value)?  $default,){
final _that = this;
switch (_that) {
case _BmcSiloDetailItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Silo_Area')  String? siloArea, @JsonKey(name: 'Gaze_Reading_Code')  String? gazeReadingCode, @JsonKey(name: 'Silo_Desc')  String? siloDesc, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcSiloDetailItem() when $default != null:
return $default(_that.siloArea,_that.gazeReadingCode,_that.siloDesc,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Silo_Area')  String? siloArea, @JsonKey(name: 'Gaze_Reading_Code')  String? gazeReadingCode, @JsonKey(name: 'Silo_Desc')  String? siloDesc, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _BmcSiloDetailItem():
return $default(_that.siloArea,_that.gazeReadingCode,_that.siloDesc,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Silo_Area')  String? siloArea, @JsonKey(name: 'Gaze_Reading_Code')  String? gazeReadingCode, @JsonKey(name: 'Silo_Desc')  String? siloDesc, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _BmcSiloDetailItem() when $default != null:
return $default(_that.siloArea,_that.gazeReadingCode,_that.siloDesc,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcSiloDetailItem implements BmcSiloDetailItem {
  const _BmcSiloDetailItem({@JsonKey(name: 'Silo_Area') this.siloArea, @JsonKey(name: 'Gaze_Reading_Code') this.gazeReadingCode, @JsonKey(name: 'Silo_Desc') this.siloDesc, @JsonKey(name: 'Result') this.result});
  factory _BmcSiloDetailItem.fromJson(Map<String, dynamic> json) => _$BmcSiloDetailItemFromJson(json);

@override@JsonKey(name: 'Silo_Area') final  String? siloArea;
@override@JsonKey(name: 'Gaze_Reading_Code') final  String? gazeReadingCode;
@override@JsonKey(name: 'Silo_Desc') final  String? siloDesc;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of BmcSiloDetailItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcSiloDetailItemCopyWith<_BmcSiloDetailItem> get copyWith => __$BmcSiloDetailItemCopyWithImpl<_BmcSiloDetailItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcSiloDetailItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcSiloDetailItem&&(identical(other.siloArea, siloArea) || other.siloArea == siloArea)&&(identical(other.gazeReadingCode, gazeReadingCode) || other.gazeReadingCode == gazeReadingCode)&&(identical(other.siloDesc, siloDesc) || other.siloDesc == siloDesc)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,siloArea,gazeReadingCode,siloDesc,result);

@override
String toString() {
  return 'BmcSiloDetailItem(siloArea: $siloArea, gazeReadingCode: $gazeReadingCode, siloDesc: $siloDesc, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BmcSiloDetailItemCopyWith<$Res> implements $BmcSiloDetailItemCopyWith<$Res> {
  factory _$BmcSiloDetailItemCopyWith(_BmcSiloDetailItem value, $Res Function(_BmcSiloDetailItem) _then) = __$BmcSiloDetailItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Silo_Area') String? siloArea,@JsonKey(name: 'Gaze_Reading_Code') String? gazeReadingCode,@JsonKey(name: 'Silo_Desc') String? siloDesc,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$BmcSiloDetailItemCopyWithImpl<$Res>
    implements _$BmcSiloDetailItemCopyWith<$Res> {
  __$BmcSiloDetailItemCopyWithImpl(this._self, this._then);

  final _BmcSiloDetailItem _self;
  final $Res Function(_BmcSiloDetailItem) _then;

/// Create a copy of BmcSiloDetailItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? siloArea = freezed,Object? gazeReadingCode = freezed,Object? siloDesc = freezed,Object? result = freezed,}) {
  return _then(_BmcSiloDetailItem(
siloArea: freezed == siloArea ? _self.siloArea : siloArea // ignore: cast_nullable_to_non_nullable
as String?,gazeReadingCode: freezed == gazeReadingCode ? _self.gazeReadingCode : gazeReadingCode // ignore: cast_nullable_to_non_nullable
as String?,siloDesc: freezed == siloDesc ? _self.siloDesc : siloDesc // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcSiloQtyFromGazeResponse {

@JsonKey(name: 'GetBMCSiloQtyFromGaze') List<BmcSiloQtyFromGazeItem>? get items;
/// Create a copy of BmcSiloQtyFromGazeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcSiloQtyFromGazeResponseCopyWith<BmcSiloQtyFromGazeResponse> get copyWith => _$BmcSiloQtyFromGazeResponseCopyWithImpl<BmcSiloQtyFromGazeResponse>(this as BmcSiloQtyFromGazeResponse, _$identity);

  /// Serializes this BmcSiloQtyFromGazeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcSiloQtyFromGazeResponse&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'BmcSiloQtyFromGazeResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class $BmcSiloQtyFromGazeResponseCopyWith<$Res>  {
  factory $BmcSiloQtyFromGazeResponseCopyWith(BmcSiloQtyFromGazeResponse value, $Res Function(BmcSiloQtyFromGazeResponse) _then) = _$BmcSiloQtyFromGazeResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetBMCSiloQtyFromGaze') List<BmcSiloQtyFromGazeItem>? items
});




}
/// @nodoc
class _$BmcSiloQtyFromGazeResponseCopyWithImpl<$Res>
    implements $BmcSiloQtyFromGazeResponseCopyWith<$Res> {
  _$BmcSiloQtyFromGazeResponseCopyWithImpl(this._self, this._then);

  final BmcSiloQtyFromGazeResponse _self;
  final $Res Function(BmcSiloQtyFromGazeResponse) _then;

/// Create a copy of BmcSiloQtyFromGazeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<BmcSiloQtyFromGazeItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcSiloQtyFromGazeResponse].
extension BmcSiloQtyFromGazeResponsePatterns on BmcSiloQtyFromGazeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcSiloQtyFromGazeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcSiloQtyFromGazeResponse value)  $default,){
final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcSiloQtyFromGazeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetBMCSiloQtyFromGaze')  List<BmcSiloQtyFromGazeItem>? items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetBMCSiloQtyFromGaze')  List<BmcSiloQtyFromGazeItem>? items)  $default,) {final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetBMCSiloQtyFromGaze')  List<BmcSiloQtyFromGazeItem>? items)?  $default,) {final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeResponse() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcSiloQtyFromGazeResponse implements BmcSiloQtyFromGazeResponse {
  const _BmcSiloQtyFromGazeResponse({@JsonKey(name: 'GetBMCSiloQtyFromGaze') final  List<BmcSiloQtyFromGazeItem>? items}): _items = items;
  factory _BmcSiloQtyFromGazeResponse.fromJson(Map<String, dynamic> json) => _$BmcSiloQtyFromGazeResponseFromJson(json);

 final  List<BmcSiloQtyFromGazeItem>? _items;
@override@JsonKey(name: 'GetBMCSiloQtyFromGaze') List<BmcSiloQtyFromGazeItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of BmcSiloQtyFromGazeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcSiloQtyFromGazeResponseCopyWith<_BmcSiloQtyFromGazeResponse> get copyWith => __$BmcSiloQtyFromGazeResponseCopyWithImpl<_BmcSiloQtyFromGazeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcSiloQtyFromGazeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcSiloQtyFromGazeResponse&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'BmcSiloQtyFromGazeResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class _$BmcSiloQtyFromGazeResponseCopyWith<$Res> implements $BmcSiloQtyFromGazeResponseCopyWith<$Res> {
  factory _$BmcSiloQtyFromGazeResponseCopyWith(_BmcSiloQtyFromGazeResponse value, $Res Function(_BmcSiloQtyFromGazeResponse) _then) = __$BmcSiloQtyFromGazeResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetBMCSiloQtyFromGaze') List<BmcSiloQtyFromGazeItem>? items
});




}
/// @nodoc
class __$BmcSiloQtyFromGazeResponseCopyWithImpl<$Res>
    implements _$BmcSiloQtyFromGazeResponseCopyWith<$Res> {
  __$BmcSiloQtyFromGazeResponseCopyWithImpl(this._self, this._then);

  final _BmcSiloQtyFromGazeResponse _self;
  final $Res Function(_BmcSiloQtyFromGazeResponse) _then;

/// Create a copy of BmcSiloQtyFromGazeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,}) {
  return _then(_BmcSiloQtyFromGazeResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<BmcSiloQtyFromGazeItem>?,
  ));
}


}


/// @nodoc
mixin _$BmcSiloQtyFromGazeItem {

@JsonKey(name: 'Value') String? get value;@JsonKey(name: 'Result') String? get result;
/// Create a copy of BmcSiloQtyFromGazeItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcSiloQtyFromGazeItemCopyWith<BmcSiloQtyFromGazeItem> get copyWith => _$BmcSiloQtyFromGazeItemCopyWithImpl<BmcSiloQtyFromGazeItem>(this as BmcSiloQtyFromGazeItem, _$identity);

  /// Serializes this BmcSiloQtyFromGazeItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcSiloQtyFromGazeItem&&(identical(other.value, value) || other.value == value)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,result);

@override
String toString() {
  return 'BmcSiloQtyFromGazeItem(value: $value, result: $result)';
}


}

/// @nodoc
abstract mixin class $BmcSiloQtyFromGazeItemCopyWith<$Res>  {
  factory $BmcSiloQtyFromGazeItemCopyWith(BmcSiloQtyFromGazeItem value, $Res Function(BmcSiloQtyFromGazeItem) _then) = _$BmcSiloQtyFromGazeItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Value') String? value,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$BmcSiloQtyFromGazeItemCopyWithImpl<$Res>
    implements $BmcSiloQtyFromGazeItemCopyWith<$Res> {
  _$BmcSiloQtyFromGazeItemCopyWithImpl(this._self, this._then);

  final BmcSiloQtyFromGazeItem _self;
  final $Res Function(BmcSiloQtyFromGazeItem) _then;

/// Create a copy of BmcSiloQtyFromGazeItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcSiloQtyFromGazeItem].
extension BmcSiloQtyFromGazeItemPatterns on BmcSiloQtyFromGazeItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcSiloQtyFromGazeItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcSiloQtyFromGazeItem value)  $default,){
final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcSiloQtyFromGazeItem value)?  $default,){
final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Value')  String? value, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeItem() when $default != null:
return $default(_that.value,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Value')  String? value, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeItem():
return $default(_that.value,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Value')  String? value, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _BmcSiloQtyFromGazeItem() when $default != null:
return $default(_that.value,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcSiloQtyFromGazeItem implements BmcSiloQtyFromGazeItem {
  const _BmcSiloQtyFromGazeItem({@JsonKey(name: 'Value') this.value, @JsonKey(name: 'Result') this.result});
  factory _BmcSiloQtyFromGazeItem.fromJson(Map<String, dynamic> json) => _$BmcSiloQtyFromGazeItemFromJson(json);

@override@JsonKey(name: 'Value') final  String? value;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of BmcSiloQtyFromGazeItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcSiloQtyFromGazeItemCopyWith<_BmcSiloQtyFromGazeItem> get copyWith => __$BmcSiloQtyFromGazeItemCopyWithImpl<_BmcSiloQtyFromGazeItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcSiloQtyFromGazeItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcSiloQtyFromGazeItem&&(identical(other.value, value) || other.value == value)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,result);

@override
String toString() {
  return 'BmcSiloQtyFromGazeItem(value: $value, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BmcSiloQtyFromGazeItemCopyWith<$Res> implements $BmcSiloQtyFromGazeItemCopyWith<$Res> {
  factory _$BmcSiloQtyFromGazeItemCopyWith(_BmcSiloQtyFromGazeItem value, $Res Function(_BmcSiloQtyFromGazeItem) _then) = __$BmcSiloQtyFromGazeItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Value') String? value,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$BmcSiloQtyFromGazeItemCopyWithImpl<$Res>
    implements _$BmcSiloQtyFromGazeItemCopyWith<$Res> {
  __$BmcSiloQtyFromGazeItemCopyWithImpl(this._self, this._then);

  final _BmcSiloQtyFromGazeItem _self;
  final $Res Function(_BmcSiloQtyFromGazeItem) _then;

/// Create a copy of BmcSiloQtyFromGazeItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? result = freezed,}) {
  return _then(_BmcSiloQtyFromGazeItem(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcDcsSaveResponse {

@JsonKey(name: 'Loving') List<BmcDcsSaveLoving>? get loving;
/// Create a copy of BmcDcsSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcDcsSaveResponseCopyWith<BmcDcsSaveResponse> get copyWith => _$BmcDcsSaveResponseCopyWithImpl<BmcDcsSaveResponse>(this as BmcDcsSaveResponse, _$identity);

  /// Serializes this BmcDcsSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcDcsSaveResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'BmcDcsSaveResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $BmcDcsSaveResponseCopyWith<$Res>  {
  factory $BmcDcsSaveResponseCopyWith(BmcDcsSaveResponse value, $Res Function(BmcDcsSaveResponse) _then) = _$BmcDcsSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<BmcDcsSaveLoving>? loving
});




}
/// @nodoc
class _$BmcDcsSaveResponseCopyWithImpl<$Res>
    implements $BmcDcsSaveResponseCopyWith<$Res> {
  _$BmcDcsSaveResponseCopyWithImpl(this._self, this._then);

  final BmcDcsSaveResponse _self;
  final $Res Function(BmcDcsSaveResponse) _then;

/// Create a copy of BmcDcsSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<BmcDcsSaveLoving>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcDcsSaveResponse].
extension BmcDcsSaveResponsePatterns on BmcDcsSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcDcsSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcDcsSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcDcsSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _BmcDcsSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcDcsSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BmcDcsSaveResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<BmcDcsSaveLoving>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcDcsSaveResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<BmcDcsSaveLoving>? loving)  $default,) {final _that = this;
switch (_that) {
case _BmcDcsSaveResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<BmcDcsSaveLoving>? loving)?  $default,) {final _that = this;
switch (_that) {
case _BmcDcsSaveResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcDcsSaveResponse implements BmcDcsSaveResponse {
  const _BmcDcsSaveResponse({@JsonKey(name: 'Loving') final  List<BmcDcsSaveLoving>? loving}): _loving = loving;
  factory _BmcDcsSaveResponse.fromJson(Map<String, dynamic> json) => _$BmcDcsSaveResponseFromJson(json);

 final  List<BmcDcsSaveLoving>? _loving;
@override@JsonKey(name: 'Loving') List<BmcDcsSaveLoving>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of BmcDcsSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcDcsSaveResponseCopyWith<_BmcDcsSaveResponse> get copyWith => __$BmcDcsSaveResponseCopyWithImpl<_BmcDcsSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcDcsSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcDcsSaveResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'BmcDcsSaveResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$BmcDcsSaveResponseCopyWith<$Res> implements $BmcDcsSaveResponseCopyWith<$Res> {
  factory _$BmcDcsSaveResponseCopyWith(_BmcDcsSaveResponse value, $Res Function(_BmcDcsSaveResponse) _then) = __$BmcDcsSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<BmcDcsSaveLoving>? loving
});




}
/// @nodoc
class __$BmcDcsSaveResponseCopyWithImpl<$Res>
    implements _$BmcDcsSaveResponseCopyWith<$Res> {
  __$BmcDcsSaveResponseCopyWithImpl(this._self, this._then);

  final _BmcDcsSaveResponse _self;
  final $Res Function(_BmcDcsSaveResponse) _then;

/// Create a copy of BmcDcsSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_BmcDcsSaveResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<BmcDcsSaveLoving>?,
  ));
}


}


/// @nodoc
mixin _$BmcDcsSaveLoving {

@JsonKey(name: 'Response_Code') List<BmcDcsSaveHeader>? get responseCode;@JsonKey(name: 'ERROR_Code') String? get errorCode;@JsonKey(name: 'Result') bool? get result;
/// Create a copy of BmcDcsSaveLoving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcDcsSaveLovingCopyWith<BmcDcsSaveLoving> get copyWith => _$BmcDcsSaveLovingCopyWithImpl<BmcDcsSaveLoving>(this as BmcDcsSaveLoving, _$identity);

  /// Serializes this BmcDcsSaveLoving to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcDcsSaveLoving&&const DeepCollectionEquality().equals(other.responseCode, responseCode)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(responseCode),errorCode,result);

@override
String toString() {
  return 'BmcDcsSaveLoving(responseCode: $responseCode, errorCode: $errorCode, result: $result)';
}


}

/// @nodoc
abstract mixin class $BmcDcsSaveLovingCopyWith<$Res>  {
  factory $BmcDcsSaveLovingCopyWith(BmcDcsSaveLoving value, $Res Function(BmcDcsSaveLoving) _then) = _$BmcDcsSaveLovingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response_Code') List<BmcDcsSaveHeader>? responseCode,@JsonKey(name: 'ERROR_Code') String? errorCode,@JsonKey(name: 'Result') bool? result
});




}
/// @nodoc
class _$BmcDcsSaveLovingCopyWithImpl<$Res>
    implements $BmcDcsSaveLovingCopyWith<$Res> {
  _$BmcDcsSaveLovingCopyWithImpl(this._self, this._then);

  final BmcDcsSaveLoving _self;
  final $Res Function(BmcDcsSaveLoving) _then;

/// Create a copy of BmcDcsSaveLoving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? responseCode = freezed,Object? errorCode = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<BmcDcsSaveHeader>?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcDcsSaveLoving].
extension BmcDcsSaveLovingPatterns on BmcDcsSaveLoving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcDcsSaveLoving value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcDcsSaveLoving() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcDcsSaveLoving value)  $default,){
final _that = this;
switch (_that) {
case _BmcDcsSaveLoving():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcDcsSaveLoving value)?  $default,){
final _that = this;
switch (_that) {
case _BmcDcsSaveLoving() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<BmcDcsSaveHeader>? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode, @JsonKey(name: 'Result')  bool? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcDcsSaveLoving() when $default != null:
return $default(_that.responseCode,_that.errorCode,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<BmcDcsSaveHeader>? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode, @JsonKey(name: 'Result')  bool? result)  $default,) {final _that = this;
switch (_that) {
case _BmcDcsSaveLoving():
return $default(_that.responseCode,_that.errorCode,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response_Code')  List<BmcDcsSaveHeader>? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode, @JsonKey(name: 'Result')  bool? result)?  $default,) {final _that = this;
switch (_that) {
case _BmcDcsSaveLoving() when $default != null:
return $default(_that.responseCode,_that.errorCode,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcDcsSaveLoving implements BmcDcsSaveLoving {
  const _BmcDcsSaveLoving({@JsonKey(name: 'Response_Code') final  List<BmcDcsSaveHeader>? responseCode, @JsonKey(name: 'ERROR_Code') this.errorCode, @JsonKey(name: 'Result') this.result}): _responseCode = responseCode;
  factory _BmcDcsSaveLoving.fromJson(Map<String, dynamic> json) => _$BmcDcsSaveLovingFromJson(json);

 final  List<BmcDcsSaveHeader>? _responseCode;
@override@JsonKey(name: 'Response_Code') List<BmcDcsSaveHeader>? get responseCode {
  final value = _responseCode;
  if (value == null) return null;
  if (_responseCode is EqualUnmodifiableListView) return _responseCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;
@override@JsonKey(name: 'Result') final  bool? result;

/// Create a copy of BmcDcsSaveLoving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcDcsSaveLovingCopyWith<_BmcDcsSaveLoving> get copyWith => __$BmcDcsSaveLovingCopyWithImpl<_BmcDcsSaveLoving>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcDcsSaveLovingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcDcsSaveLoving&&const DeepCollectionEquality().equals(other._responseCode, _responseCode)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_responseCode),errorCode,result);

@override
String toString() {
  return 'BmcDcsSaveLoving(responseCode: $responseCode, errorCode: $errorCode, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BmcDcsSaveLovingCopyWith<$Res> implements $BmcDcsSaveLovingCopyWith<$Res> {
  factory _$BmcDcsSaveLovingCopyWith(_BmcDcsSaveLoving value, $Res Function(_BmcDcsSaveLoving) _then) = __$BmcDcsSaveLovingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response_Code') List<BmcDcsSaveHeader>? responseCode,@JsonKey(name: 'ERROR_Code') String? errorCode,@JsonKey(name: 'Result') bool? result
});




}
/// @nodoc
class __$BmcDcsSaveLovingCopyWithImpl<$Res>
    implements _$BmcDcsSaveLovingCopyWith<$Res> {
  __$BmcDcsSaveLovingCopyWithImpl(this._self, this._then);

  final _BmcDcsSaveLoving _self;
  final $Res Function(_BmcDcsSaveLoving) _then;

/// Create a copy of BmcDcsSaveLoving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? responseCode = freezed,Object? errorCode = freezed,Object? result = freezed,}) {
  return _then(_BmcDcsSaveLoving(
responseCode: freezed == responseCode ? _self._responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<BmcDcsSaveHeader>?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}


/// @nodoc
mixin _$BmcDcsSaveHeader {

@JsonKey(name: 'PK_ID') String? get pkId;@JsonKey(name: 'Status') String? get status;@JsonKey(name: 'Result') String? get result;
/// Create a copy of BmcDcsSaveHeader
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcDcsSaveHeaderCopyWith<BmcDcsSaveHeader> get copyWith => _$BmcDcsSaveHeaderCopyWithImpl<BmcDcsSaveHeader>(this as BmcDcsSaveHeader, _$identity);

  /// Serializes this BmcDcsSaveHeader to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcDcsSaveHeader&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.status, status) || other.status == status)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pkId,status,result);

@override
String toString() {
  return 'BmcDcsSaveHeader(pkId: $pkId, status: $status, result: $result)';
}


}

/// @nodoc
abstract mixin class $BmcDcsSaveHeaderCopyWith<$Res>  {
  factory $BmcDcsSaveHeaderCopyWith(BmcDcsSaveHeader value, $Res Function(BmcDcsSaveHeader) _then) = _$BmcDcsSaveHeaderCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'PK_ID') String? pkId,@JsonKey(name: 'Status') String? status,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$BmcDcsSaveHeaderCopyWithImpl<$Res>
    implements $BmcDcsSaveHeaderCopyWith<$Res> {
  _$BmcDcsSaveHeaderCopyWithImpl(this._self, this._then);

  final BmcDcsSaveHeader _self;
  final $Res Function(BmcDcsSaveHeader) _then;

/// Create a copy of BmcDcsSaveHeader
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pkId = freezed,Object? status = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcDcsSaveHeader].
extension BmcDcsSaveHeaderPatterns on BmcDcsSaveHeader {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcDcsSaveHeader value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcDcsSaveHeader() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcDcsSaveHeader value)  $default,){
final _that = this;
switch (_that) {
case _BmcDcsSaveHeader():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcDcsSaveHeader value)?  $default,){
final _that = this;
switch (_that) {
case _BmcDcsSaveHeader() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_ID')  String? pkId, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcDcsSaveHeader() when $default != null:
return $default(_that.pkId,_that.status,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_ID')  String? pkId, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _BmcDcsSaveHeader():
return $default(_that.pkId,_that.status,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'PK_ID')  String? pkId, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _BmcDcsSaveHeader() when $default != null:
return $default(_that.pkId,_that.status,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcDcsSaveHeader implements BmcDcsSaveHeader {
  const _BmcDcsSaveHeader({@JsonKey(name: 'PK_ID') this.pkId, @JsonKey(name: 'Status') this.status, @JsonKey(name: 'Result') this.result});
  factory _BmcDcsSaveHeader.fromJson(Map<String, dynamic> json) => _$BmcDcsSaveHeaderFromJson(json);

@override@JsonKey(name: 'PK_ID') final  String? pkId;
@override@JsonKey(name: 'Status') final  String? status;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of BmcDcsSaveHeader
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcDcsSaveHeaderCopyWith<_BmcDcsSaveHeader> get copyWith => __$BmcDcsSaveHeaderCopyWithImpl<_BmcDcsSaveHeader>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcDcsSaveHeaderToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcDcsSaveHeader&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.status, status) || other.status == status)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pkId,status,result);

@override
String toString() {
  return 'BmcDcsSaveHeader(pkId: $pkId, status: $status, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BmcDcsSaveHeaderCopyWith<$Res> implements $BmcDcsSaveHeaderCopyWith<$Res> {
  factory _$BmcDcsSaveHeaderCopyWith(_BmcDcsSaveHeader value, $Res Function(_BmcDcsSaveHeader) _then) = __$BmcDcsSaveHeaderCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'PK_ID') String? pkId,@JsonKey(name: 'Status') String? status,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$BmcDcsSaveHeaderCopyWithImpl<$Res>
    implements _$BmcDcsSaveHeaderCopyWith<$Res> {
  __$BmcDcsSaveHeaderCopyWithImpl(this._self, this._then);

  final _BmcDcsSaveHeader _self;
  final $Res Function(_BmcDcsSaveHeader) _then;

/// Create a copy of BmcDcsSaveHeader
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pkId = freezed,Object? status = freezed,Object? result = freezed,}) {
  return _then(_BmcDcsSaveHeader(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcDcsPostResponse {

@JsonKey(name: 'Loving') List<BmcDcsPostLoving>? get loving;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'Error') String? get error;
/// Create a copy of BmcDcsPostResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcDcsPostResponseCopyWith<BmcDcsPostResponse> get copyWith => _$BmcDcsPostResponseCopyWithImpl<BmcDcsPostResponse>(this as BmcDcsPostResponse, _$identity);

  /// Serializes this BmcDcsPostResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcDcsPostResponse&&const DeepCollectionEquality().equals(other.loving, loving)&&(identical(other.result, result) || other.result == result)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving),result,error);

@override
String toString() {
  return 'BmcDcsPostResponse(loving: $loving, result: $result, error: $error)';
}


}

/// @nodoc
abstract mixin class $BmcDcsPostResponseCopyWith<$Res>  {
  factory $BmcDcsPostResponseCopyWith(BmcDcsPostResponse value, $Res Function(BmcDcsPostResponse) _then) = _$BmcDcsPostResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<BmcDcsPostLoving>? loving,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$BmcDcsPostResponseCopyWithImpl<$Res>
    implements $BmcDcsPostResponseCopyWith<$Res> {
  _$BmcDcsPostResponseCopyWithImpl(this._self, this._then);

  final BmcDcsPostResponse _self;
  final $Res Function(BmcDcsPostResponse) _then;

/// Create a copy of BmcDcsPostResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,Object? result = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<BmcDcsPostLoving>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcDcsPostResponse].
extension BmcDcsPostResponsePatterns on BmcDcsPostResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcDcsPostResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcDcsPostResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcDcsPostResponse value)  $default,){
final _that = this;
switch (_that) {
case _BmcDcsPostResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcDcsPostResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BmcDcsPostResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<BmcDcsPostLoving>? loving, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcDcsPostResponse() when $default != null:
return $default(_that.loving,_that.result,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<BmcDcsPostLoving>? loving, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _BmcDcsPostResponse():
return $default(_that.loving,_that.result,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<BmcDcsPostLoving>? loving, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _BmcDcsPostResponse() when $default != null:
return $default(_that.loving,_that.result,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcDcsPostResponse implements BmcDcsPostResponse {
  const _BmcDcsPostResponse({@JsonKey(name: 'Loving') final  List<BmcDcsPostLoving>? loving, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'Error') this.error}): _loving = loving;
  factory _BmcDcsPostResponse.fromJson(Map<String, dynamic> json) => _$BmcDcsPostResponseFromJson(json);

 final  List<BmcDcsPostLoving>? _loving;
@override@JsonKey(name: 'Loving') List<BmcDcsPostLoving>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of BmcDcsPostResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcDcsPostResponseCopyWith<_BmcDcsPostResponse> get copyWith => __$BmcDcsPostResponseCopyWithImpl<_BmcDcsPostResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcDcsPostResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcDcsPostResponse&&const DeepCollectionEquality().equals(other._loving, _loving)&&(identical(other.result, result) || other.result == result)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving),result,error);

@override
String toString() {
  return 'BmcDcsPostResponse(loving: $loving, result: $result, error: $error)';
}


}

/// @nodoc
abstract mixin class _$BmcDcsPostResponseCopyWith<$Res> implements $BmcDcsPostResponseCopyWith<$Res> {
  factory _$BmcDcsPostResponseCopyWith(_BmcDcsPostResponse value, $Res Function(_BmcDcsPostResponse) _then) = __$BmcDcsPostResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<BmcDcsPostLoving>? loving,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$BmcDcsPostResponseCopyWithImpl<$Res>
    implements _$BmcDcsPostResponseCopyWith<$Res> {
  __$BmcDcsPostResponseCopyWithImpl(this._self, this._then);

  final _BmcDcsPostResponse _self;
  final $Res Function(_BmcDcsPostResponse) _then;

/// Create a copy of BmcDcsPostResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,Object? result = freezed,Object? error = freezed,}) {
  return _then(_BmcDcsPostResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<BmcDcsPostLoving>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcDcsPostLoving {

@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'Response_Code') String? get responseCode;@JsonKey(name: 'ERROR_Code') String? get errorCode;
/// Create a copy of BmcDcsPostLoving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcDcsPostLovingCopyWith<BmcDcsPostLoving> get copyWith => _$BmcDcsPostLovingCopyWithImpl<BmcDcsPostLoving>(this as BmcDcsPostLoving, _$identity);

  /// Serializes this BmcDcsPostLoving to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcDcsPostLoving&&(identical(other.result, result) || other.result == result)&&(identical(other.responseCode, responseCode) || other.responseCode == responseCode)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,responseCode,errorCode);

@override
String toString() {
  return 'BmcDcsPostLoving(result: $result, responseCode: $responseCode, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $BmcDcsPostLovingCopyWith<$Res>  {
  factory $BmcDcsPostLovingCopyWith(BmcDcsPostLoving value, $Res Function(BmcDcsPostLoving) _then) = _$BmcDcsPostLovingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Response_Code') String? responseCode,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class _$BmcDcsPostLovingCopyWithImpl<$Res>
    implements $BmcDcsPostLovingCopyWith<$Res> {
  _$BmcDcsPostLovingCopyWithImpl(this._self, this._then);

  final BmcDcsPostLoving _self;
  final $Res Function(BmcDcsPostLoving) _then;

/// Create a copy of BmcDcsPostLoving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? responseCode = freezed,Object? errorCode = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcDcsPostLoving].
extension BmcDcsPostLovingPatterns on BmcDcsPostLoving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcDcsPostLoving value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcDcsPostLoving() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcDcsPostLoving value)  $default,){
final _that = this;
switch (_that) {
case _BmcDcsPostLoving():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcDcsPostLoving value)?  $default,){
final _that = this;
switch (_that) {
case _BmcDcsPostLoving() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcDcsPostLoving() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _BmcDcsPostLoving():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _BmcDcsPostLoving() when $default != null:
return $default(_that.result,_that.responseCode,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcDcsPostLoving implements BmcDcsPostLoving {
  const _BmcDcsPostLoving({@JsonKey(name: 'Result') this.result, @JsonKey(name: 'Response_Code') this.responseCode, @JsonKey(name: 'ERROR_Code') this.errorCode});
  factory _BmcDcsPostLoving.fromJson(Map<String, dynamic> json) => _$BmcDcsPostLovingFromJson(json);

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'Response_Code') final  String? responseCode;
@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;

/// Create a copy of BmcDcsPostLoving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcDcsPostLovingCopyWith<_BmcDcsPostLoving> get copyWith => __$BmcDcsPostLovingCopyWithImpl<_BmcDcsPostLoving>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcDcsPostLovingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcDcsPostLoving&&(identical(other.result, result) || other.result == result)&&(identical(other.responseCode, responseCode) || other.responseCode == responseCode)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,responseCode,errorCode);

@override
String toString() {
  return 'BmcDcsPostLoving(result: $result, responseCode: $responseCode, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$BmcDcsPostLovingCopyWith<$Res> implements $BmcDcsPostLovingCopyWith<$Res> {
  factory _$BmcDcsPostLovingCopyWith(_BmcDcsPostLoving value, $Res Function(_BmcDcsPostLoving) _then) = __$BmcDcsPostLovingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Response_Code') String? responseCode,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class __$BmcDcsPostLovingCopyWithImpl<$Res>
    implements _$BmcDcsPostLovingCopyWith<$Res> {
  __$BmcDcsPostLovingCopyWithImpl(this._self, this._then);

  final _BmcDcsPostLoving _self;
  final $Res Function(_BmcDcsPostLoving) _then;

/// Create a copy of BmcDcsPostLoving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? responseCode = freezed,Object? errorCode = freezed,}) {
  return _then(_BmcDcsPostLoving(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcGetDataResponse {

@JsonKey(name: 'Loving') List<BmcGetLoving>? get loving;
/// Create a copy of BmcGetDataResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcGetDataResponseCopyWith<BmcGetDataResponse> get copyWith => _$BmcGetDataResponseCopyWithImpl<BmcGetDataResponse>(this as BmcGetDataResponse, _$identity);

  /// Serializes this BmcGetDataResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcGetDataResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'BmcGetDataResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $BmcGetDataResponseCopyWith<$Res>  {
  factory $BmcGetDataResponseCopyWith(BmcGetDataResponse value, $Res Function(BmcGetDataResponse) _then) = _$BmcGetDataResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<BmcGetLoving>? loving
});




}
/// @nodoc
class _$BmcGetDataResponseCopyWithImpl<$Res>
    implements $BmcGetDataResponseCopyWith<$Res> {
  _$BmcGetDataResponseCopyWithImpl(this._self, this._then);

  final BmcGetDataResponse _self;
  final $Res Function(BmcGetDataResponse) _then;

/// Create a copy of BmcGetDataResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<BmcGetLoving>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcGetDataResponse].
extension BmcGetDataResponsePatterns on BmcGetDataResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcGetDataResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcGetDataResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcGetDataResponse value)  $default,){
final _that = this;
switch (_that) {
case _BmcGetDataResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcGetDataResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BmcGetDataResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<BmcGetLoving>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcGetDataResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<BmcGetLoving>? loving)  $default,) {final _that = this;
switch (_that) {
case _BmcGetDataResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<BmcGetLoving>? loving)?  $default,) {final _that = this;
switch (_that) {
case _BmcGetDataResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcGetDataResponse implements BmcGetDataResponse {
  const _BmcGetDataResponse({@JsonKey(name: 'Loving') final  List<BmcGetLoving>? loving}): _loving = loving;
  factory _BmcGetDataResponse.fromJson(Map<String, dynamic> json) => _$BmcGetDataResponseFromJson(json);

 final  List<BmcGetLoving>? _loving;
@override@JsonKey(name: 'Loving') List<BmcGetLoving>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of BmcGetDataResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcGetDataResponseCopyWith<_BmcGetDataResponse> get copyWith => __$BmcGetDataResponseCopyWithImpl<_BmcGetDataResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcGetDataResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcGetDataResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'BmcGetDataResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$BmcGetDataResponseCopyWith<$Res> implements $BmcGetDataResponseCopyWith<$Res> {
  factory _$BmcGetDataResponseCopyWith(_BmcGetDataResponse value, $Res Function(_BmcGetDataResponse) _then) = __$BmcGetDataResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<BmcGetLoving>? loving
});




}
/// @nodoc
class __$BmcGetDataResponseCopyWithImpl<$Res>
    implements _$BmcGetDataResponseCopyWith<$Res> {
  __$BmcGetDataResponseCopyWithImpl(this._self, this._then);

  final _BmcGetDataResponse _self;
  final $Res Function(_BmcGetDataResponse) _then;

/// Create a copy of BmcGetDataResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_BmcGetDataResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<BmcGetLoving>?,
  ));
}


}


/// @nodoc
mixin _$BmcGetLoving {

@JsonKey(name: 'Response_Code') List<BmcTripRow>? get responseCode;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'ERROR_Code') String? get errorCode;
/// Create a copy of BmcGetLoving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcGetLovingCopyWith<BmcGetLoving> get copyWith => _$BmcGetLovingCopyWithImpl<BmcGetLoving>(this as BmcGetLoving, _$identity);

  /// Serializes this BmcGetLoving to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcGetLoving&&const DeepCollectionEquality().equals(other.responseCode, responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(responseCode),result,errorCode);

@override
String toString() {
  return 'BmcGetLoving(responseCode: $responseCode, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $BmcGetLovingCopyWith<$Res>  {
  factory $BmcGetLovingCopyWith(BmcGetLoving value, $Res Function(BmcGetLoving) _then) = _$BmcGetLovingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response_Code') List<BmcTripRow>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class _$BmcGetLovingCopyWithImpl<$Res>
    implements $BmcGetLovingCopyWith<$Res> {
  _$BmcGetLovingCopyWithImpl(this._self, this._then);

  final BmcGetLoving _self;
  final $Res Function(BmcGetLoving) _then;

/// Create a copy of BmcGetLoving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_self.copyWith(
responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<BmcTripRow>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcGetLoving].
extension BmcGetLovingPatterns on BmcGetLoving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcGetLoving value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcGetLoving() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcGetLoving value)  $default,){
final _that = this;
switch (_that) {
case _BmcGetLoving():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcGetLoving value)?  $default,){
final _that = this;
switch (_that) {
case _BmcGetLoving() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<BmcTripRow>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcGetLoving() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<BmcTripRow>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _BmcGetLoving():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response_Code')  List<BmcTripRow>? responseCode, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _BmcGetLoving() when $default != null:
return $default(_that.responseCode,_that.result,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcGetLoving implements BmcGetLoving {
  const _BmcGetLoving({@JsonKey(name: 'Response_Code') final  List<BmcTripRow>? responseCode, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'ERROR_Code') this.errorCode}): _responseCode = responseCode;
  factory _BmcGetLoving.fromJson(Map<String, dynamic> json) => _$BmcGetLovingFromJson(json);

 final  List<BmcTripRow>? _responseCode;
@override@JsonKey(name: 'Response_Code') List<BmcTripRow>? get responseCode {
  final value = _responseCode;
  if (value == null) return null;
  if (_responseCode is EqualUnmodifiableListView) return _responseCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;

/// Create a copy of BmcGetLoving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcGetLovingCopyWith<_BmcGetLoving> get copyWith => __$BmcGetLovingCopyWithImpl<_BmcGetLoving>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcGetLovingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcGetLoving&&const DeepCollectionEquality().equals(other._responseCode, _responseCode)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_responseCode),result,errorCode);

@override
String toString() {
  return 'BmcGetLoving(responseCode: $responseCode, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$BmcGetLovingCopyWith<$Res> implements $BmcGetLovingCopyWith<$Res> {
  factory _$BmcGetLovingCopyWith(_BmcGetLoving value, $Res Function(_BmcGetLoving) _then) = __$BmcGetLovingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response_Code') List<BmcTripRow>? responseCode,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class __$BmcGetLovingCopyWithImpl<$Res>
    implements _$BmcGetLovingCopyWith<$Res> {
  __$BmcGetLovingCopyWithImpl(this._self, this._then);

  final _BmcGetLoving _self;
  final $Res Function(_BmcGetLoving) _then;

/// Create a copy of BmcGetLoving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? responseCode = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_BmcGetLoving(
responseCode: freezed == responseCode ? _self._responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<BmcTripRow>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcTripRow {

@JsonKey(name: 'PK_Id') String? get pkId;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'FATKG') String? get fatKg;@JsonKey(name: 'SNFKG') String? get snfKg;@JsonKey(name: 'FAT') String? get fat;@JsonKey(name: 'SNF') String? get snf;@JsonKey(name: 'Temp') String? get temp;@JsonKey(name: 'Vehicle_No') String? get vehicleNo;
/// Create a copy of BmcTripRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcTripRowCopyWith<BmcTripRow> get copyWith => _$BmcTripRowCopyWithImpl<BmcTripRow>(this as BmcTripRow, _$identity);

  /// Serializes this BmcTripRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcTripRow&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.vehicleNo, vehicleNo) || other.vehicleNo == vehicleNo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pkId,qty,fatKg,snfKg,fat,snf,temp,vehicleNo);

@override
String toString() {
  return 'BmcTripRow(pkId: $pkId, qty: $qty, fatKg: $fatKg, snfKg: $snfKg, fat: $fat, snf: $snf, temp: $temp, vehicleNo: $vehicleNo)';
}


}

/// @nodoc
abstract mixin class $BmcTripRowCopyWith<$Res>  {
  factory $BmcTripRowCopyWith(BmcTripRow value, $Res Function(BmcTripRow) _then) = _$BmcTripRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'PK_Id') String? pkId,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'Temp') String? temp,@JsonKey(name: 'Vehicle_No') String? vehicleNo
});




}
/// @nodoc
class _$BmcTripRowCopyWithImpl<$Res>
    implements $BmcTripRowCopyWith<$Res> {
  _$BmcTripRowCopyWithImpl(this._self, this._then);

  final BmcTripRow _self;
  final $Res Function(BmcTripRow) _then;

/// Create a copy of BmcTripRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pkId = freezed,Object? qty = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? fat = freezed,Object? snf = freezed,Object? temp = freezed,Object? vehicleNo = freezed,}) {
  return _then(_self.copyWith(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,temp: freezed == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as String?,vehicleNo: freezed == vehicleNo ? _self.vehicleNo : vehicleNo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcTripRow].
extension BmcTripRowPatterns on BmcTripRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcTripRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcTripRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcTripRow value)  $default,){
final _that = this;
switch (_that) {
case _BmcTripRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcTripRow value)?  $default,){
final _that = this;
switch (_that) {
case _BmcTripRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_Id')  String? pkId, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'Vehicle_No')  String? vehicleNo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcTripRow() when $default != null:
return $default(_that.pkId,_that.qty,_that.fatKg,_that.snfKg,_that.fat,_that.snf,_that.temp,_that.vehicleNo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'PK_Id')  String? pkId, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'Vehicle_No')  String? vehicleNo)  $default,) {final _that = this;
switch (_that) {
case _BmcTripRow():
return $default(_that.pkId,_that.qty,_that.fatKg,_that.snfKg,_that.fat,_that.snf,_that.temp,_that.vehicleNo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'PK_Id')  String? pkId, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'Vehicle_No')  String? vehicleNo)?  $default,) {final _that = this;
switch (_that) {
case _BmcTripRow() when $default != null:
return $default(_that.pkId,_that.qty,_that.fatKg,_that.snfKg,_that.fat,_that.snf,_that.temp,_that.vehicleNo);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcTripRow implements BmcTripRow {
  const _BmcTripRow({@JsonKey(name: 'PK_Id') this.pkId, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'FATKG') this.fatKg, @JsonKey(name: 'SNFKG') this.snfKg, @JsonKey(name: 'FAT') this.fat, @JsonKey(name: 'SNF') this.snf, @JsonKey(name: 'Temp') this.temp, @JsonKey(name: 'Vehicle_No') this.vehicleNo});
  factory _BmcTripRow.fromJson(Map<String, dynamic> json) => _$BmcTripRowFromJson(json);

@override@JsonKey(name: 'PK_Id') final  String? pkId;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'FATKG') final  String? fatKg;
@override@JsonKey(name: 'SNFKG') final  String? snfKg;
@override@JsonKey(name: 'FAT') final  String? fat;
@override@JsonKey(name: 'SNF') final  String? snf;
@override@JsonKey(name: 'Temp') final  String? temp;
@override@JsonKey(name: 'Vehicle_No') final  String? vehicleNo;

/// Create a copy of BmcTripRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcTripRowCopyWith<_BmcTripRow> get copyWith => __$BmcTripRowCopyWithImpl<_BmcTripRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcTripRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcTripRow&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.vehicleNo, vehicleNo) || other.vehicleNo == vehicleNo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pkId,qty,fatKg,snfKg,fat,snf,temp,vehicleNo);

@override
String toString() {
  return 'BmcTripRow(pkId: $pkId, qty: $qty, fatKg: $fatKg, snfKg: $snfKg, fat: $fat, snf: $snf, temp: $temp, vehicleNo: $vehicleNo)';
}


}

/// @nodoc
abstract mixin class _$BmcTripRowCopyWith<$Res> implements $BmcTripRowCopyWith<$Res> {
  factory _$BmcTripRowCopyWith(_BmcTripRow value, $Res Function(_BmcTripRow) _then) = __$BmcTripRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'PK_Id') String? pkId,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'Temp') String? temp,@JsonKey(name: 'Vehicle_No') String? vehicleNo
});




}
/// @nodoc
class __$BmcTripRowCopyWithImpl<$Res>
    implements _$BmcTripRowCopyWith<$Res> {
  __$BmcTripRowCopyWithImpl(this._self, this._then);

  final _BmcTripRow _self;
  final $Res Function(_BmcTripRow) _then;

/// Create a copy of BmcTripRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pkId = freezed,Object? qty = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? fat = freezed,Object? snf = freezed,Object? temp = freezed,Object? vehicleNo = freezed,}) {
  return _then(_BmcTripRow(
pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,temp: freezed == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as String?,vehicleNo: freezed == vehicleNo ? _self.vehicleNo : vehicleNo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
