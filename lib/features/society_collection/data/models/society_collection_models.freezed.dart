// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'society_collection_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SocietyCollectionResponse {

@JsonKey(name: 'GetLedger') List<SocietyCollectionRow>? get rows;
/// Create a copy of SocietyCollectionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SocietyCollectionResponseCopyWith<SocietyCollectionResponse> get copyWith => _$SocietyCollectionResponseCopyWithImpl<SocietyCollectionResponse>(this as SocietyCollectionResponse, _$identity);

  /// Serializes this SocietyCollectionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SocietyCollectionResponse&&const DeepCollectionEquality().equals(other.rows, rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows));

@override
String toString() {
  return 'SocietyCollectionResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class $SocietyCollectionResponseCopyWith<$Res>  {
  factory $SocietyCollectionResponseCopyWith(SocietyCollectionResponse value, $Res Function(SocietyCollectionResponse) _then) = _$SocietyCollectionResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetLedger') List<SocietyCollectionRow>? rows
});




}
/// @nodoc
class _$SocietyCollectionResponseCopyWithImpl<$Res>
    implements $SocietyCollectionResponseCopyWith<$Res> {
  _$SocietyCollectionResponseCopyWithImpl(this._self, this._then);

  final SocietyCollectionResponse _self;
  final $Res Function(SocietyCollectionResponse) _then;

/// Create a copy of SocietyCollectionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<SocietyCollectionRow>?,
  ));
}

}


/// Adds pattern-matching-related methods to [SocietyCollectionResponse].
extension SocietyCollectionResponsePatterns on SocietyCollectionResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SocietyCollectionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SocietyCollectionResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SocietyCollectionResponse value)  $default,){
final _that = this;
switch (_that) {
case _SocietyCollectionResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SocietyCollectionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SocietyCollectionResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetLedger')  List<SocietyCollectionRow>? rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SocietyCollectionResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetLedger')  List<SocietyCollectionRow>? rows)  $default,) {final _that = this;
switch (_that) {
case _SocietyCollectionResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetLedger')  List<SocietyCollectionRow>? rows)?  $default,) {final _that = this;
switch (_that) {
case _SocietyCollectionResponse() when $default != null:
return $default(_that.rows);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _SocietyCollectionResponse implements SocietyCollectionResponse {
  const _SocietyCollectionResponse({@JsonKey(name: 'GetLedger') final  List<SocietyCollectionRow>? rows}): _rows = rows;
  factory _SocietyCollectionResponse.fromJson(Map<String, dynamic> json) => _$SocietyCollectionResponseFromJson(json);

 final  List<SocietyCollectionRow>? _rows;
@override@JsonKey(name: 'GetLedger') List<SocietyCollectionRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of SocietyCollectionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SocietyCollectionResponseCopyWith<_SocietyCollectionResponse> get copyWith => __$SocietyCollectionResponseCopyWithImpl<_SocietyCollectionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SocietyCollectionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SocietyCollectionResponse&&const DeepCollectionEquality().equals(other._rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'SocietyCollectionResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$SocietyCollectionResponseCopyWith<$Res> implements $SocietyCollectionResponseCopyWith<$Res> {
  factory _$SocietyCollectionResponseCopyWith(_SocietyCollectionResponse value, $Res Function(_SocietyCollectionResponse) _then) = __$SocietyCollectionResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetLedger') List<SocietyCollectionRow>? rows
});




}
/// @nodoc
class __$SocietyCollectionResponseCopyWithImpl<$Res>
    implements _$SocietyCollectionResponseCopyWith<$Res> {
  __$SocietyCollectionResponseCopyWithImpl(this._self, this._then);

  final _SocietyCollectionResponse _self;
  final $Res Function(_SocietyCollectionResponse) _then;

/// Create a copy of SocietyCollectionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,}) {
  return _then(_SocietyCollectionResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<SocietyCollectionRow>?,
  ));
}


}


/// @nodoc
mixin _$SocietyCollectionRow {

@JsonKey(name: 'Date') String? get date;@JsonKey(name: 'Shift') String? get shift;@JsonKey(name: 'Vlc Uploader Code') String? get vlcUploaderCode;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'FAT(%)') String? get fat;@JsonKey(name: 'SNF(%)') String? get snf;@JsonKey(name: 'FATKG') String? get fatKg;@JsonKey(name: 'SNFKG') String? get snfKg;@JsonKey(name: 'Amount') String? get amount;@JsonKey(name: 'Reject_Type') String? get rejectType;@JsonKey(name: 'Result') String? get result;
/// Create a copy of SocietyCollectionRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SocietyCollectionRowCopyWith<SocietyCollectionRow> get copyWith => _$SocietyCollectionRowCopyWithImpl<SocietyCollectionRow>(this as SocietyCollectionRow, _$identity);

  /// Serializes this SocietyCollectionRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SocietyCollectionRow&&(identical(other.date, date) || other.date == date)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.vlcUploaderCode, vlcUploaderCode) || other.vlcUploaderCode == vlcUploaderCode)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.rejectType, rejectType) || other.rejectType == rejectType)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,shift,vlcUploaderCode,qty,fat,snf,fatKg,snfKg,amount,rejectType,result);

@override
String toString() {
  return 'SocietyCollectionRow(date: $date, shift: $shift, vlcUploaderCode: $vlcUploaderCode, qty: $qty, fat: $fat, snf: $snf, fatKg: $fatKg, snfKg: $snfKg, amount: $amount, rejectType: $rejectType, result: $result)';
}


}

/// @nodoc
abstract mixin class $SocietyCollectionRowCopyWith<$Res>  {
  factory $SocietyCollectionRowCopyWith(SocietyCollectionRow value, $Res Function(SocietyCollectionRow) _then) = _$SocietyCollectionRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Date') String? date,@JsonKey(name: 'Shift') String? shift,@JsonKey(name: 'Vlc Uploader Code') String? vlcUploaderCode,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT(%)') String? fat,@JsonKey(name: 'SNF(%)') String? snf,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Reject_Type') String? rejectType,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$SocietyCollectionRowCopyWithImpl<$Res>
    implements $SocietyCollectionRowCopyWith<$Res> {
  _$SocietyCollectionRowCopyWithImpl(this._self, this._then);

  final SocietyCollectionRow _self;
  final $Res Function(SocietyCollectionRow) _then;

/// Create a copy of SocietyCollectionRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = freezed,Object? shift = freezed,Object? vlcUploaderCode = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? amount = freezed,Object? rejectType = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,vlcUploaderCode: freezed == vlcUploaderCode ? _self.vlcUploaderCode : vlcUploaderCode // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,rejectType: freezed == rejectType ? _self.rejectType : rejectType // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SocietyCollectionRow].
extension SocietyCollectionRowPatterns on SocietyCollectionRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SocietyCollectionRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SocietyCollectionRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SocietyCollectionRow value)  $default,){
final _that = this;
switch (_that) {
case _SocietyCollectionRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SocietyCollectionRow value)?  $default,){
final _that = this;
switch (_that) {
case _SocietyCollectionRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Date')  String? date, @JsonKey(name: 'Shift')  String? shift, @JsonKey(name: 'Vlc Uploader Code')  String? vlcUploaderCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT(%)')  String? fat, @JsonKey(name: 'SNF(%)')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Reject_Type')  String? rejectType, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SocietyCollectionRow() when $default != null:
return $default(_that.date,_that.shift,_that.vlcUploaderCode,_that.qty,_that.fat,_that.snf,_that.fatKg,_that.snfKg,_that.amount,_that.rejectType,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Date')  String? date, @JsonKey(name: 'Shift')  String? shift, @JsonKey(name: 'Vlc Uploader Code')  String? vlcUploaderCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT(%)')  String? fat, @JsonKey(name: 'SNF(%)')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Reject_Type')  String? rejectType, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _SocietyCollectionRow():
return $default(_that.date,_that.shift,_that.vlcUploaderCode,_that.qty,_that.fat,_that.snf,_that.fatKg,_that.snfKg,_that.amount,_that.rejectType,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Date')  String? date, @JsonKey(name: 'Shift')  String? shift, @JsonKey(name: 'Vlc Uploader Code')  String? vlcUploaderCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT(%)')  String? fat, @JsonKey(name: 'SNF(%)')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Reject_Type')  String? rejectType, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _SocietyCollectionRow() when $default != null:
return $default(_that.date,_that.shift,_that.vlcUploaderCode,_that.qty,_that.fat,_that.snf,_that.fatKg,_that.snfKg,_that.amount,_that.rejectType,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _SocietyCollectionRow implements SocietyCollectionRow {
  const _SocietyCollectionRow({@JsonKey(name: 'Date') this.date, @JsonKey(name: 'Shift') this.shift, @JsonKey(name: 'Vlc Uploader Code') this.vlcUploaderCode, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'FAT(%)') this.fat, @JsonKey(name: 'SNF(%)') this.snf, @JsonKey(name: 'FATKG') this.fatKg, @JsonKey(name: 'SNFKG') this.snfKg, @JsonKey(name: 'Amount') this.amount, @JsonKey(name: 'Reject_Type') this.rejectType, @JsonKey(name: 'Result') this.result});
  factory _SocietyCollectionRow.fromJson(Map<String, dynamic> json) => _$SocietyCollectionRowFromJson(json);

@override@JsonKey(name: 'Date') final  String? date;
@override@JsonKey(name: 'Shift') final  String? shift;
@override@JsonKey(name: 'Vlc Uploader Code') final  String? vlcUploaderCode;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'FAT(%)') final  String? fat;
@override@JsonKey(name: 'SNF(%)') final  String? snf;
@override@JsonKey(name: 'FATKG') final  String? fatKg;
@override@JsonKey(name: 'SNFKG') final  String? snfKg;
@override@JsonKey(name: 'Amount') final  String? amount;
@override@JsonKey(name: 'Reject_Type') final  String? rejectType;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of SocietyCollectionRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SocietyCollectionRowCopyWith<_SocietyCollectionRow> get copyWith => __$SocietyCollectionRowCopyWithImpl<_SocietyCollectionRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SocietyCollectionRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SocietyCollectionRow&&(identical(other.date, date) || other.date == date)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.vlcUploaderCode, vlcUploaderCode) || other.vlcUploaderCode == vlcUploaderCode)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.rejectType, rejectType) || other.rejectType == rejectType)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,shift,vlcUploaderCode,qty,fat,snf,fatKg,snfKg,amount,rejectType,result);

@override
String toString() {
  return 'SocietyCollectionRow(date: $date, shift: $shift, vlcUploaderCode: $vlcUploaderCode, qty: $qty, fat: $fat, snf: $snf, fatKg: $fatKg, snfKg: $snfKg, amount: $amount, rejectType: $rejectType, result: $result)';
}


}

/// @nodoc
abstract mixin class _$SocietyCollectionRowCopyWith<$Res> implements $SocietyCollectionRowCopyWith<$Res> {
  factory _$SocietyCollectionRowCopyWith(_SocietyCollectionRow value, $Res Function(_SocietyCollectionRow) _then) = __$SocietyCollectionRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Date') String? date,@JsonKey(name: 'Shift') String? shift,@JsonKey(name: 'Vlc Uploader Code') String? vlcUploaderCode,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT(%)') String? fat,@JsonKey(name: 'SNF(%)') String? snf,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Reject_Type') String? rejectType,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$SocietyCollectionRowCopyWithImpl<$Res>
    implements _$SocietyCollectionRowCopyWith<$Res> {
  __$SocietyCollectionRowCopyWithImpl(this._self, this._then);

  final _SocietyCollectionRow _self;
  final $Res Function(_SocietyCollectionRow) _then;

/// Create a copy of SocietyCollectionRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = freezed,Object? shift = freezed,Object? vlcUploaderCode = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? fatKg = freezed,Object? snfKg = freezed,Object? amount = freezed,Object? rejectType = freezed,Object? result = freezed,}) {
  return _then(_SocietyCollectionRow(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,vlcUploaderCode: freezed == vlcUploaderCode ? _self.vlcUploaderCode : vlcUploaderCode // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,rejectType: freezed == rejectType ? _self.rejectType : rejectType // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
