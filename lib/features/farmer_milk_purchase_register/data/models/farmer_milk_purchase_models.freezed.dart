// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'farmer_milk_purchase_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FarmerMilkPurchaseResponse {

@JsonKey(name: 'FarmerMilkPurchaseRegister') List<FarmerMilkPurchaseRow>? get rows;@JsonKey(name: 'Error') String? get error;
/// Create a copy of FarmerMilkPurchaseResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerMilkPurchaseResponseCopyWith<FarmerMilkPurchaseResponse> get copyWith => _$FarmerMilkPurchaseResponseCopyWithImpl<FarmerMilkPurchaseResponse>(this as FarmerMilkPurchaseResponse, _$identity);

  /// Serializes this FarmerMilkPurchaseResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerMilkPurchaseResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),error);

@override
String toString() {
  return 'FarmerMilkPurchaseResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class $FarmerMilkPurchaseResponseCopyWith<$Res>  {
  factory $FarmerMilkPurchaseResponseCopyWith(FarmerMilkPurchaseResponse value, $Res Function(FarmerMilkPurchaseResponse) _then) = _$FarmerMilkPurchaseResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'FarmerMilkPurchaseRegister') List<FarmerMilkPurchaseRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$FarmerMilkPurchaseResponseCopyWithImpl<$Res>
    implements $FarmerMilkPurchaseResponseCopyWith<$Res> {
  _$FarmerMilkPurchaseResponseCopyWithImpl(this._self, this._then);

  final FarmerMilkPurchaseResponse _self;
  final $Res Function(FarmerMilkPurchaseResponse) _then;

/// Create a copy of FarmerMilkPurchaseResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<FarmerMilkPurchaseRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerMilkPurchaseResponse].
extension FarmerMilkPurchaseResponsePatterns on FarmerMilkPurchaseResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerMilkPurchaseResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerMilkPurchaseResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerMilkPurchaseResponse value)  $default,){
final _that = this;
switch (_that) {
case _FarmerMilkPurchaseResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerMilkPurchaseResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerMilkPurchaseResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'FarmerMilkPurchaseRegister')  List<FarmerMilkPurchaseRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerMilkPurchaseResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'FarmerMilkPurchaseRegister')  List<FarmerMilkPurchaseRow>? rows, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _FarmerMilkPurchaseResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'FarmerMilkPurchaseRegister')  List<FarmerMilkPurchaseRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _FarmerMilkPurchaseResponse() when $default != null:
return $default(_that.rows,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerMilkPurchaseResponse implements FarmerMilkPurchaseResponse {
  const _FarmerMilkPurchaseResponse({@JsonKey(name: 'FarmerMilkPurchaseRegister') final  List<FarmerMilkPurchaseRow>? rows, @JsonKey(name: 'Error') this.error}): _rows = rows;
  factory _FarmerMilkPurchaseResponse.fromJson(Map<String, dynamic> json) => _$FarmerMilkPurchaseResponseFromJson(json);

 final  List<FarmerMilkPurchaseRow>? _rows;
@override@JsonKey(name: 'FarmerMilkPurchaseRegister') List<FarmerMilkPurchaseRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of FarmerMilkPurchaseResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerMilkPurchaseResponseCopyWith<_FarmerMilkPurchaseResponse> get copyWith => __$FarmerMilkPurchaseResponseCopyWithImpl<_FarmerMilkPurchaseResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerMilkPurchaseResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerMilkPurchaseResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),error);

@override
String toString() {
  return 'FarmerMilkPurchaseResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class _$FarmerMilkPurchaseResponseCopyWith<$Res> implements $FarmerMilkPurchaseResponseCopyWith<$Res> {
  factory _$FarmerMilkPurchaseResponseCopyWith(_FarmerMilkPurchaseResponse value, $Res Function(_FarmerMilkPurchaseResponse) _then) = __$FarmerMilkPurchaseResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'FarmerMilkPurchaseRegister') List<FarmerMilkPurchaseRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$FarmerMilkPurchaseResponseCopyWithImpl<$Res>
    implements _$FarmerMilkPurchaseResponseCopyWith<$Res> {
  __$FarmerMilkPurchaseResponseCopyWithImpl(this._self, this._then);

  final _FarmerMilkPurchaseResponse _self;
  final $Res Function(_FarmerMilkPurchaseResponse) _then;

/// Create a copy of FarmerMilkPurchaseResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_FarmerMilkPurchaseResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<FarmerMilkPurchaseRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FarmerMilkPurchaseRow {

@JsonKey(name: 'DOC_DATE') String? get docDate;@JsonKey(name: 'SHIFT') String? get shift;@JsonKey(name: 'FARMER QTY') String? get farmerQty;@JsonKey(name: 'Avg Fat') String? get avgFat;@JsonKey(name: 'Avg Snf') String? get avgSnf;@JsonKey(name: 'Amount') String? get amount;
/// Create a copy of FarmerMilkPurchaseRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerMilkPurchaseRowCopyWith<FarmerMilkPurchaseRow> get copyWith => _$FarmerMilkPurchaseRowCopyWithImpl<FarmerMilkPurchaseRow>(this as FarmerMilkPurchaseRow, _$identity);

  /// Serializes this FarmerMilkPurchaseRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerMilkPurchaseRow&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.farmerQty, farmerQty) || other.farmerQty == farmerQty)&&(identical(other.avgFat, avgFat) || other.avgFat == avgFat)&&(identical(other.avgSnf, avgSnf) || other.avgSnf == avgSnf)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docDate,shift,farmerQty,avgFat,avgSnf,amount);

@override
String toString() {
  return 'FarmerMilkPurchaseRow(docDate: $docDate, shift: $shift, farmerQty: $farmerQty, avgFat: $avgFat, avgSnf: $avgSnf, amount: $amount)';
}


}

/// @nodoc
abstract mixin class $FarmerMilkPurchaseRowCopyWith<$Res>  {
  factory $FarmerMilkPurchaseRowCopyWith(FarmerMilkPurchaseRow value, $Res Function(FarmerMilkPurchaseRow) _then) = _$FarmerMilkPurchaseRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'DOC_DATE') String? docDate,@JsonKey(name: 'SHIFT') String? shift,@JsonKey(name: 'FARMER QTY') String? farmerQty,@JsonKey(name: 'Avg Fat') String? avgFat,@JsonKey(name: 'Avg Snf') String? avgSnf,@JsonKey(name: 'Amount') String? amount
});




}
/// @nodoc
class _$FarmerMilkPurchaseRowCopyWithImpl<$Res>
    implements $FarmerMilkPurchaseRowCopyWith<$Res> {
  _$FarmerMilkPurchaseRowCopyWithImpl(this._self, this._then);

  final FarmerMilkPurchaseRow _self;
  final $Res Function(FarmerMilkPurchaseRow) _then;

/// Create a copy of FarmerMilkPurchaseRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? docDate = freezed,Object? shift = freezed,Object? farmerQty = freezed,Object? avgFat = freezed,Object? avgSnf = freezed,Object? amount = freezed,}) {
  return _then(_self.copyWith(
docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,farmerQty: freezed == farmerQty ? _self.farmerQty : farmerQty // ignore: cast_nullable_to_non_nullable
as String?,avgFat: freezed == avgFat ? _self.avgFat : avgFat // ignore: cast_nullable_to_non_nullable
as String?,avgSnf: freezed == avgSnf ? _self.avgSnf : avgSnf // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerMilkPurchaseRow].
extension FarmerMilkPurchaseRowPatterns on FarmerMilkPurchaseRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerMilkPurchaseRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerMilkPurchaseRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerMilkPurchaseRow value)  $default,){
final _that = this;
switch (_that) {
case _FarmerMilkPurchaseRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerMilkPurchaseRow value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerMilkPurchaseRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'DOC_DATE')  String? docDate, @JsonKey(name: 'SHIFT')  String? shift, @JsonKey(name: 'FARMER QTY')  String? farmerQty, @JsonKey(name: 'Avg Fat')  String? avgFat, @JsonKey(name: 'Avg Snf')  String? avgSnf, @JsonKey(name: 'Amount')  String? amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerMilkPurchaseRow() when $default != null:
return $default(_that.docDate,_that.shift,_that.farmerQty,_that.avgFat,_that.avgSnf,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'DOC_DATE')  String? docDate, @JsonKey(name: 'SHIFT')  String? shift, @JsonKey(name: 'FARMER QTY')  String? farmerQty, @JsonKey(name: 'Avg Fat')  String? avgFat, @JsonKey(name: 'Avg Snf')  String? avgSnf, @JsonKey(name: 'Amount')  String? amount)  $default,) {final _that = this;
switch (_that) {
case _FarmerMilkPurchaseRow():
return $default(_that.docDate,_that.shift,_that.farmerQty,_that.avgFat,_that.avgSnf,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'DOC_DATE')  String? docDate, @JsonKey(name: 'SHIFT')  String? shift, @JsonKey(name: 'FARMER QTY')  String? farmerQty, @JsonKey(name: 'Avg Fat')  String? avgFat, @JsonKey(name: 'Avg Snf')  String? avgSnf, @JsonKey(name: 'Amount')  String? amount)?  $default,) {final _that = this;
switch (_that) {
case _FarmerMilkPurchaseRow() when $default != null:
return $default(_that.docDate,_that.shift,_that.farmerQty,_that.avgFat,_that.avgSnf,_that.amount);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerMilkPurchaseRow implements FarmerMilkPurchaseRow {
  const _FarmerMilkPurchaseRow({@JsonKey(name: 'DOC_DATE') this.docDate, @JsonKey(name: 'SHIFT') this.shift, @JsonKey(name: 'FARMER QTY') this.farmerQty, @JsonKey(name: 'Avg Fat') this.avgFat, @JsonKey(name: 'Avg Snf') this.avgSnf, @JsonKey(name: 'Amount') this.amount});
  factory _FarmerMilkPurchaseRow.fromJson(Map<String, dynamic> json) => _$FarmerMilkPurchaseRowFromJson(json);

@override@JsonKey(name: 'DOC_DATE') final  String? docDate;
@override@JsonKey(name: 'SHIFT') final  String? shift;
@override@JsonKey(name: 'FARMER QTY') final  String? farmerQty;
@override@JsonKey(name: 'Avg Fat') final  String? avgFat;
@override@JsonKey(name: 'Avg Snf') final  String? avgSnf;
@override@JsonKey(name: 'Amount') final  String? amount;

/// Create a copy of FarmerMilkPurchaseRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerMilkPurchaseRowCopyWith<_FarmerMilkPurchaseRow> get copyWith => __$FarmerMilkPurchaseRowCopyWithImpl<_FarmerMilkPurchaseRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerMilkPurchaseRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerMilkPurchaseRow&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.farmerQty, farmerQty) || other.farmerQty == farmerQty)&&(identical(other.avgFat, avgFat) || other.avgFat == avgFat)&&(identical(other.avgSnf, avgSnf) || other.avgSnf == avgSnf)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docDate,shift,farmerQty,avgFat,avgSnf,amount);

@override
String toString() {
  return 'FarmerMilkPurchaseRow(docDate: $docDate, shift: $shift, farmerQty: $farmerQty, avgFat: $avgFat, avgSnf: $avgSnf, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$FarmerMilkPurchaseRowCopyWith<$Res> implements $FarmerMilkPurchaseRowCopyWith<$Res> {
  factory _$FarmerMilkPurchaseRowCopyWith(_FarmerMilkPurchaseRow value, $Res Function(_FarmerMilkPurchaseRow) _then) = __$FarmerMilkPurchaseRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'DOC_DATE') String? docDate,@JsonKey(name: 'SHIFT') String? shift,@JsonKey(name: 'FARMER QTY') String? farmerQty,@JsonKey(name: 'Avg Fat') String? avgFat,@JsonKey(name: 'Avg Snf') String? avgSnf,@JsonKey(name: 'Amount') String? amount
});




}
/// @nodoc
class __$FarmerMilkPurchaseRowCopyWithImpl<$Res>
    implements _$FarmerMilkPurchaseRowCopyWith<$Res> {
  __$FarmerMilkPurchaseRowCopyWithImpl(this._self, this._then);

  final _FarmerMilkPurchaseRow _self;
  final $Res Function(_FarmerMilkPurchaseRow) _then;

/// Create a copy of FarmerMilkPurchaseRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? docDate = freezed,Object? shift = freezed,Object? farmerQty = freezed,Object? avgFat = freezed,Object? avgSnf = freezed,Object? amount = freezed,}) {
  return _then(_FarmerMilkPurchaseRow(
docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,farmerQty: freezed == farmerQty ? _self.farmerQty : farmerQty // ignore: cast_nullable_to_non_nullable
as String?,avgFat: freezed == avgFat ? _self.avgFat : avgFat // ignore: cast_nullable_to_non_nullable
as String?,avgSnf: freezed == avgSnf ? _self.avgSnf : avgSnf // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
