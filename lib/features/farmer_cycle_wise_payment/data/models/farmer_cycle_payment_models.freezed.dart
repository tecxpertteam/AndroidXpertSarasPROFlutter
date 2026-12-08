// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'farmer_cycle_payment_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FarmerCyclePaymentResponse {

@JsonKey(name: 'CyclewiseFarmerMilkPurchaseRegister') List<FarmerCyclePaymentRow>? get rows;@JsonKey(name: 'Error') String? get error;
/// Create a copy of FarmerCyclePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerCyclePaymentResponseCopyWith<FarmerCyclePaymentResponse> get copyWith => _$FarmerCyclePaymentResponseCopyWithImpl<FarmerCyclePaymentResponse>(this as FarmerCyclePaymentResponse, _$identity);

  /// Serializes this FarmerCyclePaymentResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerCyclePaymentResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),error);

@override
String toString() {
  return 'FarmerCyclePaymentResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class $FarmerCyclePaymentResponseCopyWith<$Res>  {
  factory $FarmerCyclePaymentResponseCopyWith(FarmerCyclePaymentResponse value, $Res Function(FarmerCyclePaymentResponse) _then) = _$FarmerCyclePaymentResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'CyclewiseFarmerMilkPurchaseRegister') List<FarmerCyclePaymentRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$FarmerCyclePaymentResponseCopyWithImpl<$Res>
    implements $FarmerCyclePaymentResponseCopyWith<$Res> {
  _$FarmerCyclePaymentResponseCopyWithImpl(this._self, this._then);

  final FarmerCyclePaymentResponse _self;
  final $Res Function(FarmerCyclePaymentResponse) _then;

/// Create a copy of FarmerCyclePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<FarmerCyclePaymentRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerCyclePaymentResponse].
extension FarmerCyclePaymentResponsePatterns on FarmerCyclePaymentResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerCyclePaymentResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerCyclePaymentResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerCyclePaymentResponse value)  $default,){
final _that = this;
switch (_that) {
case _FarmerCyclePaymentResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerCyclePaymentResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerCyclePaymentResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'CyclewiseFarmerMilkPurchaseRegister')  List<FarmerCyclePaymentRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerCyclePaymentResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'CyclewiseFarmerMilkPurchaseRegister')  List<FarmerCyclePaymentRow>? rows, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _FarmerCyclePaymentResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'CyclewiseFarmerMilkPurchaseRegister')  List<FarmerCyclePaymentRow>? rows, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _FarmerCyclePaymentResponse() when $default != null:
return $default(_that.rows,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerCyclePaymentResponse implements FarmerCyclePaymentResponse {
  const _FarmerCyclePaymentResponse({@JsonKey(name: 'CyclewiseFarmerMilkPurchaseRegister') final  List<FarmerCyclePaymentRow>? rows, @JsonKey(name: 'Error') this.error}): _rows = rows;
  factory _FarmerCyclePaymentResponse.fromJson(Map<String, dynamic> json) => _$FarmerCyclePaymentResponseFromJson(json);

 final  List<FarmerCyclePaymentRow>? _rows;
@override@JsonKey(name: 'CyclewiseFarmerMilkPurchaseRegister') List<FarmerCyclePaymentRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of FarmerCyclePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerCyclePaymentResponseCopyWith<_FarmerCyclePaymentResponse> get copyWith => __$FarmerCyclePaymentResponseCopyWithImpl<_FarmerCyclePaymentResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerCyclePaymentResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerCyclePaymentResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),error);

@override
String toString() {
  return 'FarmerCyclePaymentResponse(rows: $rows, error: $error)';
}


}

/// @nodoc
abstract mixin class _$FarmerCyclePaymentResponseCopyWith<$Res> implements $FarmerCyclePaymentResponseCopyWith<$Res> {
  factory _$FarmerCyclePaymentResponseCopyWith(_FarmerCyclePaymentResponse value, $Res Function(_FarmerCyclePaymentResponse) _then) = __$FarmerCyclePaymentResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'CyclewiseFarmerMilkPurchaseRegister') List<FarmerCyclePaymentRow>? rows,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$FarmerCyclePaymentResponseCopyWithImpl<$Res>
    implements _$FarmerCyclePaymentResponseCopyWith<$Res> {
  __$FarmerCyclePaymentResponseCopyWithImpl(this._self, this._then);

  final _FarmerCyclePaymentResponse _self;
  final $Res Function(_FarmerCyclePaymentResponse) _then;

/// Create a copy of FarmerCyclePaymentResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? error = freezed,}) {
  return _then(_FarmerCyclePaymentResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<FarmerCyclePaymentRow>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FarmerCyclePaymentRow {

@JsonKey(name: 'Farmer_Code') String? get farmerCode;@JsonKey(name: 'CycleWise') String? get cycleWise;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'AvgFatPer') String? get avgFatPer;@JsonKey(name: 'AvgSnfPer') String? get avgSnfPer;@JsonKey(name: 'Amount') String? get amount;
/// Create a copy of FarmerCyclePaymentRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FarmerCyclePaymentRowCopyWith<FarmerCyclePaymentRow> get copyWith => _$FarmerCyclePaymentRowCopyWithImpl<FarmerCyclePaymentRow>(this as FarmerCyclePaymentRow, _$identity);

  /// Serializes this FarmerCyclePaymentRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FarmerCyclePaymentRow&&(identical(other.farmerCode, farmerCode) || other.farmerCode == farmerCode)&&(identical(other.cycleWise, cycleWise) || other.cycleWise == cycleWise)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.avgFatPer, avgFatPer) || other.avgFatPer == avgFatPer)&&(identical(other.avgSnfPer, avgSnfPer) || other.avgSnfPer == avgSnfPer)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,farmerCode,cycleWise,qty,avgFatPer,avgSnfPer,amount);

@override
String toString() {
  return 'FarmerCyclePaymentRow(farmerCode: $farmerCode, cycleWise: $cycleWise, qty: $qty, avgFatPer: $avgFatPer, avgSnfPer: $avgSnfPer, amount: $amount)';
}


}

/// @nodoc
abstract mixin class $FarmerCyclePaymentRowCopyWith<$Res>  {
  factory $FarmerCyclePaymentRowCopyWith(FarmerCyclePaymentRow value, $Res Function(FarmerCyclePaymentRow) _then) = _$FarmerCyclePaymentRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Farmer_Code') String? farmerCode,@JsonKey(name: 'CycleWise') String? cycleWise,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'AvgFatPer') String? avgFatPer,@JsonKey(name: 'AvgSnfPer') String? avgSnfPer,@JsonKey(name: 'Amount') String? amount
});




}
/// @nodoc
class _$FarmerCyclePaymentRowCopyWithImpl<$Res>
    implements $FarmerCyclePaymentRowCopyWith<$Res> {
  _$FarmerCyclePaymentRowCopyWithImpl(this._self, this._then);

  final FarmerCyclePaymentRow _self;
  final $Res Function(FarmerCyclePaymentRow) _then;

/// Create a copy of FarmerCyclePaymentRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? farmerCode = freezed,Object? cycleWise = freezed,Object? qty = freezed,Object? avgFatPer = freezed,Object? avgSnfPer = freezed,Object? amount = freezed,}) {
  return _then(_self.copyWith(
farmerCode: freezed == farmerCode ? _self.farmerCode : farmerCode // ignore: cast_nullable_to_non_nullable
as String?,cycleWise: freezed == cycleWise ? _self.cycleWise : cycleWise // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,avgFatPer: freezed == avgFatPer ? _self.avgFatPer : avgFatPer // ignore: cast_nullable_to_non_nullable
as String?,avgSnfPer: freezed == avgSnfPer ? _self.avgSnfPer : avgSnfPer // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FarmerCyclePaymentRow].
extension FarmerCyclePaymentRowPatterns on FarmerCyclePaymentRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FarmerCyclePaymentRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FarmerCyclePaymentRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FarmerCyclePaymentRow value)  $default,){
final _that = this;
switch (_that) {
case _FarmerCyclePaymentRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FarmerCyclePaymentRow value)?  $default,){
final _that = this;
switch (_that) {
case _FarmerCyclePaymentRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Farmer_Code')  String? farmerCode, @JsonKey(name: 'CycleWise')  String? cycleWise, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'AvgFatPer')  String? avgFatPer, @JsonKey(name: 'AvgSnfPer')  String? avgSnfPer, @JsonKey(name: 'Amount')  String? amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FarmerCyclePaymentRow() when $default != null:
return $default(_that.farmerCode,_that.cycleWise,_that.qty,_that.avgFatPer,_that.avgSnfPer,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Farmer_Code')  String? farmerCode, @JsonKey(name: 'CycleWise')  String? cycleWise, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'AvgFatPer')  String? avgFatPer, @JsonKey(name: 'AvgSnfPer')  String? avgSnfPer, @JsonKey(name: 'Amount')  String? amount)  $default,) {final _that = this;
switch (_that) {
case _FarmerCyclePaymentRow():
return $default(_that.farmerCode,_that.cycleWise,_that.qty,_that.avgFatPer,_that.avgSnfPer,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Farmer_Code')  String? farmerCode, @JsonKey(name: 'CycleWise')  String? cycleWise, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'AvgFatPer')  String? avgFatPer, @JsonKey(name: 'AvgSnfPer')  String? avgSnfPer, @JsonKey(name: 'Amount')  String? amount)?  $default,) {final _that = this;
switch (_that) {
case _FarmerCyclePaymentRow() when $default != null:
return $default(_that.farmerCode,_that.cycleWise,_that.qty,_that.avgFatPer,_that.avgSnfPer,_that.amount);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _FarmerCyclePaymentRow implements FarmerCyclePaymentRow {
  const _FarmerCyclePaymentRow({@JsonKey(name: 'Farmer_Code') this.farmerCode, @JsonKey(name: 'CycleWise') this.cycleWise, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'AvgFatPer') this.avgFatPer, @JsonKey(name: 'AvgSnfPer') this.avgSnfPer, @JsonKey(name: 'Amount') this.amount});
  factory _FarmerCyclePaymentRow.fromJson(Map<String, dynamic> json) => _$FarmerCyclePaymentRowFromJson(json);

@override@JsonKey(name: 'Farmer_Code') final  String? farmerCode;
@override@JsonKey(name: 'CycleWise') final  String? cycleWise;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'AvgFatPer') final  String? avgFatPer;
@override@JsonKey(name: 'AvgSnfPer') final  String? avgSnfPer;
@override@JsonKey(name: 'Amount') final  String? amount;

/// Create a copy of FarmerCyclePaymentRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FarmerCyclePaymentRowCopyWith<_FarmerCyclePaymentRow> get copyWith => __$FarmerCyclePaymentRowCopyWithImpl<_FarmerCyclePaymentRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FarmerCyclePaymentRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FarmerCyclePaymentRow&&(identical(other.farmerCode, farmerCode) || other.farmerCode == farmerCode)&&(identical(other.cycleWise, cycleWise) || other.cycleWise == cycleWise)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.avgFatPer, avgFatPer) || other.avgFatPer == avgFatPer)&&(identical(other.avgSnfPer, avgSnfPer) || other.avgSnfPer == avgSnfPer)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,farmerCode,cycleWise,qty,avgFatPer,avgSnfPer,amount);

@override
String toString() {
  return 'FarmerCyclePaymentRow(farmerCode: $farmerCode, cycleWise: $cycleWise, qty: $qty, avgFatPer: $avgFatPer, avgSnfPer: $avgSnfPer, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$FarmerCyclePaymentRowCopyWith<$Res> implements $FarmerCyclePaymentRowCopyWith<$Res> {
  factory _$FarmerCyclePaymentRowCopyWith(_FarmerCyclePaymentRow value, $Res Function(_FarmerCyclePaymentRow) _then) = __$FarmerCyclePaymentRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Farmer_Code') String? farmerCode,@JsonKey(name: 'CycleWise') String? cycleWise,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'AvgFatPer') String? avgFatPer,@JsonKey(name: 'AvgSnfPer') String? avgSnfPer,@JsonKey(name: 'Amount') String? amount
});




}
/// @nodoc
class __$FarmerCyclePaymentRowCopyWithImpl<$Res>
    implements _$FarmerCyclePaymentRowCopyWith<$Res> {
  __$FarmerCyclePaymentRowCopyWithImpl(this._self, this._then);

  final _FarmerCyclePaymentRow _self;
  final $Res Function(_FarmerCyclePaymentRow) _then;

/// Create a copy of FarmerCyclePaymentRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? farmerCode = freezed,Object? cycleWise = freezed,Object? qty = freezed,Object? avgFatPer = freezed,Object? avgSnfPer = freezed,Object? amount = freezed,}) {
  return _then(_FarmerCyclePaymentRow(
farmerCode: freezed == farmerCode ? _self.farmerCode : farmerCode // ignore: cast_nullable_to_non_nullable
as String?,cycleWise: freezed == cycleWise ? _self.cycleWise : cycleWise // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,avgFatPer: freezed == avgFatPer ? _self.avgFatPer : avgFatPer // ignore: cast_nullable_to_non_nullable
as String?,avgSnfPer: freezed == avgSnfPer ? _self.avgSnfPer : avgSnfPer // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
