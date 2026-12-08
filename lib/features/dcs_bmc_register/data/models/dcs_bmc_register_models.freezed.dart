// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dcs_bmc_register_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DcsRegisterResponse {

@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterDCS') List<DcsRegisterRow>? get rows;@JsonKey(name: 'Error') String? get error;
/// Create a copy of DcsRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsRegisterResponseCopyWith<DcsRegisterResponse> get copyWith => _$DcsRegisterResponseCopyWithImpl<DcsRegisterResponse>(this as DcsRegisterResponse, _$identity);

  /// Serializes this DcsRegisterResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsRegisterResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),error);

@override
String toString() {
  return 'DcsRegisterResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class $DcsRegisterResponseCopyWith<$Res>  {
  factory $DcsRegisterResponseCopyWith(DcsRegisterResponse value, $Res Function(DcsRegisterResponse) _then) = _$DcsRegisterResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterDCS') List<DcsRegisterRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$DcsRegisterResponseCopyWithImpl<$Res>
    implements $DcsRegisterResponseCopyWith<$Res> {
  _$DcsRegisterResponseCopyWithImpl(this._self, this._then);

  final DcsRegisterResponse _self;
  final $Res Function(DcsRegisterResponse) _then;

/// Create a copy of DcsRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<DcsRegisterRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsRegisterResponse].
extension DcsRegisterResponsePatterns on DcsRegisterResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsRegisterResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsRegisterResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsRegisterResponse value)  $default,){
final _that = this;
switch (_that) {
case _DcsRegisterResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsRegisterResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DcsRegisterResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterDCS')  List<DcsRegisterRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsRegisterResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterDCS')  List<DcsRegisterRow>? rows, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _DcsRegisterResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterDCS')  List<DcsRegisterRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _DcsRegisterResponse() when $default != null:
return $default(_that.rows,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsRegisterResponse implements DcsRegisterResponse {
  const _DcsRegisterResponse({@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterDCS') final  List<DcsRegisterRow>? rows, @JsonKey(name: 'Error') this.error}): _rows = rows;
  factory _DcsRegisterResponse.fromJson(Map<String, dynamic> json) => _$DcsRegisterResponseFromJson(json);

 final  List<DcsRegisterRow>? _rows;
@override@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterDCS') List<DcsRegisterRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of DcsRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsRegisterResponseCopyWith<_DcsRegisterResponse> get copyWith => __$DcsRegisterResponseCopyWithImpl<_DcsRegisterResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsRegisterResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsRegisterResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),error);

@override
String toString() {
  return 'DcsRegisterResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class _$DcsRegisterResponseCopyWith<$Res> implements $DcsRegisterResponseCopyWith<$Res> {
  factory _$DcsRegisterResponseCopyWith(_DcsRegisterResponse value, $Res Function(_DcsRegisterResponse) _then) = __$DcsRegisterResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterDCS') List<DcsRegisterRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$DcsRegisterResponseCopyWithImpl<$Res>
    implements _$DcsRegisterResponseCopyWith<$Res> {
  __$DcsRegisterResponseCopyWithImpl(this._self, this._then);

  final _DcsRegisterResponse _self;
  final $Res Function(_DcsRegisterResponse) _then;

/// Create a copy of DcsRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_DcsRegisterResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<DcsRegisterRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsRegisterRow {

@JsonKey(name: 'SNO') String? get sno;@JsonKey(name: 'IDate') String? get date;@JsonKey(name: 'IShift') String? get shift;@JsonKey(name: 'VLC_Code_VLC_Uploader') String? get vlcCodeUploader;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'FAT') String? get fat;@JsonKey(name: 'SNF') String? get snf;@JsonKey(name: 'FATKG') String? get fatKg;@JsonKey(name: 'SNFKG') String? get snfKg;@JsonKey(name: 'DCSName/TankerNo') String? get dcsNameTankerNo;@JsonKey(name: 'Result') String? get result;
/// Create a copy of DcsRegisterRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsRegisterRowCopyWith<DcsRegisterRow> get copyWith => _$DcsRegisterRowCopyWithImpl<DcsRegisterRow>(this as DcsRegisterRow, _$identity);

  /// Serializes this DcsRegisterRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsRegisterRow&&(identical(other.sno, sno) || other.sno == sno)&&(identical(other.date, date) || other.date == date)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.dcsNameTankerNo, dcsNameTankerNo) || other.dcsNameTankerNo == dcsNameTankerNo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sno,date,shift,vlcCodeUploader,qty,fat,snf,fatKg,snfKg,dcsNameTankerNo,result);

@override
String toString() {
  return 'DcsRegisterRow(sno: $sno, date: $date, shift: $shift, vlcCodeUploader: $vlcCodeUploader, qty: $qty, fat: $fat, snf: $snf, fatKg: $fatKg, snfKg: $snfKg, dcsNameTankerNo: $dcsNameTankerNo, result: $result)';
}


}

/// @nodoc
abstract mixin class $DcsRegisterRowCopyWith<$Res>  {
  factory $DcsRegisterRowCopyWith(DcsRegisterRow value, $Res Function(DcsRegisterRow) _then) = _$DcsRegisterRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'SNO') String? sno,@JsonKey(name: 'IDate') String? date,@JsonKey(name: 'IShift') String? shift,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'DCSName/TankerNo') String? dcsNameTankerNo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$DcsRegisterRowCopyWithImpl<$Res>
    implements $DcsRegisterRowCopyWith<$Res> {
  _$DcsRegisterRowCopyWithImpl(this._self, this._then);

  final DcsRegisterRow _self;
  final $Res Function(DcsRegisterRow) _then;

/// Create a copy of DcsRegisterRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sno = freezed,Object? date = freezed,Object? shift = freezed,Object? vlcCodeUploader = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? dcsNameTankerNo = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
sno: freezed == sno ? _self.sno : sno // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,dcsNameTankerNo: freezed == dcsNameTankerNo ? _self.dcsNameTankerNo : dcsNameTankerNo // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsRegisterRow].
extension DcsRegisterRowPatterns on DcsRegisterRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsRegisterRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsRegisterRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsRegisterRow value)  $default,){
final _that = this;
switch (_that) {
case _DcsRegisterRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsRegisterRow value)?  $default,){
final _that = this;
switch (_that) {
case _DcsRegisterRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'SNO')  String? sno, @JsonKey(name: 'IDate')  String? date, @JsonKey(name: 'IShift')  String? shift, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'DCSName/TankerNo')  String? dcsNameTankerNo, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsRegisterRow() when $default != null:
return $default(_that.sno,_that.date,_that.shift,_that.vlcCodeUploader,_that.qty,_that.fat,_that.snf,_that.fatKg,_that.snfKg,_that.dcsNameTankerNo,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'SNO')  String? sno, @JsonKey(name: 'IDate')  String? date, @JsonKey(name: 'IShift')  String? shift, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'DCSName/TankerNo')  String? dcsNameTankerNo, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _DcsRegisterRow():
return $default(_that.sno,_that.date,_that.shift,_that.vlcCodeUploader,_that.qty,_that.fat,_that.snf,_that.fatKg,_that.snfKg,_that.dcsNameTankerNo,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'SNO')  String? sno, @JsonKey(name: 'IDate')  String? date, @JsonKey(name: 'IShift')  String? shift, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'DCSName/TankerNo')  String? dcsNameTankerNo, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _DcsRegisterRow() when $default != null:
return $default(_that.sno,_that.date,_that.shift,_that.vlcCodeUploader,_that.qty,_that.fat,_that.snf,_that.fatKg,_that.snfKg,_that.dcsNameTankerNo,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsRegisterRow implements DcsRegisterRow {
  const _DcsRegisterRow({@JsonKey(name: 'SNO') this.sno, @JsonKey(name: 'IDate') this.date, @JsonKey(name: 'IShift') this.shift, @JsonKey(name: 'VLC_Code_VLC_Uploader') this.vlcCodeUploader, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'FAT') this.fat, @JsonKey(name: 'SNF') this.snf, @JsonKey(name: 'FATKG') this.fatKg, @JsonKey(name: 'SNFKG') this.snfKg, @JsonKey(name: 'DCSName/TankerNo') this.dcsNameTankerNo, @JsonKey(name: 'Result') this.result});
  factory _DcsRegisterRow.fromJson(Map<String, dynamic> json) => _$DcsRegisterRowFromJson(json);

@override@JsonKey(name: 'SNO') final  String? sno;
@override@JsonKey(name: 'IDate') final  String? date;
@override@JsonKey(name: 'IShift') final  String? shift;
@override@JsonKey(name: 'VLC_Code_VLC_Uploader') final  String? vlcCodeUploader;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'FAT') final  String? fat;
@override@JsonKey(name: 'SNF') final  String? snf;
@override@JsonKey(name: 'FATKG') final  String? fatKg;
@override@JsonKey(name: 'SNFKG') final  String? snfKg;
@override@JsonKey(name: 'DCSName/TankerNo') final  String? dcsNameTankerNo;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of DcsRegisterRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsRegisterRowCopyWith<_DcsRegisterRow> get copyWith => __$DcsRegisterRowCopyWithImpl<_DcsRegisterRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsRegisterRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsRegisterRow&&(identical(other.sno, sno) || other.sno == sno)&&(identical(other.date, date) || other.date == date)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.dcsNameTankerNo, dcsNameTankerNo) || other.dcsNameTankerNo == dcsNameTankerNo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sno,date,shift,vlcCodeUploader,qty,fat,snf,fatKg,snfKg,dcsNameTankerNo,result);

@override
String toString() {
  return 'DcsRegisterRow(sno: $sno, date: $date, shift: $shift, vlcCodeUploader: $vlcCodeUploader, qty: $qty, fat: $fat, snf: $snf, fatKg: $fatKg, snfKg: $snfKg, dcsNameTankerNo: $dcsNameTankerNo, result: $result)';
}


}

/// @nodoc
abstract mixin class _$DcsRegisterRowCopyWith<$Res> implements $DcsRegisterRowCopyWith<$Res> {
  factory _$DcsRegisterRowCopyWith(_DcsRegisterRow value, $Res Function(_DcsRegisterRow) _then) = __$DcsRegisterRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'SNO') String? sno,@JsonKey(name: 'IDate') String? date,@JsonKey(name: 'IShift') String? shift,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'DCSName/TankerNo') String? dcsNameTankerNo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$DcsRegisterRowCopyWithImpl<$Res>
    implements _$DcsRegisterRowCopyWith<$Res> {
  __$DcsRegisterRowCopyWithImpl(this._self, this._then);

  final _DcsRegisterRow _self;
  final $Res Function(_DcsRegisterRow) _then;

/// Create a copy of DcsRegisterRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sno = freezed,Object? date = freezed,Object? shift = freezed,Object? vlcCodeUploader = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? dcsNameTankerNo = freezed,Object? result = freezed,}) {
  return _then(_DcsRegisterRow(
sno: freezed == sno ? _self.sno : sno // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,dcsNameTankerNo: freezed == dcsNameTankerNo ? _self.dcsNameTankerNo : dcsNameTankerNo // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TripRegisterResponse {

@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip') List<TripRegisterRow>? get rows;@JsonKey(name: 'Error') String? get error;
/// Create a copy of TripRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripRegisterResponseCopyWith<TripRegisterResponse> get copyWith => _$TripRegisterResponseCopyWithImpl<TripRegisterResponse>(this as TripRegisterResponse, _$identity);

  /// Serializes this TripRegisterResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripRegisterResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),error);

@override
String toString() {
  return 'TripRegisterResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class $TripRegisterResponseCopyWith<$Res>  {
  factory $TripRegisterResponseCopyWith(TripRegisterResponse value, $Res Function(TripRegisterResponse) _then) = _$TripRegisterResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip') List<TripRegisterRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$TripRegisterResponseCopyWithImpl<$Res>
    implements $TripRegisterResponseCopyWith<$Res> {
  _$TripRegisterResponseCopyWithImpl(this._self, this._then);

  final TripRegisterResponse _self;
  final $Res Function(TripRegisterResponse) _then;

/// Create a copy of TripRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<TripRegisterRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TripRegisterResponse].
extension TripRegisterResponsePatterns on TripRegisterResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripRegisterResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripRegisterResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripRegisterResponse value)  $default,){
final _that = this;
switch (_that) {
case _TripRegisterResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripRegisterResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TripRegisterResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip')  List<TripRegisterRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripRegisterResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip')  List<TripRegisterRow>? rows, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _TripRegisterResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip')  List<TripRegisterRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _TripRegisterResponse() when $default != null:
return $default(_that.rows,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TripRegisterResponse implements TripRegisterResponse {
  const _TripRegisterResponse({@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip') final  List<TripRegisterRow>? rows, @JsonKey(name: 'Error') this.error}): _rows = rows;
  factory _TripRegisterResponse.fromJson(Map<String, dynamic> json) => _$TripRegisterResponseFromJson(json);

 final  List<TripRegisterRow>? _rows;
@override@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip') List<TripRegisterRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of TripRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripRegisterResponseCopyWith<_TripRegisterResponse> get copyWith => __$TripRegisterResponseCopyWithImpl<_TripRegisterResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripRegisterResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripRegisterResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),error);

@override
String toString() {
  return 'TripRegisterResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class _$TripRegisterResponseCopyWith<$Res> implements $TripRegisterResponseCopyWith<$Res> {
  factory _$TripRegisterResponseCopyWith(_TripRegisterResponse value, $Res Function(_TripRegisterResponse) _then) = __$TripRegisterResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip') List<TripRegisterRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$TripRegisterResponseCopyWithImpl<$Res>
    implements _$TripRegisterResponseCopyWith<$Res> {
  __$TripRegisterResponseCopyWithImpl(this._self, this._then);

  final _TripRegisterResponse _self;
  final $Res Function(_TripRegisterResponse) _then;

/// Create a copy of TripRegisterResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_TripRegisterResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<TripRegisterRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TripRegisterRow {

@JsonKey(name: 'SNO') String? get sno;@JsonKey(name: 'IDate') String? get date;@JsonKey(name: 'ROUTE_NAME') String? get routeName;@JsonKey(name: 'Vehicle_No') String? get vehicleNo;@JsonKey(name: 'Trip_No') String? get tripNo;@JsonKey(name: 'Sample_No') String? get sampleNo;@JsonKey(name: 'Gaze_Reading') String? get gazeReading;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'Temp') String? get temp;@JsonKey(name: 'FAT') String? get fat;@JsonKey(name: 'SNF') String? get snf;@JsonKey(name: 'FATKG') String? get fatKg;@JsonKey(name: 'Result') String? get result;
/// Create a copy of TripRegisterRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripRegisterRowCopyWith<TripRegisterRow> get copyWith => _$TripRegisterRowCopyWithImpl<TripRegisterRow>(this as TripRegisterRow, _$identity);

  /// Serializes this TripRegisterRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripRegisterRow&&(identical(other.sno, sno) || other.sno == sno)&&(identical(other.date, date) || other.date == date)&&(identical(other.routeName, routeName) || other.routeName == routeName)&&(identical(other.vehicleNo, vehicleNo) || other.vehicleNo == vehicleNo)&&(identical(other.tripNo, tripNo) || other.tripNo == tripNo)&&(identical(other.sampleNo, sampleNo) || other.sampleNo == sampleNo)&&(identical(other.gazeReading, gazeReading) || other.gazeReading == gazeReading)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sno,date,routeName,vehicleNo,tripNo,sampleNo,gazeReading,qty,temp,fat,snf,fatKg,result);

@override
String toString() {
  return 'TripRegisterRow(sno: $sno, date: $date, routeName: $routeName, vehicleNo: $vehicleNo, tripNo: $tripNo, sampleNo: $sampleNo, gazeReading: $gazeReading, qty: $qty, temp: $temp, fat: $fat, snf: $snf, fatKg: $fatKg, result: $result)';
}


}

/// @nodoc
abstract mixin class $TripRegisterRowCopyWith<$Res>  {
  factory $TripRegisterRowCopyWith(TripRegisterRow value, $Res Function(TripRegisterRow) _then) = _$TripRegisterRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'SNO') String? sno,@JsonKey(name: 'IDate') String? date,@JsonKey(name: 'ROUTE_NAME') String? routeName,@JsonKey(name: 'Vehicle_No') String? vehicleNo,@JsonKey(name: 'Trip_No') String? tripNo,@JsonKey(name: 'Sample_No') String? sampleNo,@JsonKey(name: 'Gaze_Reading') String? gazeReading,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Temp') String? temp,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$TripRegisterRowCopyWithImpl<$Res>
    implements $TripRegisterRowCopyWith<$Res> {
  _$TripRegisterRowCopyWithImpl(this._self, this._then);

  final TripRegisterRow _self;
  final $Res Function(TripRegisterRow) _then;

/// Create a copy of TripRegisterRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sno = freezed,Object? date = freezed,Object? routeName = freezed,Object? vehicleNo = freezed,Object? tripNo = freezed,Object? sampleNo = freezed,Object? gazeReading = freezed,Object? qty = freezed,Object? temp = freezed,Object? fat = freezed,Object? snf = freezed,Object? fatKg = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
sno: freezed == sno ? _self.sno : sno // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,routeName: freezed == routeName ? _self.routeName : routeName // ignore: cast_nullable_to_non_nullable
as String?,vehicleNo: freezed == vehicleNo ? _self.vehicleNo : vehicleNo // ignore: cast_nullable_to_non_nullable
as String?,tripNo: freezed == tripNo ? _self.tripNo : tripNo // ignore: cast_nullable_to_non_nullable
as String?,sampleNo: freezed == sampleNo ? _self.sampleNo : sampleNo // ignore: cast_nullable_to_non_nullable
as String?,gazeReading: freezed == gazeReading ? _self.gazeReading : gazeReading // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,temp: freezed == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TripRegisterRow].
extension TripRegisterRowPatterns on TripRegisterRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripRegisterRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripRegisterRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripRegisterRow value)  $default,){
final _that = this;
switch (_that) {
case _TripRegisterRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripRegisterRow value)?  $default,){
final _that = this;
switch (_that) {
case _TripRegisterRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'SNO')  String? sno, @JsonKey(name: 'IDate')  String? date, @JsonKey(name: 'ROUTE_NAME')  String? routeName, @JsonKey(name: 'Vehicle_No')  String? vehicleNo, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'Gaze_Reading')  String? gazeReading, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripRegisterRow() when $default != null:
return $default(_that.sno,_that.date,_that.routeName,_that.vehicleNo,_that.tripNo,_that.sampleNo,_that.gazeReading,_that.qty,_that.temp,_that.fat,_that.snf,_that.fatKg,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'SNO')  String? sno, @JsonKey(name: 'IDate')  String? date, @JsonKey(name: 'ROUTE_NAME')  String? routeName, @JsonKey(name: 'Vehicle_No')  String? vehicleNo, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'Gaze_Reading')  String? gazeReading, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _TripRegisterRow():
return $default(_that.sno,_that.date,_that.routeName,_that.vehicleNo,_that.tripNo,_that.sampleNo,_that.gazeReading,_that.qty,_that.temp,_that.fat,_that.snf,_that.fatKg,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'SNO')  String? sno, @JsonKey(name: 'IDate')  String? date, @JsonKey(name: 'ROUTE_NAME')  String? routeName, @JsonKey(name: 'Vehicle_No')  String? vehicleNo, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'Gaze_Reading')  String? gazeReading, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _TripRegisterRow() when $default != null:
return $default(_that.sno,_that.date,_that.routeName,_that.vehicleNo,_that.tripNo,_that.sampleNo,_that.gazeReading,_that.qty,_that.temp,_that.fat,_that.snf,_that.fatKg,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TripRegisterRow implements TripRegisterRow {
  const _TripRegisterRow({@JsonKey(name: 'SNO') this.sno, @JsonKey(name: 'IDate') this.date, @JsonKey(name: 'ROUTE_NAME') this.routeName, @JsonKey(name: 'Vehicle_No') this.vehicleNo, @JsonKey(name: 'Trip_No') this.tripNo, @JsonKey(name: 'Sample_No') this.sampleNo, @JsonKey(name: 'Gaze_Reading') this.gazeReading, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'Temp') this.temp, @JsonKey(name: 'FAT') this.fat, @JsonKey(name: 'SNF') this.snf, @JsonKey(name: 'FATKG') this.fatKg, @JsonKey(name: 'Result') this.result});
  factory _TripRegisterRow.fromJson(Map<String, dynamic> json) => _$TripRegisterRowFromJson(json);

@override@JsonKey(name: 'SNO') final  String? sno;
@override@JsonKey(name: 'IDate') final  String? date;
@override@JsonKey(name: 'ROUTE_NAME') final  String? routeName;
@override@JsonKey(name: 'Vehicle_No') final  String? vehicleNo;
@override@JsonKey(name: 'Trip_No') final  String? tripNo;
@override@JsonKey(name: 'Sample_No') final  String? sampleNo;
@override@JsonKey(name: 'Gaze_Reading') final  String? gazeReading;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'Temp') final  String? temp;
@override@JsonKey(name: 'FAT') final  String? fat;
@override@JsonKey(name: 'SNF') final  String? snf;
@override@JsonKey(name: 'FATKG') final  String? fatKg;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of TripRegisterRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripRegisterRowCopyWith<_TripRegisterRow> get copyWith => __$TripRegisterRowCopyWithImpl<_TripRegisterRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripRegisterRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripRegisterRow&&(identical(other.sno, sno) || other.sno == sno)&&(identical(other.date, date) || other.date == date)&&(identical(other.routeName, routeName) || other.routeName == routeName)&&(identical(other.vehicleNo, vehicleNo) || other.vehicleNo == vehicleNo)&&(identical(other.tripNo, tripNo) || other.tripNo == tripNo)&&(identical(other.sampleNo, sampleNo) || other.sampleNo == sampleNo)&&(identical(other.gazeReading, gazeReading) || other.gazeReading == gazeReading)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sno,date,routeName,vehicleNo,tripNo,sampleNo,gazeReading,qty,temp,fat,snf,fatKg,result);

@override
String toString() {
  return 'TripRegisterRow(sno: $sno, date: $date, routeName: $routeName, vehicleNo: $vehicleNo, tripNo: $tripNo, sampleNo: $sampleNo, gazeReading: $gazeReading, qty: $qty, temp: $temp, fat: $fat, snf: $snf, fatKg: $fatKg, result: $result)';
}


}

/// @nodoc
abstract mixin class _$TripRegisterRowCopyWith<$Res> implements $TripRegisterRowCopyWith<$Res> {
  factory _$TripRegisterRowCopyWith(_TripRegisterRow value, $Res Function(_TripRegisterRow) _then) = __$TripRegisterRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'SNO') String? sno,@JsonKey(name: 'IDate') String? date,@JsonKey(name: 'ROUTE_NAME') String? routeName,@JsonKey(name: 'Vehicle_No') String? vehicleNo,@JsonKey(name: 'Trip_No') String? tripNo,@JsonKey(name: 'Sample_No') String? sampleNo,@JsonKey(name: 'Gaze_Reading') String? gazeReading,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Temp') String? temp,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$TripRegisterRowCopyWithImpl<$Res>
    implements _$TripRegisterRowCopyWith<$Res> {
  __$TripRegisterRowCopyWithImpl(this._self, this._then);

  final _TripRegisterRow _self;
  final $Res Function(_TripRegisterRow) _then;

/// Create a copy of TripRegisterRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sno = freezed,Object? date = freezed,Object? routeName = freezed,Object? vehicleNo = freezed,Object? tripNo = freezed,Object? sampleNo = freezed,Object? gazeReading = freezed,Object? qty = freezed,Object? temp = freezed,Object? fat = freezed,Object? snf = freezed,Object? fatKg = freezed,Object? result = freezed,}) {
  return _then(_TripRegisterRow(
sno: freezed == sno ? _self.sno : sno // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,routeName: freezed == routeName ? _self.routeName : routeName // ignore: cast_nullable_to_non_nullable
as String?,vehicleNo: freezed == vehicleNo ? _self.vehicleNo : vehicleNo // ignore: cast_nullable_to_non_nullable
as String?,tripNo: freezed == tripNo ? _self.tripNo : tripNo // ignore: cast_nullable_to_non_nullable
as String?,sampleNo: freezed == sampleNo ? _self.sampleNo : sampleNo // ignore: cast_nullable_to_non_nullable
as String?,gazeReading: freezed == gazeReading ? _self.gazeReading : gazeReading // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,temp: freezed == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$RetestingResponse {

@JsonKey(name: 'MilkcollectionBMCDCSGetRetestingReport') List<RetestingRow>? get rows;
/// Create a copy of RetestingResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RetestingResponseCopyWith<RetestingResponse> get copyWith => _$RetestingResponseCopyWithImpl<RetestingResponse>(this as RetestingResponse, _$identity);

  /// Serializes this RetestingResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RetestingResponse&&const DeepCollectionEquality().equals(other.rows, rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows));

@override
String toString() {
  return 'RetestingResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class $RetestingResponseCopyWith<$Res>  {
  factory $RetestingResponseCopyWith(RetestingResponse value, $Res Function(RetestingResponse) _then) = _$RetestingResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCDCSGetRetestingReport') List<RetestingRow>? rows
});




}
/// @nodoc
class _$RetestingResponseCopyWithImpl<$Res>
    implements $RetestingResponseCopyWith<$Res> {
  _$RetestingResponseCopyWithImpl(this._self, this._then);

  final RetestingResponse _self;
  final $Res Function(RetestingResponse) _then;

/// Create a copy of RetestingResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<RetestingRow>?,
  ));
}

}


/// Adds pattern-matching-related methods to [RetestingResponse].
extension RetestingResponsePatterns on RetestingResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RetestingResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RetestingResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RetestingResponse value)  $default,){
final _that = this;
switch (_that) {
case _RetestingResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RetestingResponse value)?  $default,){
final _that = this;
switch (_that) {
case _RetestingResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRetestingReport')  List<RetestingRow>? rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RetestingResponse() when $default != null:
return $default(_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRetestingReport')  List<RetestingRow>? rows)  $default,) {final _that = this;
switch (_that) {
case _RetestingResponse():
return $default(_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRetestingReport')  List<RetestingRow>? rows)?  $default,) {final _that = this;
switch (_that) {
case _RetestingResponse() when $default != null:
return $default(_that.rows);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _RetestingResponse implements RetestingResponse {
  const _RetestingResponse({@JsonKey(name: 'MilkcollectionBMCDCSGetRetestingReport') final  List<RetestingRow>? rows}): _rows = rows;
  factory _RetestingResponse.fromJson(Map<String, dynamic> json) => _$RetestingResponseFromJson(json);

 final  List<RetestingRow>? _rows;
@override@JsonKey(name: 'MilkcollectionBMCDCSGetRetestingReport') List<RetestingRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of RetestingResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RetestingResponseCopyWith<_RetestingResponse> get copyWith => __$RetestingResponseCopyWithImpl<_RetestingResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RetestingResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RetestingResponse&&const DeepCollectionEquality().equals(other._rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'RetestingResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$RetestingResponseCopyWith<$Res> implements $RetestingResponseCopyWith<$Res> {
  factory _$RetestingResponseCopyWith(_RetestingResponse value, $Res Function(_RetestingResponse) _then) = __$RetestingResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCDCSGetRetestingReport') List<RetestingRow>? rows
});




}
/// @nodoc
class __$RetestingResponseCopyWithImpl<$Res>
    implements _$RetestingResponseCopyWith<$Res> {
  __$RetestingResponseCopyWithImpl(this._self, this._then);

  final _RetestingResponse _self;
  final $Res Function(_RetestingResponse) _then;

/// Create a copy of RetestingResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,}) {
  return _then(_RetestingResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<RetestingRow>?,
  ));
}


}


/// @nodoc
mixin _$RetestingRow {

@JsonKey(name: 'Document_Date') String? get documentDate;@JsonKey(name: 'Tanker_No') String? get tankerNo;@JsonKey(name: 'Sample_No') String? get sampleNo;@JsonKey(name: 'Original_FAT') String? get originalFat;@JsonKey(name: 'Original_SNF') String? get originalSnf;@JsonKey(name: 'Retesting_FAT') String? get retestingFat;@JsonKey(name: 'Retesting_SNF') String? get retestingSnf;@JsonKey(name: 'Retesting_CLR') String? get retestingClr;@JsonKey(name: 'Result') String? get result;
/// Create a copy of RetestingRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RetestingRowCopyWith<RetestingRow> get copyWith => _$RetestingRowCopyWithImpl<RetestingRow>(this as RetestingRow, _$identity);

  /// Serializes this RetestingRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RetestingRow&&(identical(other.documentDate, documentDate) || other.documentDate == documentDate)&&(identical(other.tankerNo, tankerNo) || other.tankerNo == tankerNo)&&(identical(other.sampleNo, sampleNo) || other.sampleNo == sampleNo)&&(identical(other.originalFat, originalFat) || other.originalFat == originalFat)&&(identical(other.originalSnf, originalSnf) || other.originalSnf == originalSnf)&&(identical(other.retestingFat, retestingFat) || other.retestingFat == retestingFat)&&(identical(other.retestingSnf, retestingSnf) || other.retestingSnf == retestingSnf)&&(identical(other.retestingClr, retestingClr) || other.retestingClr == retestingClr)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,documentDate,tankerNo,sampleNo,originalFat,originalSnf,retestingFat,retestingSnf,retestingClr,result);

@override
String toString() {
  return 'RetestingRow(documentDate: $documentDate, tankerNo: $tankerNo, sampleNo: $sampleNo, originalFat: $originalFat, originalSnf: $originalSnf, retestingFat: $retestingFat, retestingSnf: $retestingSnf, retestingClr: $retestingClr, result: $result)';
}


}

/// @nodoc
abstract mixin class $RetestingRowCopyWith<$Res>  {
  factory $RetestingRowCopyWith(RetestingRow value, $Res Function(RetestingRow) _then) = _$RetestingRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Document_Date') String? documentDate,@JsonKey(name: 'Tanker_No') String? tankerNo,@JsonKey(name: 'Sample_No') String? sampleNo,@JsonKey(name: 'Original_FAT') String? originalFat,@JsonKey(name: 'Original_SNF') String? originalSnf,@JsonKey(name: 'Retesting_FAT') String? retestingFat,@JsonKey(name: 'Retesting_SNF') String? retestingSnf,@JsonKey(name: 'Retesting_CLR') String? retestingClr,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$RetestingRowCopyWithImpl<$Res>
    implements $RetestingRowCopyWith<$Res> {
  _$RetestingRowCopyWithImpl(this._self, this._then);

  final RetestingRow _self;
  final $Res Function(RetestingRow) _then;

/// Create a copy of RetestingRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documentDate = freezed,Object? tankerNo = freezed,Object? sampleNo = freezed,Object? originalFat = freezed,Object? originalSnf = freezed,Object? retestingFat = freezed,Object? retestingSnf = freezed,Object? retestingClr = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as String?,tankerNo: freezed == tankerNo ? _self.tankerNo : tankerNo // ignore: cast_nullable_to_non_nullable
as String?,sampleNo: freezed == sampleNo ? _self.sampleNo : sampleNo // ignore: cast_nullable_to_non_nullable
as String?,originalFat: freezed == originalFat ? _self.originalFat : originalFat // ignore: cast_nullable_to_non_nullable
as String?,originalSnf: freezed == originalSnf ? _self.originalSnf : originalSnf // ignore: cast_nullable_to_non_nullable
as String?,retestingFat: freezed == retestingFat ? _self.retestingFat : retestingFat // ignore: cast_nullable_to_non_nullable
as String?,retestingSnf: freezed == retestingSnf ? _self.retestingSnf : retestingSnf // ignore: cast_nullable_to_non_nullable
as String?,retestingClr: freezed == retestingClr ? _self.retestingClr : retestingClr // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RetestingRow].
extension RetestingRowPatterns on RetestingRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RetestingRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RetestingRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RetestingRow value)  $default,){
final _that = this;
switch (_that) {
case _RetestingRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RetestingRow value)?  $default,){
final _that = this;
switch (_that) {
case _RetestingRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Document_Date')  String? documentDate, @JsonKey(name: 'Tanker_No')  String? tankerNo, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'Original_FAT')  String? originalFat, @JsonKey(name: 'Original_SNF')  String? originalSnf, @JsonKey(name: 'Retesting_FAT')  String? retestingFat, @JsonKey(name: 'Retesting_SNF')  String? retestingSnf, @JsonKey(name: 'Retesting_CLR')  String? retestingClr, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RetestingRow() when $default != null:
return $default(_that.documentDate,_that.tankerNo,_that.sampleNo,_that.originalFat,_that.originalSnf,_that.retestingFat,_that.retestingSnf,_that.retestingClr,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Document_Date')  String? documentDate, @JsonKey(name: 'Tanker_No')  String? tankerNo, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'Original_FAT')  String? originalFat, @JsonKey(name: 'Original_SNF')  String? originalSnf, @JsonKey(name: 'Retesting_FAT')  String? retestingFat, @JsonKey(name: 'Retesting_SNF')  String? retestingSnf, @JsonKey(name: 'Retesting_CLR')  String? retestingClr, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _RetestingRow():
return $default(_that.documentDate,_that.tankerNo,_that.sampleNo,_that.originalFat,_that.originalSnf,_that.retestingFat,_that.retestingSnf,_that.retestingClr,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Document_Date')  String? documentDate, @JsonKey(name: 'Tanker_No')  String? tankerNo, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'Original_FAT')  String? originalFat, @JsonKey(name: 'Original_SNF')  String? originalSnf, @JsonKey(name: 'Retesting_FAT')  String? retestingFat, @JsonKey(name: 'Retesting_SNF')  String? retestingSnf, @JsonKey(name: 'Retesting_CLR')  String? retestingClr, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _RetestingRow() when $default != null:
return $default(_that.documentDate,_that.tankerNo,_that.sampleNo,_that.originalFat,_that.originalSnf,_that.retestingFat,_that.retestingSnf,_that.retestingClr,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _RetestingRow implements RetestingRow {
  const _RetestingRow({@JsonKey(name: 'Document_Date') this.documentDate, @JsonKey(name: 'Tanker_No') this.tankerNo, @JsonKey(name: 'Sample_No') this.sampleNo, @JsonKey(name: 'Original_FAT') this.originalFat, @JsonKey(name: 'Original_SNF') this.originalSnf, @JsonKey(name: 'Retesting_FAT') this.retestingFat, @JsonKey(name: 'Retesting_SNF') this.retestingSnf, @JsonKey(name: 'Retesting_CLR') this.retestingClr, @JsonKey(name: 'Result') this.result});
  factory _RetestingRow.fromJson(Map<String, dynamic> json) => _$RetestingRowFromJson(json);

@override@JsonKey(name: 'Document_Date') final  String? documentDate;
@override@JsonKey(name: 'Tanker_No') final  String? tankerNo;
@override@JsonKey(name: 'Sample_No') final  String? sampleNo;
@override@JsonKey(name: 'Original_FAT') final  String? originalFat;
@override@JsonKey(name: 'Original_SNF') final  String? originalSnf;
@override@JsonKey(name: 'Retesting_FAT') final  String? retestingFat;
@override@JsonKey(name: 'Retesting_SNF') final  String? retestingSnf;
@override@JsonKey(name: 'Retesting_CLR') final  String? retestingClr;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of RetestingRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RetestingRowCopyWith<_RetestingRow> get copyWith => __$RetestingRowCopyWithImpl<_RetestingRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RetestingRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RetestingRow&&(identical(other.documentDate, documentDate) || other.documentDate == documentDate)&&(identical(other.tankerNo, tankerNo) || other.tankerNo == tankerNo)&&(identical(other.sampleNo, sampleNo) || other.sampleNo == sampleNo)&&(identical(other.originalFat, originalFat) || other.originalFat == originalFat)&&(identical(other.originalSnf, originalSnf) || other.originalSnf == originalSnf)&&(identical(other.retestingFat, retestingFat) || other.retestingFat == retestingFat)&&(identical(other.retestingSnf, retestingSnf) || other.retestingSnf == retestingSnf)&&(identical(other.retestingClr, retestingClr) || other.retestingClr == retestingClr)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,documentDate,tankerNo,sampleNo,originalFat,originalSnf,retestingFat,retestingSnf,retestingClr,result);

@override
String toString() {
  return 'RetestingRow(documentDate: $documentDate, tankerNo: $tankerNo, sampleNo: $sampleNo, originalFat: $originalFat, originalSnf: $originalSnf, retestingFat: $retestingFat, retestingSnf: $retestingSnf, retestingClr: $retestingClr, result: $result)';
}


}

/// @nodoc
abstract mixin class _$RetestingRowCopyWith<$Res> implements $RetestingRowCopyWith<$Res> {
  factory _$RetestingRowCopyWith(_RetestingRow value, $Res Function(_RetestingRow) _then) = __$RetestingRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Document_Date') String? documentDate,@JsonKey(name: 'Tanker_No') String? tankerNo,@JsonKey(name: 'Sample_No') String? sampleNo,@JsonKey(name: 'Original_FAT') String? originalFat,@JsonKey(name: 'Original_SNF') String? originalSnf,@JsonKey(name: 'Retesting_FAT') String? retestingFat,@JsonKey(name: 'Retesting_SNF') String? retestingSnf,@JsonKey(name: 'Retesting_CLR') String? retestingClr,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$RetestingRowCopyWithImpl<$Res>
    implements _$RetestingRowCopyWith<$Res> {
  __$RetestingRowCopyWithImpl(this._self, this._then);

  final _RetestingRow _self;
  final $Res Function(_RetestingRow) _then;

/// Create a copy of RetestingRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documentDate = freezed,Object? tankerNo = freezed,Object? sampleNo = freezed,Object? originalFat = freezed,Object? originalSnf = freezed,Object? retestingFat = freezed,Object? retestingSnf = freezed,Object? retestingClr = freezed,Object? result = freezed,}) {
  return _then(_RetestingRow(
documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as String?,tankerNo: freezed == tankerNo ? _self.tankerNo : tankerNo // ignore: cast_nullable_to_non_nullable
as String?,sampleNo: freezed == sampleNo ? _self.sampleNo : sampleNo // ignore: cast_nullable_to_non_nullable
as String?,originalFat: freezed == originalFat ? _self.originalFat : originalFat // ignore: cast_nullable_to_non_nullable
as String?,originalSnf: freezed == originalSnf ? _self.originalSnf : originalSnf // ignore: cast_nullable_to_non_nullable
as String?,retestingFat: freezed == retestingFat ? _self.retestingFat : retestingFat // ignore: cast_nullable_to_non_nullable
as String?,retestingSnf: freezed == retestingSnf ? _self.retestingSnf : retestingSnf // ignore: cast_nullable_to_non_nullable
as String?,retestingClr: freezed == retestingClr ? _self.retestingClr : retestingClr // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OwnBmcFatSnfResponse {

@JsonKey(name: 'MilkcollectionBMCDCSOwnBMCReport') List<OwnBmcFatSnfRow>? get rows;
/// Create a copy of OwnBmcFatSnfResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnBmcFatSnfResponseCopyWith<OwnBmcFatSnfResponse> get copyWith => _$OwnBmcFatSnfResponseCopyWithImpl<OwnBmcFatSnfResponse>(this as OwnBmcFatSnfResponse, _$identity);

  /// Serializes this OwnBmcFatSnfResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnBmcFatSnfResponse&&const DeepCollectionEquality().equals(other.rows, rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows));

@override
String toString() {
  return 'OwnBmcFatSnfResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class $OwnBmcFatSnfResponseCopyWith<$Res>  {
  factory $OwnBmcFatSnfResponseCopyWith(OwnBmcFatSnfResponse value, $Res Function(OwnBmcFatSnfResponse) _then) = _$OwnBmcFatSnfResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCDCSOwnBMCReport') List<OwnBmcFatSnfRow>? rows
});




}
/// @nodoc
class _$OwnBmcFatSnfResponseCopyWithImpl<$Res>
    implements $OwnBmcFatSnfResponseCopyWith<$Res> {
  _$OwnBmcFatSnfResponseCopyWithImpl(this._self, this._then);

  final OwnBmcFatSnfResponse _self;
  final $Res Function(OwnBmcFatSnfResponse) _then;

/// Create a copy of OwnBmcFatSnfResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<OwnBmcFatSnfRow>?,
  ));
}

}


/// Adds pattern-matching-related methods to [OwnBmcFatSnfResponse].
extension OwnBmcFatSnfResponsePatterns on OwnBmcFatSnfResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnBmcFatSnfResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnBmcFatSnfResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnBmcFatSnfResponse value)  $default,){
final _that = this;
switch (_that) {
case _OwnBmcFatSnfResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnBmcFatSnfResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OwnBmcFatSnfResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCDCSOwnBMCReport')  List<OwnBmcFatSnfRow>? rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnBmcFatSnfResponse() when $default != null:
return $default(_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCDCSOwnBMCReport')  List<OwnBmcFatSnfRow>? rows)  $default,) {final _that = this;
switch (_that) {
case _OwnBmcFatSnfResponse():
return $default(_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MilkcollectionBMCDCSOwnBMCReport')  List<OwnBmcFatSnfRow>? rows)?  $default,) {final _that = this;
switch (_that) {
case _OwnBmcFatSnfResponse() when $default != null:
return $default(_that.rows);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _OwnBmcFatSnfResponse implements OwnBmcFatSnfResponse {
  const _OwnBmcFatSnfResponse({@JsonKey(name: 'MilkcollectionBMCDCSOwnBMCReport') final  List<OwnBmcFatSnfRow>? rows}): _rows = rows;
  factory _OwnBmcFatSnfResponse.fromJson(Map<String, dynamic> json) => _$OwnBmcFatSnfResponseFromJson(json);

 final  List<OwnBmcFatSnfRow>? _rows;
@override@JsonKey(name: 'MilkcollectionBMCDCSOwnBMCReport') List<OwnBmcFatSnfRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of OwnBmcFatSnfResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnBmcFatSnfResponseCopyWith<_OwnBmcFatSnfResponse> get copyWith => __$OwnBmcFatSnfResponseCopyWithImpl<_OwnBmcFatSnfResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OwnBmcFatSnfResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnBmcFatSnfResponse&&const DeepCollectionEquality().equals(other._rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'OwnBmcFatSnfResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$OwnBmcFatSnfResponseCopyWith<$Res> implements $OwnBmcFatSnfResponseCopyWith<$Res> {
  factory _$OwnBmcFatSnfResponseCopyWith(_OwnBmcFatSnfResponse value, $Res Function(_OwnBmcFatSnfResponse) _then) = __$OwnBmcFatSnfResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCDCSOwnBMCReport') List<OwnBmcFatSnfRow>? rows
});




}
/// @nodoc
class __$OwnBmcFatSnfResponseCopyWithImpl<$Res>
    implements _$OwnBmcFatSnfResponseCopyWith<$Res> {
  __$OwnBmcFatSnfResponseCopyWithImpl(this._self, this._then);

  final _OwnBmcFatSnfResponse _self;
  final $Res Function(_OwnBmcFatSnfResponse) _then;

/// Create a copy of OwnBmcFatSnfResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,}) {
  return _then(_OwnBmcFatSnfResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<OwnBmcFatSnfRow>?,
  ));
}


}


/// @nodoc
mixin _$OwnBmcFatSnfRow {

@JsonKey(name: 'DOC_DATE') String? get docDate;@JsonKey(name: 'SHIFT') String? get shift;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'FAT_PER') String? get fatPer;@JsonKey(name: 'SNF_PER') String? get snfPer;@JsonKey(name: 'CLR') String? get clr;@JsonKey(name: 'Result') String? get result;
/// Create a copy of OwnBmcFatSnfRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OwnBmcFatSnfRowCopyWith<OwnBmcFatSnfRow> get copyWith => _$OwnBmcFatSnfRowCopyWithImpl<OwnBmcFatSnfRow>(this as OwnBmcFatSnfRow, _$identity);

  /// Serializes this OwnBmcFatSnfRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OwnBmcFatSnfRow&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fatPer, fatPer) || other.fatPer == fatPer)&&(identical(other.snfPer, snfPer) || other.snfPer == snfPer)&&(identical(other.clr, clr) || other.clr == clr)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docDate,shift,qty,fatPer,snfPer,clr,result);

@override
String toString() {
  return 'OwnBmcFatSnfRow(docDate: $docDate, shift: $shift, qty: $qty, fatPer: $fatPer, snfPer: $snfPer, clr: $clr, result: $result)';
}


}

/// @nodoc
abstract mixin class $OwnBmcFatSnfRowCopyWith<$Res>  {
  factory $OwnBmcFatSnfRowCopyWith(OwnBmcFatSnfRow value, $Res Function(OwnBmcFatSnfRow) _then) = _$OwnBmcFatSnfRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'DOC_DATE') String? docDate,@JsonKey(name: 'SHIFT') String? shift,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT_PER') String? fatPer,@JsonKey(name: 'SNF_PER') String? snfPer,@JsonKey(name: 'CLR') String? clr,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$OwnBmcFatSnfRowCopyWithImpl<$Res>
    implements $OwnBmcFatSnfRowCopyWith<$Res> {
  _$OwnBmcFatSnfRowCopyWithImpl(this._self, this._then);

  final OwnBmcFatSnfRow _self;
  final $Res Function(OwnBmcFatSnfRow) _then;

/// Create a copy of OwnBmcFatSnfRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? docDate = freezed,Object? shift = freezed,Object? qty = freezed,Object? fatPer = freezed,Object? snfPer = freezed,Object? clr = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fatPer: freezed == fatPer ? _self.fatPer : fatPer // ignore: cast_nullable_to_non_nullable
as String?,snfPer: freezed == snfPer ? _self.snfPer : snfPer // ignore: cast_nullable_to_non_nullable
as String?,clr: freezed == clr ? _self.clr : clr // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OwnBmcFatSnfRow].
extension OwnBmcFatSnfRowPatterns on OwnBmcFatSnfRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OwnBmcFatSnfRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OwnBmcFatSnfRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OwnBmcFatSnfRow value)  $default,){
final _that = this;
switch (_that) {
case _OwnBmcFatSnfRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OwnBmcFatSnfRow value)?  $default,){
final _that = this;
switch (_that) {
case _OwnBmcFatSnfRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'DOC_DATE')  String? docDate, @JsonKey(name: 'SHIFT')  String? shift, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT_PER')  String? fatPer, @JsonKey(name: 'SNF_PER')  String? snfPer, @JsonKey(name: 'CLR')  String? clr, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OwnBmcFatSnfRow() when $default != null:
return $default(_that.docDate,_that.shift,_that.qty,_that.fatPer,_that.snfPer,_that.clr,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'DOC_DATE')  String? docDate, @JsonKey(name: 'SHIFT')  String? shift, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT_PER')  String? fatPer, @JsonKey(name: 'SNF_PER')  String? snfPer, @JsonKey(name: 'CLR')  String? clr, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _OwnBmcFatSnfRow():
return $default(_that.docDate,_that.shift,_that.qty,_that.fatPer,_that.snfPer,_that.clr,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'DOC_DATE')  String? docDate, @JsonKey(name: 'SHIFT')  String? shift, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT_PER')  String? fatPer, @JsonKey(name: 'SNF_PER')  String? snfPer, @JsonKey(name: 'CLR')  String? clr, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _OwnBmcFatSnfRow() when $default != null:
return $default(_that.docDate,_that.shift,_that.qty,_that.fatPer,_that.snfPer,_that.clr,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _OwnBmcFatSnfRow implements OwnBmcFatSnfRow {
  const _OwnBmcFatSnfRow({@JsonKey(name: 'DOC_DATE') this.docDate, @JsonKey(name: 'SHIFT') this.shift, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'FAT_PER') this.fatPer, @JsonKey(name: 'SNF_PER') this.snfPer, @JsonKey(name: 'CLR') this.clr, @JsonKey(name: 'Result') this.result});
  factory _OwnBmcFatSnfRow.fromJson(Map<String, dynamic> json) => _$OwnBmcFatSnfRowFromJson(json);

@override@JsonKey(name: 'DOC_DATE') final  String? docDate;
@override@JsonKey(name: 'SHIFT') final  String? shift;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'FAT_PER') final  String? fatPer;
@override@JsonKey(name: 'SNF_PER') final  String? snfPer;
@override@JsonKey(name: 'CLR') final  String? clr;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of OwnBmcFatSnfRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OwnBmcFatSnfRowCopyWith<_OwnBmcFatSnfRow> get copyWith => __$OwnBmcFatSnfRowCopyWithImpl<_OwnBmcFatSnfRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OwnBmcFatSnfRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OwnBmcFatSnfRow&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fatPer, fatPer) || other.fatPer == fatPer)&&(identical(other.snfPer, snfPer) || other.snfPer == snfPer)&&(identical(other.clr, clr) || other.clr == clr)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docDate,shift,qty,fatPer,snfPer,clr,result);

@override
String toString() {
  return 'OwnBmcFatSnfRow(docDate: $docDate, shift: $shift, qty: $qty, fatPer: $fatPer, snfPer: $snfPer, clr: $clr, result: $result)';
}


}

/// @nodoc
abstract mixin class _$OwnBmcFatSnfRowCopyWith<$Res> implements $OwnBmcFatSnfRowCopyWith<$Res> {
  factory _$OwnBmcFatSnfRowCopyWith(_OwnBmcFatSnfRow value, $Res Function(_OwnBmcFatSnfRow) _then) = __$OwnBmcFatSnfRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'DOC_DATE') String? docDate,@JsonKey(name: 'SHIFT') String? shift,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT_PER') String? fatPer,@JsonKey(name: 'SNF_PER') String? snfPer,@JsonKey(name: 'CLR') String? clr,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$OwnBmcFatSnfRowCopyWithImpl<$Res>
    implements _$OwnBmcFatSnfRowCopyWith<$Res> {
  __$OwnBmcFatSnfRowCopyWithImpl(this._self, this._then);

  final _OwnBmcFatSnfRow _self;
  final $Res Function(_OwnBmcFatSnfRow) _then;

/// Create a copy of OwnBmcFatSnfRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? docDate = freezed,Object? shift = freezed,Object? qty = freezed,Object? fatPer = freezed,Object? snfPer = freezed,Object? clr = freezed,Object? result = freezed,}) {
  return _then(_OwnBmcFatSnfRow(
docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fatPer: freezed == fatPer ? _self.fatPer : fatPer // ignore: cast_nullable_to_non_nullable
as String?,snfPer: freezed == snfPer ? _self.snfPer : snfPer // ignore: cast_nullable_to_non_nullable
as String?,clr: freezed == clr ? _self.clr : clr // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
