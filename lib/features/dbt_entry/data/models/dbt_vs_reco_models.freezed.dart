// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dbt_vs_reco_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MpIncentiveEntryVsRecoResponse {

@JsonKey(name: 'MPIncentiveEntryVsReco') List<DbtVsRecoRow>? get rows;@JsonKey(name: 'Error') String? get error;
/// Create a copy of MpIncentiveEntryVsRecoResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MpIncentiveEntryVsRecoResponseCopyWith<MpIncentiveEntryVsRecoResponse> get copyWith => _$MpIncentiveEntryVsRecoResponseCopyWithImpl<MpIncentiveEntryVsRecoResponse>(this as MpIncentiveEntryVsRecoResponse, _$identity);

  /// Serializes this MpIncentiveEntryVsRecoResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MpIncentiveEntryVsRecoResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),error);

@override
String toString() {
  return 'MpIncentiveEntryVsRecoResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class $MpIncentiveEntryVsRecoResponseCopyWith<$Res>  {
  factory $MpIncentiveEntryVsRecoResponseCopyWith(MpIncentiveEntryVsRecoResponse value, $Res Function(MpIncentiveEntryVsRecoResponse) _then) = _$MpIncentiveEntryVsRecoResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPIncentiveEntryVsReco') List<DbtVsRecoRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$MpIncentiveEntryVsRecoResponseCopyWithImpl<$Res>
    implements $MpIncentiveEntryVsRecoResponseCopyWith<$Res> {
  _$MpIncentiveEntryVsRecoResponseCopyWithImpl(this._self, this._then);

  final MpIncentiveEntryVsRecoResponse _self;
  final $Res Function(MpIncentiveEntryVsRecoResponse) _then;

/// Create a copy of MpIncentiveEntryVsRecoResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<DbtVsRecoRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MpIncentiveEntryVsRecoResponse].
extension MpIncentiveEntryVsRecoResponsePatterns on MpIncentiveEntryVsRecoResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MpIncentiveEntryVsRecoResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MpIncentiveEntryVsRecoResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MpIncentiveEntryVsRecoResponse value)  $default,){
final _that = this;
switch (_that) {
case _MpIncentiveEntryVsRecoResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MpIncentiveEntryVsRecoResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MpIncentiveEntryVsRecoResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPIncentiveEntryVsReco')  List<DbtVsRecoRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MpIncentiveEntryVsRecoResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPIncentiveEntryVsReco')  List<DbtVsRecoRow>? rows, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _MpIncentiveEntryVsRecoResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPIncentiveEntryVsReco')  List<DbtVsRecoRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _MpIncentiveEntryVsRecoResponse() when $default != null:
return $default(_that.rows,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MpIncentiveEntryVsRecoResponse implements MpIncentiveEntryVsRecoResponse {
  const _MpIncentiveEntryVsRecoResponse({@JsonKey(name: 'MPIncentiveEntryVsReco') final  List<DbtVsRecoRow>? rows, @JsonKey(name: 'Error') this.error}): _rows = rows;
  factory _MpIncentiveEntryVsRecoResponse.fromJson(Map<String, dynamic> json) => _$MpIncentiveEntryVsRecoResponseFromJson(json);

 final  List<DbtVsRecoRow>? _rows;
@override@JsonKey(name: 'MPIncentiveEntryVsReco') List<DbtVsRecoRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of MpIncentiveEntryVsRecoResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MpIncentiveEntryVsRecoResponseCopyWith<_MpIncentiveEntryVsRecoResponse> get copyWith => __$MpIncentiveEntryVsRecoResponseCopyWithImpl<_MpIncentiveEntryVsRecoResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MpIncentiveEntryVsRecoResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MpIncentiveEntryVsRecoResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),error);

@override
String toString() {
  return 'MpIncentiveEntryVsRecoResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class _$MpIncentiveEntryVsRecoResponseCopyWith<$Res> implements $MpIncentiveEntryVsRecoResponseCopyWith<$Res> {
  factory _$MpIncentiveEntryVsRecoResponseCopyWith(_MpIncentiveEntryVsRecoResponse value, $Res Function(_MpIncentiveEntryVsRecoResponse) _then) = __$MpIncentiveEntryVsRecoResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPIncentiveEntryVsReco') List<DbtVsRecoRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$MpIncentiveEntryVsRecoResponseCopyWithImpl<$Res>
    implements _$MpIncentiveEntryVsRecoResponseCopyWith<$Res> {
  __$MpIncentiveEntryVsRecoResponseCopyWithImpl(this._self, this._then);

  final _MpIncentiveEntryVsRecoResponse _self;
  final $Res Function(_MpIncentiveEntryVsRecoResponse) _then;

/// Create a copy of MpIncentiveEntryVsRecoResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_MpIncentiveEntryVsRecoResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<DbtVsRecoRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DbtVsRecoRow {

@JsonKey(name: 'Zone Code') String? get zoneCode;@JsonKey(name: 'Zone Name') String? get zoneName;@JsonKey(name: 'DCS Code') String? get dcsCode;@JsonKey(name: 'DCS Name') String? get dcsName;@JsonKey(name: 'Reco Qty') String? get recoQty;@JsonKey(name: 'MP Count') String? get mpCount;@JsonKey(name: 'Incentive Qty') String? get incentiveQty;@JsonKey(name: 'Status') String? get status;@JsonKey(name: 'Result') String? get result;
/// Create a copy of DbtVsRecoRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DbtVsRecoRowCopyWith<DbtVsRecoRow> get copyWith => _$DbtVsRecoRowCopyWithImpl<DbtVsRecoRow>(this as DbtVsRecoRow, _$identity);

  /// Serializes this DbtVsRecoRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DbtVsRecoRow&&(identical(other.zoneCode, zoneCode) || other.zoneCode == zoneCode)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.dcsCode, dcsCode) || other.dcsCode == dcsCode)&&(identical(other.dcsName, dcsName) || other.dcsName == dcsName)&&(identical(other.recoQty, recoQty) || other.recoQty == recoQty)&&(identical(other.mpCount, mpCount) || other.mpCount == mpCount)&&(identical(other.incentiveQty, incentiveQty) || other.incentiveQty == incentiveQty)&&(identical(other.status, status) || other.status == status)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,zoneCode,zoneName,dcsCode,dcsName,recoQty,mpCount,incentiveQty,status,result);

@override
String toString() {
  return 'DbtVsRecoRow(zoneCode: $zoneCode, zoneName: $zoneName, dcsCode: $dcsCode, dcsName: $dcsName, recoQty: $recoQty, mpCount: $mpCount, incentiveQty: $incentiveQty, status: $status, result: $result)';
}


}

/// @nodoc
abstract mixin class $DbtVsRecoRowCopyWith<$Res>  {
  factory $DbtVsRecoRowCopyWith(DbtVsRecoRow value, $Res Function(DbtVsRecoRow) _then) = _$DbtVsRecoRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Zone Code') String? zoneCode,@JsonKey(name: 'Zone Name') String? zoneName,@JsonKey(name: 'DCS Code') String? dcsCode,@JsonKey(name: 'DCS Name') String? dcsName,@JsonKey(name: 'Reco Qty') String? recoQty,@JsonKey(name: 'MP Count') String? mpCount,@JsonKey(name: 'Incentive Qty') String? incentiveQty,@JsonKey(name: 'Status') String? status,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$DbtVsRecoRowCopyWithImpl<$Res>
    implements $DbtVsRecoRowCopyWith<$Res> {
  _$DbtVsRecoRowCopyWithImpl(this._self, this._then);

  final DbtVsRecoRow _self;
  final $Res Function(DbtVsRecoRow) _then;

/// Create a copy of DbtVsRecoRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? zoneCode = freezed,Object? zoneName = freezed,Object? dcsCode = freezed,Object? dcsName = freezed,Object? recoQty = freezed,Object? mpCount = freezed,Object? incentiveQty = freezed,Object? status = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
zoneCode: freezed == zoneCode ? _self.zoneCode : zoneCode // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,dcsCode: freezed == dcsCode ? _self.dcsCode : dcsCode // ignore: cast_nullable_to_non_nullable
as String?,dcsName: freezed == dcsName ? _self.dcsName : dcsName // ignore: cast_nullable_to_non_nullable
as String?,recoQty: freezed == recoQty ? _self.recoQty : recoQty // ignore: cast_nullable_to_non_nullable
as String?,mpCount: freezed == mpCount ? _self.mpCount : mpCount // ignore: cast_nullable_to_non_nullable
as String?,incentiveQty: freezed == incentiveQty ? _self.incentiveQty : incentiveQty // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DbtVsRecoRow].
extension DbtVsRecoRowPatterns on DbtVsRecoRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DbtVsRecoRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DbtVsRecoRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DbtVsRecoRow value)  $default,){
final _that = this;
switch (_that) {
case _DbtVsRecoRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DbtVsRecoRow value)?  $default,){
final _that = this;
switch (_that) {
case _DbtVsRecoRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Zone Code')  String? zoneCode, @JsonKey(name: 'Zone Name')  String? zoneName, @JsonKey(name: 'DCS Code')  String? dcsCode, @JsonKey(name: 'DCS Name')  String? dcsName, @JsonKey(name: 'Reco Qty')  String? recoQty, @JsonKey(name: 'MP Count')  String? mpCount, @JsonKey(name: 'Incentive Qty')  String? incentiveQty, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DbtVsRecoRow() when $default != null:
return $default(_that.zoneCode,_that.zoneName,_that.dcsCode,_that.dcsName,_that.recoQty,_that.mpCount,_that.incentiveQty,_that.status,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Zone Code')  String? zoneCode, @JsonKey(name: 'Zone Name')  String? zoneName, @JsonKey(name: 'DCS Code')  String? dcsCode, @JsonKey(name: 'DCS Name')  String? dcsName, @JsonKey(name: 'Reco Qty')  String? recoQty, @JsonKey(name: 'MP Count')  String? mpCount, @JsonKey(name: 'Incentive Qty')  String? incentiveQty, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _DbtVsRecoRow():
return $default(_that.zoneCode,_that.zoneName,_that.dcsCode,_that.dcsName,_that.recoQty,_that.mpCount,_that.incentiveQty,_that.status,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Zone Code')  String? zoneCode, @JsonKey(name: 'Zone Name')  String? zoneName, @JsonKey(name: 'DCS Code')  String? dcsCode, @JsonKey(name: 'DCS Name')  String? dcsName, @JsonKey(name: 'Reco Qty')  String? recoQty, @JsonKey(name: 'MP Count')  String? mpCount, @JsonKey(name: 'Incentive Qty')  String? incentiveQty, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _DbtVsRecoRow() when $default != null:
return $default(_that.zoneCode,_that.zoneName,_that.dcsCode,_that.dcsName,_that.recoQty,_that.mpCount,_that.incentiveQty,_that.status,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DbtVsRecoRow implements DbtVsRecoRow {
  const _DbtVsRecoRow({@JsonKey(name: 'Zone Code') this.zoneCode, @JsonKey(name: 'Zone Name') this.zoneName, @JsonKey(name: 'DCS Code') this.dcsCode, @JsonKey(name: 'DCS Name') this.dcsName, @JsonKey(name: 'Reco Qty') this.recoQty, @JsonKey(name: 'MP Count') this.mpCount, @JsonKey(name: 'Incentive Qty') this.incentiveQty, @JsonKey(name: 'Status') this.status, @JsonKey(name: 'Result') this.result});
  factory _DbtVsRecoRow.fromJson(Map<String, dynamic> json) => _$DbtVsRecoRowFromJson(json);

@override@JsonKey(name: 'Zone Code') final  String? zoneCode;
@override@JsonKey(name: 'Zone Name') final  String? zoneName;
@override@JsonKey(name: 'DCS Code') final  String? dcsCode;
@override@JsonKey(name: 'DCS Name') final  String? dcsName;
@override@JsonKey(name: 'Reco Qty') final  String? recoQty;
@override@JsonKey(name: 'MP Count') final  String? mpCount;
@override@JsonKey(name: 'Incentive Qty') final  String? incentiveQty;
@override@JsonKey(name: 'Status') final  String? status;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of DbtVsRecoRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DbtVsRecoRowCopyWith<_DbtVsRecoRow> get copyWith => __$DbtVsRecoRowCopyWithImpl<_DbtVsRecoRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DbtVsRecoRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DbtVsRecoRow&&(identical(other.zoneCode, zoneCode) || other.zoneCode == zoneCode)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.dcsCode, dcsCode) || other.dcsCode == dcsCode)&&(identical(other.dcsName, dcsName) || other.dcsName == dcsName)&&(identical(other.recoQty, recoQty) || other.recoQty == recoQty)&&(identical(other.mpCount, mpCount) || other.mpCount == mpCount)&&(identical(other.incentiveQty, incentiveQty) || other.incentiveQty == incentiveQty)&&(identical(other.status, status) || other.status == status)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,zoneCode,zoneName,dcsCode,dcsName,recoQty,mpCount,incentiveQty,status,result);

@override
String toString() {
  return 'DbtVsRecoRow(zoneCode: $zoneCode, zoneName: $zoneName, dcsCode: $dcsCode, dcsName: $dcsName, recoQty: $recoQty, mpCount: $mpCount, incentiveQty: $incentiveQty, status: $status, result: $result)';
}


}

/// @nodoc
abstract mixin class _$DbtVsRecoRowCopyWith<$Res> implements $DbtVsRecoRowCopyWith<$Res> {
  factory _$DbtVsRecoRowCopyWith(_DbtVsRecoRow value, $Res Function(_DbtVsRecoRow) _then) = __$DbtVsRecoRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Zone Code') String? zoneCode,@JsonKey(name: 'Zone Name') String? zoneName,@JsonKey(name: 'DCS Code') String? dcsCode,@JsonKey(name: 'DCS Name') String? dcsName,@JsonKey(name: 'Reco Qty') String? recoQty,@JsonKey(name: 'MP Count') String? mpCount,@JsonKey(name: 'Incentive Qty') String? incentiveQty,@JsonKey(name: 'Status') String? status,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$DbtVsRecoRowCopyWithImpl<$Res>
    implements _$DbtVsRecoRowCopyWith<$Res> {
  __$DbtVsRecoRowCopyWithImpl(this._self, this._then);

  final _DbtVsRecoRow _self;
  final $Res Function(_DbtVsRecoRow) _then;

/// Create a copy of DbtVsRecoRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? zoneCode = freezed,Object? zoneName = freezed,Object? dcsCode = freezed,Object? dcsName = freezed,Object? recoQty = freezed,Object? mpCount = freezed,Object? incentiveQty = freezed,Object? status = freezed,Object? result = freezed,}) {
  return _then(_DbtVsRecoRow(
zoneCode: freezed == zoneCode ? _self.zoneCode : zoneCode // ignore: cast_nullable_to_non_nullable
as String?,zoneName: freezed == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String?,dcsCode: freezed == dcsCode ? _self.dcsCode : dcsCode // ignore: cast_nullable_to_non_nullable
as String?,dcsName: freezed == dcsName ? _self.dcsName : dcsName // ignore: cast_nullable_to_non_nullable
as String?,recoQty: freezed == recoQty ? _self.recoQty : recoQty // ignore: cast_nullable_to_non_nullable
as String?,mpCount: freezed == mpCount ? _self.mpCount : mpCount // ignore: cast_nullable_to_non_nullable
as String?,incentiveQty: freezed == incentiveQty ? _self.incentiveQty : incentiveQty // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
