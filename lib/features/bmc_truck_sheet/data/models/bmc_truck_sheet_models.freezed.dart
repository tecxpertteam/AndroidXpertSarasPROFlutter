// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bmc_truck_sheet_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BmcTruckSheetResponse {

@JsonKey(name: 'Loving') List<BmcTruckSheetLoving>? get loving;
/// Create a copy of BmcTruckSheetResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcTruckSheetResponseCopyWith<BmcTruckSheetResponse> get copyWith => _$BmcTruckSheetResponseCopyWithImpl<BmcTruckSheetResponse>(this as BmcTruckSheetResponse, _$identity);

  /// Serializes this BmcTruckSheetResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcTruckSheetResponse&&const DeepCollectionEquality().equals(other.loving, loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving));

@override
String toString() {
  return 'BmcTruckSheetResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class $BmcTruckSheetResponseCopyWith<$Res>  {
  factory $BmcTruckSheetResponseCopyWith(BmcTruckSheetResponse value, $Res Function(BmcTruckSheetResponse) _then) = _$BmcTruckSheetResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<BmcTruckSheetLoving>? loving
});




}
/// @nodoc
class _$BmcTruckSheetResponseCopyWithImpl<$Res>
    implements $BmcTruckSheetResponseCopyWith<$Res> {
  _$BmcTruckSheetResponseCopyWithImpl(this._self, this._then);

  final BmcTruckSheetResponse _self;
  final $Res Function(BmcTruckSheetResponse) _then;

/// Create a copy of BmcTruckSheetResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<BmcTruckSheetLoving>?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcTruckSheetResponse].
extension BmcTruckSheetResponsePatterns on BmcTruckSheetResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcTruckSheetResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcTruckSheetResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcTruckSheetResponse value)  $default,){
final _that = this;
switch (_that) {
case _BmcTruckSheetResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcTruckSheetResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BmcTruckSheetResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<BmcTruckSheetLoving>? loving)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcTruckSheetResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<BmcTruckSheetLoving>? loving)  $default,) {final _that = this;
switch (_that) {
case _BmcTruckSheetResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<BmcTruckSheetLoving>? loving)?  $default,) {final _that = this;
switch (_that) {
case _BmcTruckSheetResponse() when $default != null:
return $default(_that.loving);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcTruckSheetResponse implements BmcTruckSheetResponse {
  const _BmcTruckSheetResponse({@JsonKey(name: 'Loving') final  List<BmcTruckSheetLoving>? loving}): _loving = loving;
  factory _BmcTruckSheetResponse.fromJson(Map<String, dynamic> json) => _$BmcTruckSheetResponseFromJson(json);

 final  List<BmcTruckSheetLoving>? _loving;
@override@JsonKey(name: 'Loving') List<BmcTruckSheetLoving>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of BmcTruckSheetResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcTruckSheetResponseCopyWith<_BmcTruckSheetResponse> get copyWith => __$BmcTruckSheetResponseCopyWithImpl<_BmcTruckSheetResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcTruckSheetResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcTruckSheetResponse&&const DeepCollectionEquality().equals(other._loving, _loving));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving));

@override
String toString() {
  return 'BmcTruckSheetResponse(loving: $loving)';
}


}

/// @nodoc
abstract mixin class _$BmcTruckSheetResponseCopyWith<$Res> implements $BmcTruckSheetResponseCopyWith<$Res> {
  factory _$BmcTruckSheetResponseCopyWith(_BmcTruckSheetResponse value, $Res Function(_BmcTruckSheetResponse) _then) = __$BmcTruckSheetResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<BmcTruckSheetLoving>? loving
});




}
/// @nodoc
class __$BmcTruckSheetResponseCopyWithImpl<$Res>
    implements _$BmcTruckSheetResponseCopyWith<$Res> {
  __$BmcTruckSheetResponseCopyWithImpl(this._self, this._then);

  final _BmcTruckSheetResponse _self;
  final $Res Function(_BmcTruckSheetResponse) _then;

/// Create a copy of BmcTruckSheetResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,}) {
  return _then(_BmcTruckSheetResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<BmcTruckSheetLoving>?,
  ));
}


}


/// @nodoc
mixin _$BmcTruckSheetLoving {

@JsonKey(name: 'Response_Code') List<BmcTruckHeader>? get responseCode;@JsonKey(name: 'Response_Trip') List<BmcTruckTrip>? get responseTrip;@JsonKey(name: 'Response_DCS') List<BmcTruckDcs>? get responseDcs;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'ERROR_Code') String? get errorCode;
/// Create a copy of BmcTruckSheetLoving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcTruckSheetLovingCopyWith<BmcTruckSheetLoving> get copyWith => _$BmcTruckSheetLovingCopyWithImpl<BmcTruckSheetLoving>(this as BmcTruckSheetLoving, _$identity);

  /// Serializes this BmcTruckSheetLoving to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcTruckSheetLoving&&const DeepCollectionEquality().equals(other.responseCode, responseCode)&&const DeepCollectionEquality().equals(other.responseTrip, responseTrip)&&const DeepCollectionEquality().equals(other.responseDcs, responseDcs)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(responseCode),const DeepCollectionEquality().hash(responseTrip),const DeepCollectionEquality().hash(responseDcs),result,errorCode);

@override
String toString() {
  return 'BmcTruckSheetLoving(responseCode: $responseCode, responseTrip: $responseTrip, responseDcs: $responseDcs, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $BmcTruckSheetLovingCopyWith<$Res>  {
  factory $BmcTruckSheetLovingCopyWith(BmcTruckSheetLoving value, $Res Function(BmcTruckSheetLoving) _then) = _$BmcTruckSheetLovingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response_Code') List<BmcTruckHeader>? responseCode,@JsonKey(name: 'Response_Trip') List<BmcTruckTrip>? responseTrip,@JsonKey(name: 'Response_DCS') List<BmcTruckDcs>? responseDcs,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class _$BmcTruckSheetLovingCopyWithImpl<$Res>
    implements $BmcTruckSheetLovingCopyWith<$Res> {
  _$BmcTruckSheetLovingCopyWithImpl(this._self, this._then);

  final BmcTruckSheetLoving _self;
  final $Res Function(BmcTruckSheetLoving) _then;

/// Create a copy of BmcTruckSheetLoving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? responseCode = freezed,Object? responseTrip = freezed,Object? responseDcs = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_self.copyWith(
responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<BmcTruckHeader>?,responseTrip: freezed == responseTrip ? _self.responseTrip : responseTrip // ignore: cast_nullable_to_non_nullable
as List<BmcTruckTrip>?,responseDcs: freezed == responseDcs ? _self.responseDcs : responseDcs // ignore: cast_nullable_to_non_nullable
as List<BmcTruckDcs>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcTruckSheetLoving].
extension BmcTruckSheetLovingPatterns on BmcTruckSheetLoving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcTruckSheetLoving value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcTruckSheetLoving() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcTruckSheetLoving value)  $default,){
final _that = this;
switch (_that) {
case _BmcTruckSheetLoving():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcTruckSheetLoving value)?  $default,){
final _that = this;
switch (_that) {
case _BmcTruckSheetLoving() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<BmcTruckHeader>? responseCode, @JsonKey(name: 'Response_Trip')  List<BmcTruckTrip>? responseTrip, @JsonKey(name: 'Response_DCS')  List<BmcTruckDcs>? responseDcs, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcTruckSheetLoving() when $default != null:
return $default(_that.responseCode,_that.responseTrip,_that.responseDcs,_that.result,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response_Code')  List<BmcTruckHeader>? responseCode, @JsonKey(name: 'Response_Trip')  List<BmcTruckTrip>? responseTrip, @JsonKey(name: 'Response_DCS')  List<BmcTruckDcs>? responseDcs, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _BmcTruckSheetLoving():
return $default(_that.responseCode,_that.responseTrip,_that.responseDcs,_that.result,_that.errorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response_Code')  List<BmcTruckHeader>? responseCode, @JsonKey(name: 'Response_Trip')  List<BmcTruckTrip>? responseTrip, @JsonKey(name: 'Response_DCS')  List<BmcTruckDcs>? responseDcs, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _BmcTruckSheetLoving() when $default != null:
return $default(_that.responseCode,_that.responseTrip,_that.responseDcs,_that.result,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcTruckSheetLoving implements BmcTruckSheetLoving {
  const _BmcTruckSheetLoving({@JsonKey(name: 'Response_Code') final  List<BmcTruckHeader>? responseCode, @JsonKey(name: 'Response_Trip') final  List<BmcTruckTrip>? responseTrip, @JsonKey(name: 'Response_DCS') final  List<BmcTruckDcs>? responseDcs, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'ERROR_Code') this.errorCode}): _responseCode = responseCode,_responseTrip = responseTrip,_responseDcs = responseDcs;
  factory _BmcTruckSheetLoving.fromJson(Map<String, dynamic> json) => _$BmcTruckSheetLovingFromJson(json);

 final  List<BmcTruckHeader>? _responseCode;
@override@JsonKey(name: 'Response_Code') List<BmcTruckHeader>? get responseCode {
  final value = _responseCode;
  if (value == null) return null;
  if (_responseCode is EqualUnmodifiableListView) return _responseCode;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<BmcTruckTrip>? _responseTrip;
@override@JsonKey(name: 'Response_Trip') List<BmcTruckTrip>? get responseTrip {
  final value = _responseTrip;
  if (value == null) return null;
  if (_responseTrip is EqualUnmodifiableListView) return _responseTrip;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<BmcTruckDcs>? _responseDcs;
@override@JsonKey(name: 'Response_DCS') List<BmcTruckDcs>? get responseDcs {
  final value = _responseDcs;
  if (value == null) return null;
  if (_responseDcs is EqualUnmodifiableListView) return _responseDcs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;

/// Create a copy of BmcTruckSheetLoving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcTruckSheetLovingCopyWith<_BmcTruckSheetLoving> get copyWith => __$BmcTruckSheetLovingCopyWithImpl<_BmcTruckSheetLoving>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcTruckSheetLovingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcTruckSheetLoving&&const DeepCollectionEquality().equals(other._responseCode, _responseCode)&&const DeepCollectionEquality().equals(other._responseTrip, _responseTrip)&&const DeepCollectionEquality().equals(other._responseDcs, _responseDcs)&&(identical(other.result, result) || other.result == result)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_responseCode),const DeepCollectionEquality().hash(_responseTrip),const DeepCollectionEquality().hash(_responseDcs),result,errorCode);

@override
String toString() {
  return 'BmcTruckSheetLoving(responseCode: $responseCode, responseTrip: $responseTrip, responseDcs: $responseDcs, result: $result, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$BmcTruckSheetLovingCopyWith<$Res> implements $BmcTruckSheetLovingCopyWith<$Res> {
  factory _$BmcTruckSheetLovingCopyWith(_BmcTruckSheetLoving value, $Res Function(_BmcTruckSheetLoving) _then) = __$BmcTruckSheetLovingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response_Code') List<BmcTruckHeader>? responseCode,@JsonKey(name: 'Response_Trip') List<BmcTruckTrip>? responseTrip,@JsonKey(name: 'Response_DCS') List<BmcTruckDcs>? responseDcs,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class __$BmcTruckSheetLovingCopyWithImpl<$Res>
    implements _$BmcTruckSheetLovingCopyWith<$Res> {
  __$BmcTruckSheetLovingCopyWithImpl(this._self, this._then);

  final _BmcTruckSheetLoving _self;
  final $Res Function(_BmcTruckSheetLoving) _then;

/// Create a copy of BmcTruckSheetLoving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? responseCode = freezed,Object? responseTrip = freezed,Object? responseDcs = freezed,Object? result = freezed,Object? errorCode = freezed,}) {
  return _then(_BmcTruckSheetLoving(
responseCode: freezed == responseCode ? _self._responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as List<BmcTruckHeader>?,responseTrip: freezed == responseTrip ? _self._responseTrip : responseTrip // ignore: cast_nullable_to_non_nullable
as List<BmcTruckTrip>?,responseDcs: freezed == responseDcs ? _self._responseDcs : responseDcs // ignore: cast_nullable_to_non_nullable
as List<BmcTruckDcs>?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcTruckHeader {

@JsonKey(name: 'Arrive_Time') String? get arriveTime;@JsonKey(name: 'Dispatch_Time') String? get dispatchTime;@JsonKey(name: 'Truck_Sheet_SNo') String? get truckSheetSNo;@JsonKey(name: 'MCC_Code') String? get mccCode;@JsonKey(name: 'PK_ID') String? get pkId;@JsonKey(name: 'Last_BMC_Seal_No') String? get lastBmcSealNo;@JsonKey(name: 'Last_BMC') String? get lastBmc;@JsonKey(name: 'Partial_Dispatch') String? get partialDispatch;@JsonKey(name: 'Milk_Not_Picked') String? get milkNotPicked;@JsonKey(name: 'No_Cluster_DCS') String? get noClusterDcs;@JsonKey(name: 'Status') String? get status;@JsonKey(name: 'DriverName') String? get driverName;@JsonKey(name: 'Own_BMC_Qty') String? get ownBmcQty;@JsonKey(name: 'Own_BMC_FAT') String? get ownBmcFat;@JsonKey(name: 'Own_BMC_SNF') String? get ownBmcSnf;@JsonKey(name: 'Own_BMC_Loose_Sale_Qty') String? get ownBmcLooseSaleQty;@JsonKey(name: 'Own_BMC_Loose_Sale_FAT') String? get ownBmcLooseSaleFat;@JsonKey(name: 'Own_BMC_Loose_Sale_SNF') String? get ownBmcLooseSaleSnf;@JsonKey(name: 'Own_BMC_Qty_E') String? get ownBmcQtyE;@JsonKey(name: 'Own_BMC_FAT_E') String? get ownBmcFatE;@JsonKey(name: 'Own_BMC_SNF_E') String? get ownBmcSnfE;@JsonKey(name: 'Own_BMC_Loose_Sale_Qty_E') String? get ownBmcLooseSaleQtyE;@JsonKey(name: 'Own_BMC_Loose_Sale_FAT_E') String? get ownBmcLooseSaleFatE;@JsonKey(name: 'Own_BMC_Loose_Sale_SNF_E') String? get ownBmcLooseSaleSnfE;@JsonKey(name: 'Remarks') String? get remarks;@JsonKey(name: 'Result') String? get result;
/// Create a copy of BmcTruckHeader
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcTruckHeaderCopyWith<BmcTruckHeader> get copyWith => _$BmcTruckHeaderCopyWithImpl<BmcTruckHeader>(this as BmcTruckHeader, _$identity);

  /// Serializes this BmcTruckHeader to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcTruckHeader&&(identical(other.arriveTime, arriveTime) || other.arriveTime == arriveTime)&&(identical(other.dispatchTime, dispatchTime) || other.dispatchTime == dispatchTime)&&(identical(other.truckSheetSNo, truckSheetSNo) || other.truckSheetSNo == truckSheetSNo)&&(identical(other.mccCode, mccCode) || other.mccCode == mccCode)&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.lastBmcSealNo, lastBmcSealNo) || other.lastBmcSealNo == lastBmcSealNo)&&(identical(other.lastBmc, lastBmc) || other.lastBmc == lastBmc)&&(identical(other.partialDispatch, partialDispatch) || other.partialDispatch == partialDispatch)&&(identical(other.milkNotPicked, milkNotPicked) || other.milkNotPicked == milkNotPicked)&&(identical(other.noClusterDcs, noClusterDcs) || other.noClusterDcs == noClusterDcs)&&(identical(other.status, status) || other.status == status)&&(identical(other.driverName, driverName) || other.driverName == driverName)&&(identical(other.ownBmcQty, ownBmcQty) || other.ownBmcQty == ownBmcQty)&&(identical(other.ownBmcFat, ownBmcFat) || other.ownBmcFat == ownBmcFat)&&(identical(other.ownBmcSnf, ownBmcSnf) || other.ownBmcSnf == ownBmcSnf)&&(identical(other.ownBmcLooseSaleQty, ownBmcLooseSaleQty) || other.ownBmcLooseSaleQty == ownBmcLooseSaleQty)&&(identical(other.ownBmcLooseSaleFat, ownBmcLooseSaleFat) || other.ownBmcLooseSaleFat == ownBmcLooseSaleFat)&&(identical(other.ownBmcLooseSaleSnf, ownBmcLooseSaleSnf) || other.ownBmcLooseSaleSnf == ownBmcLooseSaleSnf)&&(identical(other.ownBmcQtyE, ownBmcQtyE) || other.ownBmcQtyE == ownBmcQtyE)&&(identical(other.ownBmcFatE, ownBmcFatE) || other.ownBmcFatE == ownBmcFatE)&&(identical(other.ownBmcSnfE, ownBmcSnfE) || other.ownBmcSnfE == ownBmcSnfE)&&(identical(other.ownBmcLooseSaleQtyE, ownBmcLooseSaleQtyE) || other.ownBmcLooseSaleQtyE == ownBmcLooseSaleQtyE)&&(identical(other.ownBmcLooseSaleFatE, ownBmcLooseSaleFatE) || other.ownBmcLooseSaleFatE == ownBmcLooseSaleFatE)&&(identical(other.ownBmcLooseSaleSnfE, ownBmcLooseSaleSnfE) || other.ownBmcLooseSaleSnfE == ownBmcLooseSaleSnfE)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,arriveTime,dispatchTime,truckSheetSNo,mccCode,pkId,lastBmcSealNo,lastBmc,partialDispatch,milkNotPicked,noClusterDcs,status,driverName,ownBmcQty,ownBmcFat,ownBmcSnf,ownBmcLooseSaleQty,ownBmcLooseSaleFat,ownBmcLooseSaleSnf,ownBmcQtyE,ownBmcFatE,ownBmcSnfE,ownBmcLooseSaleQtyE,ownBmcLooseSaleFatE,ownBmcLooseSaleSnfE,remarks,result]);

@override
String toString() {
  return 'BmcTruckHeader(arriveTime: $arriveTime, dispatchTime: $dispatchTime, truckSheetSNo: $truckSheetSNo, mccCode: $mccCode, pkId: $pkId, lastBmcSealNo: $lastBmcSealNo, lastBmc: $lastBmc, partialDispatch: $partialDispatch, milkNotPicked: $milkNotPicked, noClusterDcs: $noClusterDcs, status: $status, driverName: $driverName, ownBmcQty: $ownBmcQty, ownBmcFat: $ownBmcFat, ownBmcSnf: $ownBmcSnf, ownBmcLooseSaleQty: $ownBmcLooseSaleQty, ownBmcLooseSaleFat: $ownBmcLooseSaleFat, ownBmcLooseSaleSnf: $ownBmcLooseSaleSnf, ownBmcQtyE: $ownBmcQtyE, ownBmcFatE: $ownBmcFatE, ownBmcSnfE: $ownBmcSnfE, ownBmcLooseSaleQtyE: $ownBmcLooseSaleQtyE, ownBmcLooseSaleFatE: $ownBmcLooseSaleFatE, ownBmcLooseSaleSnfE: $ownBmcLooseSaleSnfE, remarks: $remarks, result: $result)';
}


}

/// @nodoc
abstract mixin class $BmcTruckHeaderCopyWith<$Res>  {
  factory $BmcTruckHeaderCopyWith(BmcTruckHeader value, $Res Function(BmcTruckHeader) _then) = _$BmcTruckHeaderCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Arrive_Time') String? arriveTime,@JsonKey(name: 'Dispatch_Time') String? dispatchTime,@JsonKey(name: 'Truck_Sheet_SNo') String? truckSheetSNo,@JsonKey(name: 'MCC_Code') String? mccCode,@JsonKey(name: 'PK_ID') String? pkId,@JsonKey(name: 'Last_BMC_Seal_No') String? lastBmcSealNo,@JsonKey(name: 'Last_BMC') String? lastBmc,@JsonKey(name: 'Partial_Dispatch') String? partialDispatch,@JsonKey(name: 'Milk_Not_Picked') String? milkNotPicked,@JsonKey(name: 'No_Cluster_DCS') String? noClusterDcs,@JsonKey(name: 'Status') String? status,@JsonKey(name: 'DriverName') String? driverName,@JsonKey(name: 'Own_BMC_Qty') String? ownBmcQty,@JsonKey(name: 'Own_BMC_FAT') String? ownBmcFat,@JsonKey(name: 'Own_BMC_SNF') String? ownBmcSnf,@JsonKey(name: 'Own_BMC_Loose_Sale_Qty') String? ownBmcLooseSaleQty,@JsonKey(name: 'Own_BMC_Loose_Sale_FAT') String? ownBmcLooseSaleFat,@JsonKey(name: 'Own_BMC_Loose_Sale_SNF') String? ownBmcLooseSaleSnf,@JsonKey(name: 'Own_BMC_Qty_E') String? ownBmcQtyE,@JsonKey(name: 'Own_BMC_FAT_E') String? ownBmcFatE,@JsonKey(name: 'Own_BMC_SNF_E') String? ownBmcSnfE,@JsonKey(name: 'Own_BMC_Loose_Sale_Qty_E') String? ownBmcLooseSaleQtyE,@JsonKey(name: 'Own_BMC_Loose_Sale_FAT_E') String? ownBmcLooseSaleFatE,@JsonKey(name: 'Own_BMC_Loose_Sale_SNF_E') String? ownBmcLooseSaleSnfE,@JsonKey(name: 'Remarks') String? remarks,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$BmcTruckHeaderCopyWithImpl<$Res>
    implements $BmcTruckHeaderCopyWith<$Res> {
  _$BmcTruckHeaderCopyWithImpl(this._self, this._then);

  final BmcTruckHeader _self;
  final $Res Function(BmcTruckHeader) _then;

/// Create a copy of BmcTruckHeader
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? arriveTime = freezed,Object? dispatchTime = freezed,Object? truckSheetSNo = freezed,Object? mccCode = freezed,Object? pkId = freezed,Object? lastBmcSealNo = freezed,Object? lastBmc = freezed,Object? partialDispatch = freezed,Object? milkNotPicked = freezed,Object? noClusterDcs = freezed,Object? status = freezed,Object? driverName = freezed,Object? ownBmcQty = freezed,Object? ownBmcFat = freezed,Object? ownBmcSnf = freezed,Object? ownBmcLooseSaleQty = freezed,Object? ownBmcLooseSaleFat = freezed,Object? ownBmcLooseSaleSnf = freezed,Object? ownBmcQtyE = freezed,Object? ownBmcFatE = freezed,Object? ownBmcSnfE = freezed,Object? ownBmcLooseSaleQtyE = freezed,Object? ownBmcLooseSaleFatE = freezed,Object? ownBmcLooseSaleSnfE = freezed,Object? remarks = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
arriveTime: freezed == arriveTime ? _self.arriveTime : arriveTime // ignore: cast_nullable_to_non_nullable
as String?,dispatchTime: freezed == dispatchTime ? _self.dispatchTime : dispatchTime // ignore: cast_nullable_to_non_nullable
as String?,truckSheetSNo: freezed == truckSheetSNo ? _self.truckSheetSNo : truckSheetSNo // ignore: cast_nullable_to_non_nullable
as String?,mccCode: freezed == mccCode ? _self.mccCode : mccCode // ignore: cast_nullable_to_non_nullable
as String?,pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as String?,lastBmcSealNo: freezed == lastBmcSealNo ? _self.lastBmcSealNo : lastBmcSealNo // ignore: cast_nullable_to_non_nullable
as String?,lastBmc: freezed == lastBmc ? _self.lastBmc : lastBmc // ignore: cast_nullable_to_non_nullable
as String?,partialDispatch: freezed == partialDispatch ? _self.partialDispatch : partialDispatch // ignore: cast_nullable_to_non_nullable
as String?,milkNotPicked: freezed == milkNotPicked ? _self.milkNotPicked : milkNotPicked // ignore: cast_nullable_to_non_nullable
as String?,noClusterDcs: freezed == noClusterDcs ? _self.noClusterDcs : noClusterDcs // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,driverName: freezed == driverName ? _self.driverName : driverName // ignore: cast_nullable_to_non_nullable
as String?,ownBmcQty: freezed == ownBmcQty ? _self.ownBmcQty : ownBmcQty // ignore: cast_nullable_to_non_nullable
as String?,ownBmcFat: freezed == ownBmcFat ? _self.ownBmcFat : ownBmcFat // ignore: cast_nullable_to_non_nullable
as String?,ownBmcSnf: freezed == ownBmcSnf ? _self.ownBmcSnf : ownBmcSnf // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleQty: freezed == ownBmcLooseSaleQty ? _self.ownBmcLooseSaleQty : ownBmcLooseSaleQty // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleFat: freezed == ownBmcLooseSaleFat ? _self.ownBmcLooseSaleFat : ownBmcLooseSaleFat // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleSnf: freezed == ownBmcLooseSaleSnf ? _self.ownBmcLooseSaleSnf : ownBmcLooseSaleSnf // ignore: cast_nullable_to_non_nullable
as String?,ownBmcQtyE: freezed == ownBmcQtyE ? _self.ownBmcQtyE : ownBmcQtyE // ignore: cast_nullable_to_non_nullable
as String?,ownBmcFatE: freezed == ownBmcFatE ? _self.ownBmcFatE : ownBmcFatE // ignore: cast_nullable_to_non_nullable
as String?,ownBmcSnfE: freezed == ownBmcSnfE ? _self.ownBmcSnfE : ownBmcSnfE // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleQtyE: freezed == ownBmcLooseSaleQtyE ? _self.ownBmcLooseSaleQtyE : ownBmcLooseSaleQtyE // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleFatE: freezed == ownBmcLooseSaleFatE ? _self.ownBmcLooseSaleFatE : ownBmcLooseSaleFatE // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleSnfE: freezed == ownBmcLooseSaleSnfE ? _self.ownBmcLooseSaleSnfE : ownBmcLooseSaleSnfE // ignore: cast_nullable_to_non_nullable
as String?,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcTruckHeader].
extension BmcTruckHeaderPatterns on BmcTruckHeader {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcTruckHeader value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcTruckHeader() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcTruckHeader value)  $default,){
final _that = this;
switch (_that) {
case _BmcTruckHeader():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcTruckHeader value)?  $default,){
final _that = this;
switch (_that) {
case _BmcTruckHeader() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Arrive_Time')  String? arriveTime, @JsonKey(name: 'Dispatch_Time')  String? dispatchTime, @JsonKey(name: 'Truck_Sheet_SNo')  String? truckSheetSNo, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'PK_ID')  String? pkId, @JsonKey(name: 'Last_BMC_Seal_No')  String? lastBmcSealNo, @JsonKey(name: 'Last_BMC')  String? lastBmc, @JsonKey(name: 'Partial_Dispatch')  String? partialDispatch, @JsonKey(name: 'Milk_Not_Picked')  String? milkNotPicked, @JsonKey(name: 'No_Cluster_DCS')  String? noClusterDcs, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'DriverName')  String? driverName, @JsonKey(name: 'Own_BMC_Qty')  String? ownBmcQty, @JsonKey(name: 'Own_BMC_FAT')  String? ownBmcFat, @JsonKey(name: 'Own_BMC_SNF')  String? ownBmcSnf, @JsonKey(name: 'Own_BMC_Loose_Sale_Qty')  String? ownBmcLooseSaleQty, @JsonKey(name: 'Own_BMC_Loose_Sale_FAT')  String? ownBmcLooseSaleFat, @JsonKey(name: 'Own_BMC_Loose_Sale_SNF')  String? ownBmcLooseSaleSnf, @JsonKey(name: 'Own_BMC_Qty_E')  String? ownBmcQtyE, @JsonKey(name: 'Own_BMC_FAT_E')  String? ownBmcFatE, @JsonKey(name: 'Own_BMC_SNF_E')  String? ownBmcSnfE, @JsonKey(name: 'Own_BMC_Loose_Sale_Qty_E')  String? ownBmcLooseSaleQtyE, @JsonKey(name: 'Own_BMC_Loose_Sale_FAT_E')  String? ownBmcLooseSaleFatE, @JsonKey(name: 'Own_BMC_Loose_Sale_SNF_E')  String? ownBmcLooseSaleSnfE, @JsonKey(name: 'Remarks')  String? remarks, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcTruckHeader() when $default != null:
return $default(_that.arriveTime,_that.dispatchTime,_that.truckSheetSNo,_that.mccCode,_that.pkId,_that.lastBmcSealNo,_that.lastBmc,_that.partialDispatch,_that.milkNotPicked,_that.noClusterDcs,_that.status,_that.driverName,_that.ownBmcQty,_that.ownBmcFat,_that.ownBmcSnf,_that.ownBmcLooseSaleQty,_that.ownBmcLooseSaleFat,_that.ownBmcLooseSaleSnf,_that.ownBmcQtyE,_that.ownBmcFatE,_that.ownBmcSnfE,_that.ownBmcLooseSaleQtyE,_that.ownBmcLooseSaleFatE,_that.ownBmcLooseSaleSnfE,_that.remarks,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Arrive_Time')  String? arriveTime, @JsonKey(name: 'Dispatch_Time')  String? dispatchTime, @JsonKey(name: 'Truck_Sheet_SNo')  String? truckSheetSNo, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'PK_ID')  String? pkId, @JsonKey(name: 'Last_BMC_Seal_No')  String? lastBmcSealNo, @JsonKey(name: 'Last_BMC')  String? lastBmc, @JsonKey(name: 'Partial_Dispatch')  String? partialDispatch, @JsonKey(name: 'Milk_Not_Picked')  String? milkNotPicked, @JsonKey(name: 'No_Cluster_DCS')  String? noClusterDcs, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'DriverName')  String? driverName, @JsonKey(name: 'Own_BMC_Qty')  String? ownBmcQty, @JsonKey(name: 'Own_BMC_FAT')  String? ownBmcFat, @JsonKey(name: 'Own_BMC_SNF')  String? ownBmcSnf, @JsonKey(name: 'Own_BMC_Loose_Sale_Qty')  String? ownBmcLooseSaleQty, @JsonKey(name: 'Own_BMC_Loose_Sale_FAT')  String? ownBmcLooseSaleFat, @JsonKey(name: 'Own_BMC_Loose_Sale_SNF')  String? ownBmcLooseSaleSnf, @JsonKey(name: 'Own_BMC_Qty_E')  String? ownBmcQtyE, @JsonKey(name: 'Own_BMC_FAT_E')  String? ownBmcFatE, @JsonKey(name: 'Own_BMC_SNF_E')  String? ownBmcSnfE, @JsonKey(name: 'Own_BMC_Loose_Sale_Qty_E')  String? ownBmcLooseSaleQtyE, @JsonKey(name: 'Own_BMC_Loose_Sale_FAT_E')  String? ownBmcLooseSaleFatE, @JsonKey(name: 'Own_BMC_Loose_Sale_SNF_E')  String? ownBmcLooseSaleSnfE, @JsonKey(name: 'Remarks')  String? remarks, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _BmcTruckHeader():
return $default(_that.arriveTime,_that.dispatchTime,_that.truckSheetSNo,_that.mccCode,_that.pkId,_that.lastBmcSealNo,_that.lastBmc,_that.partialDispatch,_that.milkNotPicked,_that.noClusterDcs,_that.status,_that.driverName,_that.ownBmcQty,_that.ownBmcFat,_that.ownBmcSnf,_that.ownBmcLooseSaleQty,_that.ownBmcLooseSaleFat,_that.ownBmcLooseSaleSnf,_that.ownBmcQtyE,_that.ownBmcFatE,_that.ownBmcSnfE,_that.ownBmcLooseSaleQtyE,_that.ownBmcLooseSaleFatE,_that.ownBmcLooseSaleSnfE,_that.remarks,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Arrive_Time')  String? arriveTime, @JsonKey(name: 'Dispatch_Time')  String? dispatchTime, @JsonKey(name: 'Truck_Sheet_SNo')  String? truckSheetSNo, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'PK_ID')  String? pkId, @JsonKey(name: 'Last_BMC_Seal_No')  String? lastBmcSealNo, @JsonKey(name: 'Last_BMC')  String? lastBmc, @JsonKey(name: 'Partial_Dispatch')  String? partialDispatch, @JsonKey(name: 'Milk_Not_Picked')  String? milkNotPicked, @JsonKey(name: 'No_Cluster_DCS')  String? noClusterDcs, @JsonKey(name: 'Status')  String? status, @JsonKey(name: 'DriverName')  String? driverName, @JsonKey(name: 'Own_BMC_Qty')  String? ownBmcQty, @JsonKey(name: 'Own_BMC_FAT')  String? ownBmcFat, @JsonKey(name: 'Own_BMC_SNF')  String? ownBmcSnf, @JsonKey(name: 'Own_BMC_Loose_Sale_Qty')  String? ownBmcLooseSaleQty, @JsonKey(name: 'Own_BMC_Loose_Sale_FAT')  String? ownBmcLooseSaleFat, @JsonKey(name: 'Own_BMC_Loose_Sale_SNF')  String? ownBmcLooseSaleSnf, @JsonKey(name: 'Own_BMC_Qty_E')  String? ownBmcQtyE, @JsonKey(name: 'Own_BMC_FAT_E')  String? ownBmcFatE, @JsonKey(name: 'Own_BMC_SNF_E')  String? ownBmcSnfE, @JsonKey(name: 'Own_BMC_Loose_Sale_Qty_E')  String? ownBmcLooseSaleQtyE, @JsonKey(name: 'Own_BMC_Loose_Sale_FAT_E')  String? ownBmcLooseSaleFatE, @JsonKey(name: 'Own_BMC_Loose_Sale_SNF_E')  String? ownBmcLooseSaleSnfE, @JsonKey(name: 'Remarks')  String? remarks, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _BmcTruckHeader() when $default != null:
return $default(_that.arriveTime,_that.dispatchTime,_that.truckSheetSNo,_that.mccCode,_that.pkId,_that.lastBmcSealNo,_that.lastBmc,_that.partialDispatch,_that.milkNotPicked,_that.noClusterDcs,_that.status,_that.driverName,_that.ownBmcQty,_that.ownBmcFat,_that.ownBmcSnf,_that.ownBmcLooseSaleQty,_that.ownBmcLooseSaleFat,_that.ownBmcLooseSaleSnf,_that.ownBmcQtyE,_that.ownBmcFatE,_that.ownBmcSnfE,_that.ownBmcLooseSaleQtyE,_that.ownBmcLooseSaleFatE,_that.ownBmcLooseSaleSnfE,_that.remarks,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcTruckHeader implements BmcTruckHeader {
  const _BmcTruckHeader({@JsonKey(name: 'Arrive_Time') this.arriveTime, @JsonKey(name: 'Dispatch_Time') this.dispatchTime, @JsonKey(name: 'Truck_Sheet_SNo') this.truckSheetSNo, @JsonKey(name: 'MCC_Code') this.mccCode, @JsonKey(name: 'PK_ID') this.pkId, @JsonKey(name: 'Last_BMC_Seal_No') this.lastBmcSealNo, @JsonKey(name: 'Last_BMC') this.lastBmc, @JsonKey(name: 'Partial_Dispatch') this.partialDispatch, @JsonKey(name: 'Milk_Not_Picked') this.milkNotPicked, @JsonKey(name: 'No_Cluster_DCS') this.noClusterDcs, @JsonKey(name: 'Status') this.status, @JsonKey(name: 'DriverName') this.driverName, @JsonKey(name: 'Own_BMC_Qty') this.ownBmcQty, @JsonKey(name: 'Own_BMC_FAT') this.ownBmcFat, @JsonKey(name: 'Own_BMC_SNF') this.ownBmcSnf, @JsonKey(name: 'Own_BMC_Loose_Sale_Qty') this.ownBmcLooseSaleQty, @JsonKey(name: 'Own_BMC_Loose_Sale_FAT') this.ownBmcLooseSaleFat, @JsonKey(name: 'Own_BMC_Loose_Sale_SNF') this.ownBmcLooseSaleSnf, @JsonKey(name: 'Own_BMC_Qty_E') this.ownBmcQtyE, @JsonKey(name: 'Own_BMC_FAT_E') this.ownBmcFatE, @JsonKey(name: 'Own_BMC_SNF_E') this.ownBmcSnfE, @JsonKey(name: 'Own_BMC_Loose_Sale_Qty_E') this.ownBmcLooseSaleQtyE, @JsonKey(name: 'Own_BMC_Loose_Sale_FAT_E') this.ownBmcLooseSaleFatE, @JsonKey(name: 'Own_BMC_Loose_Sale_SNF_E') this.ownBmcLooseSaleSnfE, @JsonKey(name: 'Remarks') this.remarks, @JsonKey(name: 'Result') this.result});
  factory _BmcTruckHeader.fromJson(Map<String, dynamic> json) => _$BmcTruckHeaderFromJson(json);

@override@JsonKey(name: 'Arrive_Time') final  String? arriveTime;
@override@JsonKey(name: 'Dispatch_Time') final  String? dispatchTime;
@override@JsonKey(name: 'Truck_Sheet_SNo') final  String? truckSheetSNo;
@override@JsonKey(name: 'MCC_Code') final  String? mccCode;
@override@JsonKey(name: 'PK_ID') final  String? pkId;
@override@JsonKey(name: 'Last_BMC_Seal_No') final  String? lastBmcSealNo;
@override@JsonKey(name: 'Last_BMC') final  String? lastBmc;
@override@JsonKey(name: 'Partial_Dispatch') final  String? partialDispatch;
@override@JsonKey(name: 'Milk_Not_Picked') final  String? milkNotPicked;
@override@JsonKey(name: 'No_Cluster_DCS') final  String? noClusterDcs;
@override@JsonKey(name: 'Status') final  String? status;
@override@JsonKey(name: 'DriverName') final  String? driverName;
@override@JsonKey(name: 'Own_BMC_Qty') final  String? ownBmcQty;
@override@JsonKey(name: 'Own_BMC_FAT') final  String? ownBmcFat;
@override@JsonKey(name: 'Own_BMC_SNF') final  String? ownBmcSnf;
@override@JsonKey(name: 'Own_BMC_Loose_Sale_Qty') final  String? ownBmcLooseSaleQty;
@override@JsonKey(name: 'Own_BMC_Loose_Sale_FAT') final  String? ownBmcLooseSaleFat;
@override@JsonKey(name: 'Own_BMC_Loose_Sale_SNF') final  String? ownBmcLooseSaleSnf;
@override@JsonKey(name: 'Own_BMC_Qty_E') final  String? ownBmcQtyE;
@override@JsonKey(name: 'Own_BMC_FAT_E') final  String? ownBmcFatE;
@override@JsonKey(name: 'Own_BMC_SNF_E') final  String? ownBmcSnfE;
@override@JsonKey(name: 'Own_BMC_Loose_Sale_Qty_E') final  String? ownBmcLooseSaleQtyE;
@override@JsonKey(name: 'Own_BMC_Loose_Sale_FAT_E') final  String? ownBmcLooseSaleFatE;
@override@JsonKey(name: 'Own_BMC_Loose_Sale_SNF_E') final  String? ownBmcLooseSaleSnfE;
@override@JsonKey(name: 'Remarks') final  String? remarks;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of BmcTruckHeader
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcTruckHeaderCopyWith<_BmcTruckHeader> get copyWith => __$BmcTruckHeaderCopyWithImpl<_BmcTruckHeader>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcTruckHeaderToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcTruckHeader&&(identical(other.arriveTime, arriveTime) || other.arriveTime == arriveTime)&&(identical(other.dispatchTime, dispatchTime) || other.dispatchTime == dispatchTime)&&(identical(other.truckSheetSNo, truckSheetSNo) || other.truckSheetSNo == truckSheetSNo)&&(identical(other.mccCode, mccCode) || other.mccCode == mccCode)&&(identical(other.pkId, pkId) || other.pkId == pkId)&&(identical(other.lastBmcSealNo, lastBmcSealNo) || other.lastBmcSealNo == lastBmcSealNo)&&(identical(other.lastBmc, lastBmc) || other.lastBmc == lastBmc)&&(identical(other.partialDispatch, partialDispatch) || other.partialDispatch == partialDispatch)&&(identical(other.milkNotPicked, milkNotPicked) || other.milkNotPicked == milkNotPicked)&&(identical(other.noClusterDcs, noClusterDcs) || other.noClusterDcs == noClusterDcs)&&(identical(other.status, status) || other.status == status)&&(identical(other.driverName, driverName) || other.driverName == driverName)&&(identical(other.ownBmcQty, ownBmcQty) || other.ownBmcQty == ownBmcQty)&&(identical(other.ownBmcFat, ownBmcFat) || other.ownBmcFat == ownBmcFat)&&(identical(other.ownBmcSnf, ownBmcSnf) || other.ownBmcSnf == ownBmcSnf)&&(identical(other.ownBmcLooseSaleQty, ownBmcLooseSaleQty) || other.ownBmcLooseSaleQty == ownBmcLooseSaleQty)&&(identical(other.ownBmcLooseSaleFat, ownBmcLooseSaleFat) || other.ownBmcLooseSaleFat == ownBmcLooseSaleFat)&&(identical(other.ownBmcLooseSaleSnf, ownBmcLooseSaleSnf) || other.ownBmcLooseSaleSnf == ownBmcLooseSaleSnf)&&(identical(other.ownBmcQtyE, ownBmcQtyE) || other.ownBmcQtyE == ownBmcQtyE)&&(identical(other.ownBmcFatE, ownBmcFatE) || other.ownBmcFatE == ownBmcFatE)&&(identical(other.ownBmcSnfE, ownBmcSnfE) || other.ownBmcSnfE == ownBmcSnfE)&&(identical(other.ownBmcLooseSaleQtyE, ownBmcLooseSaleQtyE) || other.ownBmcLooseSaleQtyE == ownBmcLooseSaleQtyE)&&(identical(other.ownBmcLooseSaleFatE, ownBmcLooseSaleFatE) || other.ownBmcLooseSaleFatE == ownBmcLooseSaleFatE)&&(identical(other.ownBmcLooseSaleSnfE, ownBmcLooseSaleSnfE) || other.ownBmcLooseSaleSnfE == ownBmcLooseSaleSnfE)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,arriveTime,dispatchTime,truckSheetSNo,mccCode,pkId,lastBmcSealNo,lastBmc,partialDispatch,milkNotPicked,noClusterDcs,status,driverName,ownBmcQty,ownBmcFat,ownBmcSnf,ownBmcLooseSaleQty,ownBmcLooseSaleFat,ownBmcLooseSaleSnf,ownBmcQtyE,ownBmcFatE,ownBmcSnfE,ownBmcLooseSaleQtyE,ownBmcLooseSaleFatE,ownBmcLooseSaleSnfE,remarks,result]);

@override
String toString() {
  return 'BmcTruckHeader(arriveTime: $arriveTime, dispatchTime: $dispatchTime, truckSheetSNo: $truckSheetSNo, mccCode: $mccCode, pkId: $pkId, lastBmcSealNo: $lastBmcSealNo, lastBmc: $lastBmc, partialDispatch: $partialDispatch, milkNotPicked: $milkNotPicked, noClusterDcs: $noClusterDcs, status: $status, driverName: $driverName, ownBmcQty: $ownBmcQty, ownBmcFat: $ownBmcFat, ownBmcSnf: $ownBmcSnf, ownBmcLooseSaleQty: $ownBmcLooseSaleQty, ownBmcLooseSaleFat: $ownBmcLooseSaleFat, ownBmcLooseSaleSnf: $ownBmcLooseSaleSnf, ownBmcQtyE: $ownBmcQtyE, ownBmcFatE: $ownBmcFatE, ownBmcSnfE: $ownBmcSnfE, ownBmcLooseSaleQtyE: $ownBmcLooseSaleQtyE, ownBmcLooseSaleFatE: $ownBmcLooseSaleFatE, ownBmcLooseSaleSnfE: $ownBmcLooseSaleSnfE, remarks: $remarks, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BmcTruckHeaderCopyWith<$Res> implements $BmcTruckHeaderCopyWith<$Res> {
  factory _$BmcTruckHeaderCopyWith(_BmcTruckHeader value, $Res Function(_BmcTruckHeader) _then) = __$BmcTruckHeaderCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Arrive_Time') String? arriveTime,@JsonKey(name: 'Dispatch_Time') String? dispatchTime,@JsonKey(name: 'Truck_Sheet_SNo') String? truckSheetSNo,@JsonKey(name: 'MCC_Code') String? mccCode,@JsonKey(name: 'PK_ID') String? pkId,@JsonKey(name: 'Last_BMC_Seal_No') String? lastBmcSealNo,@JsonKey(name: 'Last_BMC') String? lastBmc,@JsonKey(name: 'Partial_Dispatch') String? partialDispatch,@JsonKey(name: 'Milk_Not_Picked') String? milkNotPicked,@JsonKey(name: 'No_Cluster_DCS') String? noClusterDcs,@JsonKey(name: 'Status') String? status,@JsonKey(name: 'DriverName') String? driverName,@JsonKey(name: 'Own_BMC_Qty') String? ownBmcQty,@JsonKey(name: 'Own_BMC_FAT') String? ownBmcFat,@JsonKey(name: 'Own_BMC_SNF') String? ownBmcSnf,@JsonKey(name: 'Own_BMC_Loose_Sale_Qty') String? ownBmcLooseSaleQty,@JsonKey(name: 'Own_BMC_Loose_Sale_FAT') String? ownBmcLooseSaleFat,@JsonKey(name: 'Own_BMC_Loose_Sale_SNF') String? ownBmcLooseSaleSnf,@JsonKey(name: 'Own_BMC_Qty_E') String? ownBmcQtyE,@JsonKey(name: 'Own_BMC_FAT_E') String? ownBmcFatE,@JsonKey(name: 'Own_BMC_SNF_E') String? ownBmcSnfE,@JsonKey(name: 'Own_BMC_Loose_Sale_Qty_E') String? ownBmcLooseSaleQtyE,@JsonKey(name: 'Own_BMC_Loose_Sale_FAT_E') String? ownBmcLooseSaleFatE,@JsonKey(name: 'Own_BMC_Loose_Sale_SNF_E') String? ownBmcLooseSaleSnfE,@JsonKey(name: 'Remarks') String? remarks,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$BmcTruckHeaderCopyWithImpl<$Res>
    implements _$BmcTruckHeaderCopyWith<$Res> {
  __$BmcTruckHeaderCopyWithImpl(this._self, this._then);

  final _BmcTruckHeader _self;
  final $Res Function(_BmcTruckHeader) _then;

/// Create a copy of BmcTruckHeader
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? arriveTime = freezed,Object? dispatchTime = freezed,Object? truckSheetSNo = freezed,Object? mccCode = freezed,Object? pkId = freezed,Object? lastBmcSealNo = freezed,Object? lastBmc = freezed,Object? partialDispatch = freezed,Object? milkNotPicked = freezed,Object? noClusterDcs = freezed,Object? status = freezed,Object? driverName = freezed,Object? ownBmcQty = freezed,Object? ownBmcFat = freezed,Object? ownBmcSnf = freezed,Object? ownBmcLooseSaleQty = freezed,Object? ownBmcLooseSaleFat = freezed,Object? ownBmcLooseSaleSnf = freezed,Object? ownBmcQtyE = freezed,Object? ownBmcFatE = freezed,Object? ownBmcSnfE = freezed,Object? ownBmcLooseSaleQtyE = freezed,Object? ownBmcLooseSaleFatE = freezed,Object? ownBmcLooseSaleSnfE = freezed,Object? remarks = freezed,Object? result = freezed,}) {
  return _then(_BmcTruckHeader(
arriveTime: freezed == arriveTime ? _self.arriveTime : arriveTime // ignore: cast_nullable_to_non_nullable
as String?,dispatchTime: freezed == dispatchTime ? _self.dispatchTime : dispatchTime // ignore: cast_nullable_to_non_nullable
as String?,truckSheetSNo: freezed == truckSheetSNo ? _self.truckSheetSNo : truckSheetSNo // ignore: cast_nullable_to_non_nullable
as String?,mccCode: freezed == mccCode ? _self.mccCode : mccCode // ignore: cast_nullable_to_non_nullable
as String?,pkId: freezed == pkId ? _self.pkId : pkId // ignore: cast_nullable_to_non_nullable
as String?,lastBmcSealNo: freezed == lastBmcSealNo ? _self.lastBmcSealNo : lastBmcSealNo // ignore: cast_nullable_to_non_nullable
as String?,lastBmc: freezed == lastBmc ? _self.lastBmc : lastBmc // ignore: cast_nullable_to_non_nullable
as String?,partialDispatch: freezed == partialDispatch ? _self.partialDispatch : partialDispatch // ignore: cast_nullable_to_non_nullable
as String?,milkNotPicked: freezed == milkNotPicked ? _self.milkNotPicked : milkNotPicked // ignore: cast_nullable_to_non_nullable
as String?,noClusterDcs: freezed == noClusterDcs ? _self.noClusterDcs : noClusterDcs // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,driverName: freezed == driverName ? _self.driverName : driverName // ignore: cast_nullable_to_non_nullable
as String?,ownBmcQty: freezed == ownBmcQty ? _self.ownBmcQty : ownBmcQty // ignore: cast_nullable_to_non_nullable
as String?,ownBmcFat: freezed == ownBmcFat ? _self.ownBmcFat : ownBmcFat // ignore: cast_nullable_to_non_nullable
as String?,ownBmcSnf: freezed == ownBmcSnf ? _self.ownBmcSnf : ownBmcSnf // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleQty: freezed == ownBmcLooseSaleQty ? _self.ownBmcLooseSaleQty : ownBmcLooseSaleQty // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleFat: freezed == ownBmcLooseSaleFat ? _self.ownBmcLooseSaleFat : ownBmcLooseSaleFat // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleSnf: freezed == ownBmcLooseSaleSnf ? _self.ownBmcLooseSaleSnf : ownBmcLooseSaleSnf // ignore: cast_nullable_to_non_nullable
as String?,ownBmcQtyE: freezed == ownBmcQtyE ? _self.ownBmcQtyE : ownBmcQtyE // ignore: cast_nullable_to_non_nullable
as String?,ownBmcFatE: freezed == ownBmcFatE ? _self.ownBmcFatE : ownBmcFatE // ignore: cast_nullable_to_non_nullable
as String?,ownBmcSnfE: freezed == ownBmcSnfE ? _self.ownBmcSnfE : ownBmcSnfE // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleQtyE: freezed == ownBmcLooseSaleQtyE ? _self.ownBmcLooseSaleQtyE : ownBmcLooseSaleQtyE // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleFatE: freezed == ownBmcLooseSaleFatE ? _self.ownBmcLooseSaleFatE : ownBmcLooseSaleFatE // ignore: cast_nullable_to_non_nullable
as String?,ownBmcLooseSaleSnfE: freezed == ownBmcLooseSaleSnfE ? _self.ownBmcLooseSaleSnfE : ownBmcLooseSaleSnfE // ignore: cast_nullable_to_non_nullable
as String?,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcTruckTrip {

@JsonKey(name: 'Vehicle_No') String? get vehicleNo;@JsonKey(name: 'Route_Code') String? get routeCode;@JsonKey(name: 'Sample_No') String? get sampleNo;@JsonKey(name: 'SampleReceiveNo') String? get sampleReceiveNo;@JsonKey(name: 'Temp') String? get temp;@JsonKey(name: 'Trip_No') String? get tripNo;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'FAT') String? get fat;@JsonKey(name: 'SNF') String? get snf;@JsonKey(name: 'Gaze_Reading') String? get gazeReading;@JsonKey(name: 'Gaze_Reading_Code') String? get gazeReadingCode;@JsonKey(name: 'Silo_Capacity') String? get siloCapacity;@JsonKey(name: 'Result') String? get result;
/// Create a copy of BmcTruckTrip
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcTruckTripCopyWith<BmcTruckTrip> get copyWith => _$BmcTruckTripCopyWithImpl<BmcTruckTrip>(this as BmcTruckTrip, _$identity);

  /// Serializes this BmcTruckTrip to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcTruckTrip&&(identical(other.vehicleNo, vehicleNo) || other.vehicleNo == vehicleNo)&&(identical(other.routeCode, routeCode) || other.routeCode == routeCode)&&(identical(other.sampleNo, sampleNo) || other.sampleNo == sampleNo)&&(identical(other.sampleReceiveNo, sampleReceiveNo) || other.sampleReceiveNo == sampleReceiveNo)&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.tripNo, tripNo) || other.tripNo == tripNo)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.gazeReading, gazeReading) || other.gazeReading == gazeReading)&&(identical(other.gazeReadingCode, gazeReadingCode) || other.gazeReadingCode == gazeReadingCode)&&(identical(other.siloCapacity, siloCapacity) || other.siloCapacity == siloCapacity)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vehicleNo,routeCode,sampleNo,sampleReceiveNo,temp,tripNo,qty,fat,snf,gazeReading,gazeReadingCode,siloCapacity,result);

@override
String toString() {
  return 'BmcTruckTrip(vehicleNo: $vehicleNo, routeCode: $routeCode, sampleNo: $sampleNo, sampleReceiveNo: $sampleReceiveNo, temp: $temp, tripNo: $tripNo, qty: $qty, fat: $fat, snf: $snf, gazeReading: $gazeReading, gazeReadingCode: $gazeReadingCode, siloCapacity: $siloCapacity, result: $result)';
}


}

/// @nodoc
abstract mixin class $BmcTruckTripCopyWith<$Res>  {
  factory $BmcTruckTripCopyWith(BmcTruckTrip value, $Res Function(BmcTruckTrip) _then) = _$BmcTruckTripCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Vehicle_No') String? vehicleNo,@JsonKey(name: 'Route_Code') String? routeCode,@JsonKey(name: 'Sample_No') String? sampleNo,@JsonKey(name: 'SampleReceiveNo') String? sampleReceiveNo,@JsonKey(name: 'Temp') String? temp,@JsonKey(name: 'Trip_No') String? tripNo,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'Gaze_Reading') String? gazeReading,@JsonKey(name: 'Gaze_Reading_Code') String? gazeReadingCode,@JsonKey(name: 'Silo_Capacity') String? siloCapacity,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$BmcTruckTripCopyWithImpl<$Res>
    implements $BmcTruckTripCopyWith<$Res> {
  _$BmcTruckTripCopyWithImpl(this._self, this._then);

  final BmcTruckTrip _self;
  final $Res Function(BmcTruckTrip) _then;

/// Create a copy of BmcTruckTrip
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vehicleNo = freezed,Object? routeCode = freezed,Object? sampleNo = freezed,Object? sampleReceiveNo = freezed,Object? temp = freezed,Object? tripNo = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? gazeReading = freezed,Object? gazeReadingCode = freezed,Object? siloCapacity = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
vehicleNo: freezed == vehicleNo ? _self.vehicleNo : vehicleNo // ignore: cast_nullable_to_non_nullable
as String?,routeCode: freezed == routeCode ? _self.routeCode : routeCode // ignore: cast_nullable_to_non_nullable
as String?,sampleNo: freezed == sampleNo ? _self.sampleNo : sampleNo // ignore: cast_nullable_to_non_nullable
as String?,sampleReceiveNo: freezed == sampleReceiveNo ? _self.sampleReceiveNo : sampleReceiveNo // ignore: cast_nullable_to_non_nullable
as String?,temp: freezed == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as String?,tripNo: freezed == tripNo ? _self.tripNo : tripNo // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,gazeReading: freezed == gazeReading ? _self.gazeReading : gazeReading // ignore: cast_nullable_to_non_nullable
as String?,gazeReadingCode: freezed == gazeReadingCode ? _self.gazeReadingCode : gazeReadingCode // ignore: cast_nullable_to_non_nullable
as String?,siloCapacity: freezed == siloCapacity ? _self.siloCapacity : siloCapacity // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcTruckTrip].
extension BmcTruckTripPatterns on BmcTruckTrip {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcTruckTrip value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcTruckTrip() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcTruckTrip value)  $default,){
final _that = this;
switch (_that) {
case _BmcTruckTrip():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcTruckTrip value)?  $default,){
final _that = this;
switch (_that) {
case _BmcTruckTrip() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Vehicle_No')  String? vehicleNo, @JsonKey(name: 'Route_Code')  String? routeCode, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'SampleReceiveNo')  String? sampleReceiveNo, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Gaze_Reading')  String? gazeReading, @JsonKey(name: 'Gaze_Reading_Code')  String? gazeReadingCode, @JsonKey(name: 'Silo_Capacity')  String? siloCapacity, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcTruckTrip() when $default != null:
return $default(_that.vehicleNo,_that.routeCode,_that.sampleNo,_that.sampleReceiveNo,_that.temp,_that.tripNo,_that.qty,_that.fat,_that.snf,_that.gazeReading,_that.gazeReadingCode,_that.siloCapacity,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Vehicle_No')  String? vehicleNo, @JsonKey(name: 'Route_Code')  String? routeCode, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'SampleReceiveNo')  String? sampleReceiveNo, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Gaze_Reading')  String? gazeReading, @JsonKey(name: 'Gaze_Reading_Code')  String? gazeReadingCode, @JsonKey(name: 'Silo_Capacity')  String? siloCapacity, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _BmcTruckTrip():
return $default(_that.vehicleNo,_that.routeCode,_that.sampleNo,_that.sampleReceiveNo,_that.temp,_that.tripNo,_that.qty,_that.fat,_that.snf,_that.gazeReading,_that.gazeReadingCode,_that.siloCapacity,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Vehicle_No')  String? vehicleNo, @JsonKey(name: 'Route_Code')  String? routeCode, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'SampleReceiveNo')  String? sampleReceiveNo, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'Gaze_Reading')  String? gazeReading, @JsonKey(name: 'Gaze_Reading_Code')  String? gazeReadingCode, @JsonKey(name: 'Silo_Capacity')  String? siloCapacity, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _BmcTruckTrip() when $default != null:
return $default(_that.vehicleNo,_that.routeCode,_that.sampleNo,_that.sampleReceiveNo,_that.temp,_that.tripNo,_that.qty,_that.fat,_that.snf,_that.gazeReading,_that.gazeReadingCode,_that.siloCapacity,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcTruckTrip implements BmcTruckTrip {
  const _BmcTruckTrip({@JsonKey(name: 'Vehicle_No') this.vehicleNo, @JsonKey(name: 'Route_Code') this.routeCode, @JsonKey(name: 'Sample_No') this.sampleNo, @JsonKey(name: 'SampleReceiveNo') this.sampleReceiveNo, @JsonKey(name: 'Temp') this.temp, @JsonKey(name: 'Trip_No') this.tripNo, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'FAT') this.fat, @JsonKey(name: 'SNF') this.snf, @JsonKey(name: 'Gaze_Reading') this.gazeReading, @JsonKey(name: 'Gaze_Reading_Code') this.gazeReadingCode, @JsonKey(name: 'Silo_Capacity') this.siloCapacity, @JsonKey(name: 'Result') this.result});
  factory _BmcTruckTrip.fromJson(Map<String, dynamic> json) => _$BmcTruckTripFromJson(json);

@override@JsonKey(name: 'Vehicle_No') final  String? vehicleNo;
@override@JsonKey(name: 'Route_Code') final  String? routeCode;
@override@JsonKey(name: 'Sample_No') final  String? sampleNo;
@override@JsonKey(name: 'SampleReceiveNo') final  String? sampleReceiveNo;
@override@JsonKey(name: 'Temp') final  String? temp;
@override@JsonKey(name: 'Trip_No') final  String? tripNo;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'FAT') final  String? fat;
@override@JsonKey(name: 'SNF') final  String? snf;
@override@JsonKey(name: 'Gaze_Reading') final  String? gazeReading;
@override@JsonKey(name: 'Gaze_Reading_Code') final  String? gazeReadingCode;
@override@JsonKey(name: 'Silo_Capacity') final  String? siloCapacity;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of BmcTruckTrip
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcTruckTripCopyWith<_BmcTruckTrip> get copyWith => __$BmcTruckTripCopyWithImpl<_BmcTruckTrip>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcTruckTripToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcTruckTrip&&(identical(other.vehicleNo, vehicleNo) || other.vehicleNo == vehicleNo)&&(identical(other.routeCode, routeCode) || other.routeCode == routeCode)&&(identical(other.sampleNo, sampleNo) || other.sampleNo == sampleNo)&&(identical(other.sampleReceiveNo, sampleReceiveNo) || other.sampleReceiveNo == sampleReceiveNo)&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.tripNo, tripNo) || other.tripNo == tripNo)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.gazeReading, gazeReading) || other.gazeReading == gazeReading)&&(identical(other.gazeReadingCode, gazeReadingCode) || other.gazeReadingCode == gazeReadingCode)&&(identical(other.siloCapacity, siloCapacity) || other.siloCapacity == siloCapacity)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vehicleNo,routeCode,sampleNo,sampleReceiveNo,temp,tripNo,qty,fat,snf,gazeReading,gazeReadingCode,siloCapacity,result);

@override
String toString() {
  return 'BmcTruckTrip(vehicleNo: $vehicleNo, routeCode: $routeCode, sampleNo: $sampleNo, sampleReceiveNo: $sampleReceiveNo, temp: $temp, tripNo: $tripNo, qty: $qty, fat: $fat, snf: $snf, gazeReading: $gazeReading, gazeReadingCode: $gazeReadingCode, siloCapacity: $siloCapacity, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BmcTruckTripCopyWith<$Res> implements $BmcTruckTripCopyWith<$Res> {
  factory _$BmcTruckTripCopyWith(_BmcTruckTrip value, $Res Function(_BmcTruckTrip) _then) = __$BmcTruckTripCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Vehicle_No') String? vehicleNo,@JsonKey(name: 'Route_Code') String? routeCode,@JsonKey(name: 'Sample_No') String? sampleNo,@JsonKey(name: 'SampleReceiveNo') String? sampleReceiveNo,@JsonKey(name: 'Temp') String? temp,@JsonKey(name: 'Trip_No') String? tripNo,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'Gaze_Reading') String? gazeReading,@JsonKey(name: 'Gaze_Reading_Code') String? gazeReadingCode,@JsonKey(name: 'Silo_Capacity') String? siloCapacity,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$BmcTruckTripCopyWithImpl<$Res>
    implements _$BmcTruckTripCopyWith<$Res> {
  __$BmcTruckTripCopyWithImpl(this._self, this._then);

  final _BmcTruckTrip _self;
  final $Res Function(_BmcTruckTrip) _then;

/// Create a copy of BmcTruckTrip
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vehicleNo = freezed,Object? routeCode = freezed,Object? sampleNo = freezed,Object? sampleReceiveNo = freezed,Object? temp = freezed,Object? tripNo = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? gazeReading = freezed,Object? gazeReadingCode = freezed,Object? siloCapacity = freezed,Object? result = freezed,}) {
  return _then(_BmcTruckTrip(
vehicleNo: freezed == vehicleNo ? _self.vehicleNo : vehicleNo // ignore: cast_nullable_to_non_nullable
as String?,routeCode: freezed == routeCode ? _self.routeCode : routeCode // ignore: cast_nullable_to_non_nullable
as String?,sampleNo: freezed == sampleNo ? _self.sampleNo : sampleNo // ignore: cast_nullable_to_non_nullable
as String?,sampleReceiveNo: freezed == sampleReceiveNo ? _self.sampleReceiveNo : sampleReceiveNo // ignore: cast_nullable_to_non_nullable
as String?,temp: freezed == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as String?,tripNo: freezed == tripNo ? _self.tripNo : tripNo // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,gazeReading: freezed == gazeReading ? _self.gazeReading : gazeReading // ignore: cast_nullable_to_non_nullable
as String?,gazeReadingCode: freezed == gazeReadingCode ? _self.gazeReadingCode : gazeReadingCode // ignore: cast_nullable_to_non_nullable
as String?,siloCapacity: freezed == siloCapacity ? _self.siloCapacity : siloCapacity // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BmcTruckDcs {

@JsonKey(name: 'VLC_Code') String? get vlcCode;@JsonKey(name: 'VLC_Code_VLC_Uploader') String? get vlcCodeUploader;@JsonKey(name: 'VLC_Name') String? get vlcName;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'FAT') String? get fat;@JsonKey(name: 'SNF') String? get snf;@JsonKey(name: 'IShift') String? get shift;@JsonKey(name: 'Against_DCS_Mobile_PK_ID') String? get againstDcsMobilePkId;@JsonKey(name: 'Result') String? get result;
/// Create a copy of BmcTruckDcs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BmcTruckDcsCopyWith<BmcTruckDcs> get copyWith => _$BmcTruckDcsCopyWithImpl<BmcTruckDcs>(this as BmcTruckDcs, _$identity);

  /// Serializes this BmcTruckDcs to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BmcTruckDcs&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.againstDcsMobilePkId, againstDcsMobilePkId) || other.againstDcsMobilePkId == againstDcsMobilePkId)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vlcCode,vlcCodeUploader,vlcName,qty,fat,snf,shift,againstDcsMobilePkId,result);

@override
String toString() {
  return 'BmcTruckDcs(vlcCode: $vlcCode, vlcCodeUploader: $vlcCodeUploader, vlcName: $vlcName, qty: $qty, fat: $fat, snf: $snf, shift: $shift, againstDcsMobilePkId: $againstDcsMobilePkId, result: $result)';
}


}

/// @nodoc
abstract mixin class $BmcTruckDcsCopyWith<$Res>  {
  factory $BmcTruckDcsCopyWith(BmcTruckDcs value, $Res Function(BmcTruckDcs) _then) = _$BmcTruckDcsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'IShift') String? shift,@JsonKey(name: 'Against_DCS_Mobile_PK_ID') String? againstDcsMobilePkId,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$BmcTruckDcsCopyWithImpl<$Res>
    implements $BmcTruckDcsCopyWith<$Res> {
  _$BmcTruckDcsCopyWithImpl(this._self, this._then);

  final BmcTruckDcs _self;
  final $Res Function(BmcTruckDcs) _then;

/// Create a copy of BmcTruckDcs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vlcCode = freezed,Object? vlcCodeUploader = freezed,Object? vlcName = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? shift = freezed,Object? againstDcsMobilePkId = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,againstDcsMobilePkId: freezed == againstDcsMobilePkId ? _self.againstDcsMobilePkId : againstDcsMobilePkId // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BmcTruckDcs].
extension BmcTruckDcsPatterns on BmcTruckDcs {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BmcTruckDcs value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BmcTruckDcs() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BmcTruckDcs value)  $default,){
final _that = this;
switch (_that) {
case _BmcTruckDcs():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BmcTruckDcs value)?  $default,){
final _that = this;
switch (_that) {
case _BmcTruckDcs() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'IShift')  String? shift, @JsonKey(name: 'Against_DCS_Mobile_PK_ID')  String? againstDcsMobilePkId, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BmcTruckDcs() when $default != null:
return $default(_that.vlcCode,_that.vlcCodeUploader,_that.vlcName,_that.qty,_that.fat,_that.snf,_that.shift,_that.againstDcsMobilePkId,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'IShift')  String? shift, @JsonKey(name: 'Against_DCS_Mobile_PK_ID')  String? againstDcsMobilePkId, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _BmcTruckDcs():
return $default(_that.vlcCode,_that.vlcCodeUploader,_that.vlcName,_that.qty,_that.fat,_that.snf,_that.shift,_that.againstDcsMobilePkId,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'VLC_Code')  String? vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader')  String? vlcCodeUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'FAT')  String? fat, @JsonKey(name: 'SNF')  String? snf, @JsonKey(name: 'IShift')  String? shift, @JsonKey(name: 'Against_DCS_Mobile_PK_ID')  String? againstDcsMobilePkId, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _BmcTruckDcs() when $default != null:
return $default(_that.vlcCode,_that.vlcCodeUploader,_that.vlcName,_that.qty,_that.fat,_that.snf,_that.shift,_that.againstDcsMobilePkId,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BmcTruckDcs implements BmcTruckDcs {
  const _BmcTruckDcs({@JsonKey(name: 'VLC_Code') this.vlcCode, @JsonKey(name: 'VLC_Code_VLC_Uploader') this.vlcCodeUploader, @JsonKey(name: 'VLC_Name') this.vlcName, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'FAT') this.fat, @JsonKey(name: 'SNF') this.snf, @JsonKey(name: 'IShift') this.shift, @JsonKey(name: 'Against_DCS_Mobile_PK_ID') this.againstDcsMobilePkId, @JsonKey(name: 'Result') this.result});
  factory _BmcTruckDcs.fromJson(Map<String, dynamic> json) => _$BmcTruckDcsFromJson(json);

@override@JsonKey(name: 'VLC_Code') final  String? vlcCode;
@override@JsonKey(name: 'VLC_Code_VLC_Uploader') final  String? vlcCodeUploader;
@override@JsonKey(name: 'VLC_Name') final  String? vlcName;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'FAT') final  String? fat;
@override@JsonKey(name: 'SNF') final  String? snf;
@override@JsonKey(name: 'IShift') final  String? shift;
@override@JsonKey(name: 'Against_DCS_Mobile_PK_ID') final  String? againstDcsMobilePkId;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of BmcTruckDcs
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BmcTruckDcsCopyWith<_BmcTruckDcs> get copyWith => __$BmcTruckDcsCopyWithImpl<_BmcTruckDcs>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BmcTruckDcsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BmcTruckDcs&&(identical(other.vlcCode, vlcCode) || other.vlcCode == vlcCode)&&(identical(other.vlcCodeUploader, vlcCodeUploader) || other.vlcCodeUploader == vlcCodeUploader)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.againstDcsMobilePkId, againstDcsMobilePkId) || other.againstDcsMobilePkId == againstDcsMobilePkId)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,vlcCode,vlcCodeUploader,vlcName,qty,fat,snf,shift,againstDcsMobilePkId,result);

@override
String toString() {
  return 'BmcTruckDcs(vlcCode: $vlcCode, vlcCodeUploader: $vlcCodeUploader, vlcName: $vlcName, qty: $qty, fat: $fat, snf: $snf, shift: $shift, againstDcsMobilePkId: $againstDcsMobilePkId, result: $result)';
}


}

/// @nodoc
abstract mixin class _$BmcTruckDcsCopyWith<$Res> implements $BmcTruckDcsCopyWith<$Res> {
  factory _$BmcTruckDcsCopyWith(_BmcTruckDcs value, $Res Function(_BmcTruckDcs) _then) = __$BmcTruckDcsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'VLC_Code') String? vlcCode,@JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'FAT') String? fat,@JsonKey(name: 'SNF') String? snf,@JsonKey(name: 'IShift') String? shift,@JsonKey(name: 'Against_DCS_Mobile_PK_ID') String? againstDcsMobilePkId,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$BmcTruckDcsCopyWithImpl<$Res>
    implements _$BmcTruckDcsCopyWith<$Res> {
  __$BmcTruckDcsCopyWithImpl(this._self, this._then);

  final _BmcTruckDcs _self;
  final $Res Function(_BmcTruckDcs) _then;

/// Create a copy of BmcTruckDcs
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vlcCode = freezed,Object? vlcCodeUploader = freezed,Object? vlcName = freezed,Object? qty = freezed,Object? fat = freezed,Object? snf = freezed,Object? shift = freezed,Object? againstDcsMobilePkId = freezed,Object? result = freezed,}) {
  return _then(_BmcTruckDcs(
vlcCode: freezed == vlcCode ? _self.vlcCode : vlcCode // ignore: cast_nullable_to_non_nullable
as String?,vlcCodeUploader: freezed == vlcCodeUploader ? _self.vlcCodeUploader : vlcCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,againstDcsMobilePkId: freezed == againstDcsMobilePkId ? _self.againstDcsMobilePkId : againstDcsMobilePkId // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
