// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tanker_testing_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TankerTestingResponse {

@JsonKey(name: 'GetTankerDetail') List<TankerTestingRow>? get rows;@JsonKey(name: 'Error') String? get error;
/// Create a copy of TankerTestingResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TankerTestingResponseCopyWith<TankerTestingResponse> get copyWith => _$TankerTestingResponseCopyWithImpl<TankerTestingResponse>(this as TankerTestingResponse, _$identity);

  /// Serializes this TankerTestingResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TankerTestingResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),error);

@override
String toString() {
  return 'TankerTestingResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class $TankerTestingResponseCopyWith<$Res>  {
  factory $TankerTestingResponseCopyWith(TankerTestingResponse value, $Res Function(TankerTestingResponse) _then) = _$TankerTestingResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetTankerDetail') List<TankerTestingRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$TankerTestingResponseCopyWithImpl<$Res>
    implements $TankerTestingResponseCopyWith<$Res> {
  _$TankerTestingResponseCopyWithImpl(this._self, this._then);

  final TankerTestingResponse _self;
  final $Res Function(TankerTestingResponse) _then;

/// Create a copy of TankerTestingResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<TankerTestingRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TankerTestingResponse].
extension TankerTestingResponsePatterns on TankerTestingResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TankerTestingResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TankerTestingResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TankerTestingResponse value)  $default,){
final _that = this;
switch (_that) {
case _TankerTestingResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TankerTestingResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TankerTestingResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetTankerDetail')  List<TankerTestingRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TankerTestingResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetTankerDetail')  List<TankerTestingRow>? rows, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _TankerTestingResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetTankerDetail')  List<TankerTestingRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _TankerTestingResponse() when $default != null:
return $default(_that.rows,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TankerTestingResponse implements TankerTestingResponse {
  const _TankerTestingResponse({@JsonKey(name: 'GetTankerDetail') final  List<TankerTestingRow>? rows, @JsonKey(name: 'Error') this.error}): _rows = rows;
  factory _TankerTestingResponse.fromJson(Map<String, dynamic> json) => _$TankerTestingResponseFromJson(json);

 final  List<TankerTestingRow>? _rows;
@override@JsonKey(name: 'GetTankerDetail') List<TankerTestingRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of TankerTestingResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TankerTestingResponseCopyWith<_TankerTestingResponse> get copyWith => __$TankerTestingResponseCopyWithImpl<_TankerTestingResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TankerTestingResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TankerTestingResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),error);

@override
String toString() {
  return 'TankerTestingResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class _$TankerTestingResponseCopyWith<$Res> implements $TankerTestingResponseCopyWith<$Res> {
  factory _$TankerTestingResponseCopyWith(_TankerTestingResponse value, $Res Function(_TankerTestingResponse) _then) = __$TankerTestingResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetTankerDetail') List<TankerTestingRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$TankerTestingResponseCopyWithImpl<$Res>
    implements _$TankerTestingResponseCopyWith<$Res> {
  __$TankerTestingResponseCopyWithImpl(this._self, this._then);

  final _TankerTestingResponse _self;
  final $Res Function(_TankerTestingResponse) _then;

/// Create a copy of TankerTestingResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_TankerTestingResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<TankerTestingRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TankerTestingRow {

@JsonKey(name: 'Tanker_No') String? get tankerNo;@JsonKey(name: 'Trip_No') String? get tripNo;@JsonKey(name: 'Route_Code') String? get routeCode;@JsonKey(name: 'ROUTE_NAME') String? get routeName;@JsonKey(name: 'Flushing') String? get flushing;@JsonKey(name: 'FAT%') String? get fat;@JsonKey(name: 'P&L FAT KG') String? get fatKg;@JsonKey(name: 'SNF%') String? get snf;@JsonKey(name: 'P&L SNF KG') String? get snfKg;@JsonKey(name: 'Temp') String? get temp;@JsonKey(name: 'RetestingFAT%') String? get retestingFat;@JsonKey(name: 'RetestingSNF%') String? get retestingSnf;@JsonKey(name: 'DocumentDate') String? get documentDate;@JsonKey(name: 'Result') String? get result;
/// Create a copy of TankerTestingRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TankerTestingRowCopyWith<TankerTestingRow> get copyWith => _$TankerTestingRowCopyWithImpl<TankerTestingRow>(this as TankerTestingRow, _$identity);

  /// Serializes this TankerTestingRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TankerTestingRow&&(identical(other.tankerNo, tankerNo) || other.tankerNo == tankerNo)&&(identical(other.tripNo, tripNo) || other.tripNo == tripNo)&&(identical(other.routeCode, routeCode) || other.routeCode == routeCode)&&(identical(other.routeName, routeName) || other.routeName == routeName)&&(identical(other.flushing, flushing) || other.flushing == flushing)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.retestingFat, retestingFat) || other.retestingFat == retestingFat)&&(identical(other.retestingSnf, retestingSnf) || other.retestingSnf == retestingSnf)&&(identical(other.documentDate, documentDate) || other.documentDate == documentDate)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tankerNo,tripNo,routeCode,routeName,flushing,fat,fatKg,snf,snfKg,temp,retestingFat,retestingSnf,documentDate,result);

@override
String toString() {
  return 'TankerTestingRow(tankerNo: $tankerNo, tripNo: $tripNo, routeCode: $routeCode, routeName: $routeName, flushing: $flushing, fat: $fat, fatKg: $fatKg, snf: $snf, snfKg: $snfKg, temp: $temp, retestingFat: $retestingFat, retestingSnf: $retestingSnf, documentDate: $documentDate, result: $result)';
}


}

/// @nodoc
abstract mixin class $TankerTestingRowCopyWith<$Res>  {
  factory $TankerTestingRowCopyWith(TankerTestingRow value, $Res Function(TankerTestingRow) _then) = _$TankerTestingRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Tanker_No') String? tankerNo,@JsonKey(name: 'Trip_No') String? tripNo,@JsonKey(name: 'Route_Code') String? routeCode,@JsonKey(name: 'ROUTE_NAME') String? routeName,@JsonKey(name: 'Flushing') String? flushing,@JsonKey(name: 'FAT%') String? fat,@JsonKey(name: 'P&L FAT KG') String? fatKg,@JsonKey(name: 'SNF%') String? snf,@JsonKey(name: 'P&L SNF KG') String? snfKg,@JsonKey(name: 'Temp') String? temp,@JsonKey(name: 'RetestingFAT%') String? retestingFat,@JsonKey(name: 'RetestingSNF%') String? retestingSnf,@JsonKey(name: 'DocumentDate') String? documentDate,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$TankerTestingRowCopyWithImpl<$Res>
    implements $TankerTestingRowCopyWith<$Res> {
  _$TankerTestingRowCopyWithImpl(this._self, this._then);

  final TankerTestingRow _self;
  final $Res Function(TankerTestingRow) _then;

/// Create a copy of TankerTestingRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tankerNo = freezed,Object? tripNo = freezed,Object? routeCode = freezed,Object? routeName = freezed,Object? flushing = freezed,Object? fat = freezed,Object? fatKg = freezed,Object? snf = freezed,Object? snfKg = freezed,Object? temp = freezed,Object? retestingFat = freezed,Object? retestingSnf = freezed,Object? documentDate = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
tankerNo: freezed == tankerNo ? _self.tankerNo : tankerNo // ignore: cast_nullable_to_non_nullable
as String?,tripNo: freezed == tripNo ? _self.tripNo : tripNo // ignore: cast_nullable_to_non_nullable
as String?,routeCode: freezed == routeCode ? _self.routeCode : routeCode // ignore: cast_nullable_to_non_nullable
as String?,routeName: freezed == routeName ? _self.routeName : routeName // ignore: cast_nullable_to_non_nullable
as String?,flushing: freezed == flushing ? _self.flushing : flushing // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,temp: freezed == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as String?,retestingFat: freezed == retestingFat ? _self.retestingFat : retestingFat // ignore: cast_nullable_to_non_nullable
as String?,retestingSnf: freezed == retestingSnf ? _self.retestingSnf : retestingSnf // ignore: cast_nullable_to_non_nullable
as String?,documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TankerTestingRow].
extension TankerTestingRowPatterns on TankerTestingRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TankerTestingRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TankerTestingRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TankerTestingRow value)  $default,){
final _that = this;
switch (_that) {
case _TankerTestingRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TankerTestingRow value)?  $default,){
final _that = this;
switch (_that) {
case _TankerTestingRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Tanker_No')  String? tankerNo, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'Route_Code')  String? routeCode, @JsonKey(name: 'ROUTE_NAME')  String? routeName, @JsonKey(name: 'Flushing')  String? flushing, @JsonKey(name: 'FAT%')  String? fat, @JsonKey(name: 'P&L FAT KG')  String? fatKg, @JsonKey(name: 'SNF%')  String? snf, @JsonKey(name: 'P&L SNF KG')  String? snfKg, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'RetestingFAT%')  String? retestingFat, @JsonKey(name: 'RetestingSNF%')  String? retestingSnf, @JsonKey(name: 'DocumentDate')  String? documentDate, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TankerTestingRow() when $default != null:
return $default(_that.tankerNo,_that.tripNo,_that.routeCode,_that.routeName,_that.flushing,_that.fat,_that.fatKg,_that.snf,_that.snfKg,_that.temp,_that.retestingFat,_that.retestingSnf,_that.documentDate,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Tanker_No')  String? tankerNo, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'Route_Code')  String? routeCode, @JsonKey(name: 'ROUTE_NAME')  String? routeName, @JsonKey(name: 'Flushing')  String? flushing, @JsonKey(name: 'FAT%')  String? fat, @JsonKey(name: 'P&L FAT KG')  String? fatKg, @JsonKey(name: 'SNF%')  String? snf, @JsonKey(name: 'P&L SNF KG')  String? snfKg, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'RetestingFAT%')  String? retestingFat, @JsonKey(name: 'RetestingSNF%')  String? retestingSnf, @JsonKey(name: 'DocumentDate')  String? documentDate, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _TankerTestingRow():
return $default(_that.tankerNo,_that.tripNo,_that.routeCode,_that.routeName,_that.flushing,_that.fat,_that.fatKg,_that.snf,_that.snfKg,_that.temp,_that.retestingFat,_that.retestingSnf,_that.documentDate,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Tanker_No')  String? tankerNo, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'Route_Code')  String? routeCode, @JsonKey(name: 'ROUTE_NAME')  String? routeName, @JsonKey(name: 'Flushing')  String? flushing, @JsonKey(name: 'FAT%')  String? fat, @JsonKey(name: 'P&L FAT KG')  String? fatKg, @JsonKey(name: 'SNF%')  String? snf, @JsonKey(name: 'P&L SNF KG')  String? snfKg, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'RetestingFAT%')  String? retestingFat, @JsonKey(name: 'RetestingSNF%')  String? retestingSnf, @JsonKey(name: 'DocumentDate')  String? documentDate, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _TankerTestingRow() when $default != null:
return $default(_that.tankerNo,_that.tripNo,_that.routeCode,_that.routeName,_that.flushing,_that.fat,_that.fatKg,_that.snf,_that.snfKg,_that.temp,_that.retestingFat,_that.retestingSnf,_that.documentDate,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TankerTestingRow implements TankerTestingRow {
  const _TankerTestingRow({@JsonKey(name: 'Tanker_No') this.tankerNo, @JsonKey(name: 'Trip_No') this.tripNo, @JsonKey(name: 'Route_Code') this.routeCode, @JsonKey(name: 'ROUTE_NAME') this.routeName, @JsonKey(name: 'Flushing') this.flushing, @JsonKey(name: 'FAT%') this.fat, @JsonKey(name: 'P&L FAT KG') this.fatKg, @JsonKey(name: 'SNF%') this.snf, @JsonKey(name: 'P&L SNF KG') this.snfKg, @JsonKey(name: 'Temp') this.temp, @JsonKey(name: 'RetestingFAT%') this.retestingFat, @JsonKey(name: 'RetestingSNF%') this.retestingSnf, @JsonKey(name: 'DocumentDate') this.documentDate, @JsonKey(name: 'Result') this.result});
  factory _TankerTestingRow.fromJson(Map<String, dynamic> json) => _$TankerTestingRowFromJson(json);

@override@JsonKey(name: 'Tanker_No') final  String? tankerNo;
@override@JsonKey(name: 'Trip_No') final  String? tripNo;
@override@JsonKey(name: 'Route_Code') final  String? routeCode;
@override@JsonKey(name: 'ROUTE_NAME') final  String? routeName;
@override@JsonKey(name: 'Flushing') final  String? flushing;
@override@JsonKey(name: 'FAT%') final  String? fat;
@override@JsonKey(name: 'P&L FAT KG') final  String? fatKg;
@override@JsonKey(name: 'SNF%') final  String? snf;
@override@JsonKey(name: 'P&L SNF KG') final  String? snfKg;
@override@JsonKey(name: 'Temp') final  String? temp;
@override@JsonKey(name: 'RetestingFAT%') final  String? retestingFat;
@override@JsonKey(name: 'RetestingSNF%') final  String? retestingSnf;
@override@JsonKey(name: 'DocumentDate') final  String? documentDate;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of TankerTestingRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TankerTestingRowCopyWith<_TankerTestingRow> get copyWith => __$TankerTestingRowCopyWithImpl<_TankerTestingRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TankerTestingRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TankerTestingRow&&(identical(other.tankerNo, tankerNo) || other.tankerNo == tankerNo)&&(identical(other.tripNo, tripNo) || other.tripNo == tripNo)&&(identical(other.routeCode, routeCode) || other.routeCode == routeCode)&&(identical(other.routeName, routeName) || other.routeName == routeName)&&(identical(other.flushing, flushing) || other.flushing == flushing)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.retestingFat, retestingFat) || other.retestingFat == retestingFat)&&(identical(other.retestingSnf, retestingSnf) || other.retestingSnf == retestingSnf)&&(identical(other.documentDate, documentDate) || other.documentDate == documentDate)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tankerNo,tripNo,routeCode,routeName,flushing,fat,fatKg,snf,snfKg,temp,retestingFat,retestingSnf,documentDate,result);

@override
String toString() {
  return 'TankerTestingRow(tankerNo: $tankerNo, tripNo: $tripNo, routeCode: $routeCode, routeName: $routeName, flushing: $flushing, fat: $fat, fatKg: $fatKg, snf: $snf, snfKg: $snfKg, temp: $temp, retestingFat: $retestingFat, retestingSnf: $retestingSnf, documentDate: $documentDate, result: $result)';
}


}

/// @nodoc
abstract mixin class _$TankerTestingRowCopyWith<$Res> implements $TankerTestingRowCopyWith<$Res> {
  factory _$TankerTestingRowCopyWith(_TankerTestingRow value, $Res Function(_TankerTestingRow) _then) = __$TankerTestingRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Tanker_No') String? tankerNo,@JsonKey(name: 'Trip_No') String? tripNo,@JsonKey(name: 'Route_Code') String? routeCode,@JsonKey(name: 'ROUTE_NAME') String? routeName,@JsonKey(name: 'Flushing') String? flushing,@JsonKey(name: 'FAT%') String? fat,@JsonKey(name: 'P&L FAT KG') String? fatKg,@JsonKey(name: 'SNF%') String? snf,@JsonKey(name: 'P&L SNF KG') String? snfKg,@JsonKey(name: 'Temp') String? temp,@JsonKey(name: 'RetestingFAT%') String? retestingFat,@JsonKey(name: 'RetestingSNF%') String? retestingSnf,@JsonKey(name: 'DocumentDate') String? documentDate,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$TankerTestingRowCopyWithImpl<$Res>
    implements _$TankerTestingRowCopyWith<$Res> {
  __$TankerTestingRowCopyWithImpl(this._self, this._then);

  final _TankerTestingRow _self;
  final $Res Function(_TankerTestingRow) _then;

/// Create a copy of TankerTestingRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tankerNo = freezed,Object? tripNo = freezed,Object? routeCode = freezed,Object? routeName = freezed,Object? flushing = freezed,Object? fat = freezed,Object? fatKg = freezed,Object? snf = freezed,Object? snfKg = freezed,Object? temp = freezed,Object? retestingFat = freezed,Object? retestingSnf = freezed,Object? documentDate = freezed,Object? result = freezed,}) {
  return _then(_TankerTestingRow(
tankerNo: freezed == tankerNo ? _self.tankerNo : tankerNo // ignore: cast_nullable_to_non_nullable
as String?,tripNo: freezed == tripNo ? _self.tripNo : tripNo // ignore: cast_nullable_to_non_nullable
as String?,routeCode: freezed == routeCode ? _self.routeCode : routeCode // ignore: cast_nullable_to_non_nullable
as String?,routeName: freezed == routeName ? _self.routeName : routeName // ignore: cast_nullable_to_non_nullable
as String?,flushing: freezed == flushing ? _self.flushing : flushing // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,temp: freezed == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as String?,retestingFat: freezed == retestingFat ? _self.retestingFat : retestingFat // ignore: cast_nullable_to_non_nullable
as String?,retestingSnf: freezed == retestingSnf ? _self.retestingSnf : retestingSnf // ignore: cast_nullable_to_non_nullable
as String?,documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
