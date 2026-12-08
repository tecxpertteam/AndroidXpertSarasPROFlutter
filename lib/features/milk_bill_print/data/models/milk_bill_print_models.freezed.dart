// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'milk_bill_print_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MilkPurchaseBillResponse {

@JsonKey(name: 'GetMilkPurchaseBill') List<MilkPurchaseBillItem>? get bills;
/// Create a copy of MilkPurchaseBillResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MilkPurchaseBillResponseCopyWith<MilkPurchaseBillResponse> get copyWith => _$MilkPurchaseBillResponseCopyWithImpl<MilkPurchaseBillResponse>(this as MilkPurchaseBillResponse, _$identity);

  /// Serializes this MilkPurchaseBillResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MilkPurchaseBillResponse&&const DeepCollectionEquality().equals(other.bills, bills));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bills));

@override
String toString() {
  return 'MilkPurchaseBillResponse(bills: $bills)';
}


}

/// @nodoc
abstract mixin class $MilkPurchaseBillResponseCopyWith<$Res>  {
  factory $MilkPurchaseBillResponseCopyWith(MilkPurchaseBillResponse value, $Res Function(MilkPurchaseBillResponse) _then) = _$MilkPurchaseBillResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetMilkPurchaseBill') List<MilkPurchaseBillItem>? bills
});




}
/// @nodoc
class _$MilkPurchaseBillResponseCopyWithImpl<$Res>
    implements $MilkPurchaseBillResponseCopyWith<$Res> {
  _$MilkPurchaseBillResponseCopyWithImpl(this._self, this._then);

  final MilkPurchaseBillResponse _self;
  final $Res Function(MilkPurchaseBillResponse) _then;

/// Create a copy of MilkPurchaseBillResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bills = freezed,}) {
  return _then(_self.copyWith(
bills: freezed == bills ? _self.bills : bills // ignore: cast_nullable_to_non_nullable
as List<MilkPurchaseBillItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [MilkPurchaseBillResponse].
extension MilkPurchaseBillResponsePatterns on MilkPurchaseBillResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MilkPurchaseBillResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MilkPurchaseBillResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MilkPurchaseBillResponse value)  $default,){
final _that = this;
switch (_that) {
case _MilkPurchaseBillResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MilkPurchaseBillResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MilkPurchaseBillResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetMilkPurchaseBill')  List<MilkPurchaseBillItem>? bills)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MilkPurchaseBillResponse() when $default != null:
return $default(_that.bills);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetMilkPurchaseBill')  List<MilkPurchaseBillItem>? bills)  $default,) {final _that = this;
switch (_that) {
case _MilkPurchaseBillResponse():
return $default(_that.bills);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetMilkPurchaseBill')  List<MilkPurchaseBillItem>? bills)?  $default,) {final _that = this;
switch (_that) {
case _MilkPurchaseBillResponse() when $default != null:
return $default(_that.bills);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MilkPurchaseBillResponse implements MilkPurchaseBillResponse {
  const _MilkPurchaseBillResponse({@JsonKey(name: 'GetMilkPurchaseBill') final  List<MilkPurchaseBillItem>? bills}): _bills = bills;
  factory _MilkPurchaseBillResponse.fromJson(Map<String, dynamic> json) => _$MilkPurchaseBillResponseFromJson(json);

 final  List<MilkPurchaseBillItem>? _bills;
@override@JsonKey(name: 'GetMilkPurchaseBill') List<MilkPurchaseBillItem>? get bills {
  final value = _bills;
  if (value == null) return null;
  if (_bills is EqualUnmodifiableListView) return _bills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of MilkPurchaseBillResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MilkPurchaseBillResponseCopyWith<_MilkPurchaseBillResponse> get copyWith => __$MilkPurchaseBillResponseCopyWithImpl<_MilkPurchaseBillResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MilkPurchaseBillResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MilkPurchaseBillResponse&&const DeepCollectionEquality().equals(other._bills, _bills));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_bills));

@override
String toString() {
  return 'MilkPurchaseBillResponse(bills: $bills)';
}


}

/// @nodoc
abstract mixin class _$MilkPurchaseBillResponseCopyWith<$Res> implements $MilkPurchaseBillResponseCopyWith<$Res> {
  factory _$MilkPurchaseBillResponseCopyWith(_MilkPurchaseBillResponse value, $Res Function(_MilkPurchaseBillResponse) _then) = __$MilkPurchaseBillResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetMilkPurchaseBill') List<MilkPurchaseBillItem>? bills
});




}
/// @nodoc
class __$MilkPurchaseBillResponseCopyWithImpl<$Res>
    implements _$MilkPurchaseBillResponseCopyWith<$Res> {
  __$MilkPurchaseBillResponseCopyWithImpl(this._self, this._then);

  final _MilkPurchaseBillResponse _self;
  final $Res Function(_MilkPurchaseBillResponse) _then;

/// Create a copy of MilkPurchaseBillResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bills = freezed,}) {
  return _then(_MilkPurchaseBillResponse(
bills: freezed == bills ? _self._bills : bills // ignore: cast_nullable_to_non_nullable
as List<MilkPurchaseBillItem>?,
  ));
}


}


/// @nodoc
mixin _$MilkPurchaseBillItem {

@JsonKey(name: 'DOC_CODE') String? get docCode;@JsonKey(name: 'From_Date') String? get fromDate;@JsonKey(name: 'To_Date') String? get toDate;@JsonKey(name: 'FILE_INFO') String? get fileInfo;@JsonKey(name: 'Result') String? get result;
/// Create a copy of MilkPurchaseBillItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MilkPurchaseBillItemCopyWith<MilkPurchaseBillItem> get copyWith => _$MilkPurchaseBillItemCopyWithImpl<MilkPurchaseBillItem>(this as MilkPurchaseBillItem, _$identity);

  /// Serializes this MilkPurchaseBillItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MilkPurchaseBillItem&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.fromDate, fromDate) || other.fromDate == fromDate)&&(identical(other.toDate, toDate) || other.toDate == toDate)&&(identical(other.fileInfo, fileInfo) || other.fileInfo == fileInfo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,fromDate,toDate,fileInfo,result);

@override
String toString() {
  return 'MilkPurchaseBillItem(docCode: $docCode, fromDate: $fromDate, toDate: $toDate, fileInfo: $fileInfo, result: $result)';
}


}

/// @nodoc
abstract mixin class $MilkPurchaseBillItemCopyWith<$Res>  {
  factory $MilkPurchaseBillItemCopyWith(MilkPurchaseBillItem value, $Res Function(MilkPurchaseBillItem) _then) = _$MilkPurchaseBillItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'DOC_CODE') String? docCode,@JsonKey(name: 'From_Date') String? fromDate,@JsonKey(name: 'To_Date') String? toDate,@JsonKey(name: 'FILE_INFO') String? fileInfo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$MilkPurchaseBillItemCopyWithImpl<$Res>
    implements $MilkPurchaseBillItemCopyWith<$Res> {
  _$MilkPurchaseBillItemCopyWithImpl(this._self, this._then);

  final MilkPurchaseBillItem _self;
  final $Res Function(MilkPurchaseBillItem) _then;

/// Create a copy of MilkPurchaseBillItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? docCode = freezed,Object? fromDate = freezed,Object? toDate = freezed,Object? fileInfo = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
docCode: freezed == docCode ? _self.docCode : docCode // ignore: cast_nullable_to_non_nullable
as String?,fromDate: freezed == fromDate ? _self.fromDate : fromDate // ignore: cast_nullable_to_non_nullable
as String?,toDate: freezed == toDate ? _self.toDate : toDate // ignore: cast_nullable_to_non_nullable
as String?,fileInfo: freezed == fileInfo ? _self.fileInfo : fileInfo // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MilkPurchaseBillItem].
extension MilkPurchaseBillItemPatterns on MilkPurchaseBillItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MilkPurchaseBillItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MilkPurchaseBillItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MilkPurchaseBillItem value)  $default,){
final _that = this;
switch (_that) {
case _MilkPurchaseBillItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MilkPurchaseBillItem value)?  $default,){
final _that = this;
switch (_that) {
case _MilkPurchaseBillItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'DOC_CODE')  String? docCode, @JsonKey(name: 'From_Date')  String? fromDate, @JsonKey(name: 'To_Date')  String? toDate, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MilkPurchaseBillItem() when $default != null:
return $default(_that.docCode,_that.fromDate,_that.toDate,_that.fileInfo,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'DOC_CODE')  String? docCode, @JsonKey(name: 'From_Date')  String? fromDate, @JsonKey(name: 'To_Date')  String? toDate, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _MilkPurchaseBillItem():
return $default(_that.docCode,_that.fromDate,_that.toDate,_that.fileInfo,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'DOC_CODE')  String? docCode, @JsonKey(name: 'From_Date')  String? fromDate, @JsonKey(name: 'To_Date')  String? toDate, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _MilkPurchaseBillItem() when $default != null:
return $default(_that.docCode,_that.fromDate,_that.toDate,_that.fileInfo,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _MilkPurchaseBillItem implements MilkPurchaseBillItem {
  const _MilkPurchaseBillItem({@JsonKey(name: 'DOC_CODE') this.docCode, @JsonKey(name: 'From_Date') this.fromDate, @JsonKey(name: 'To_Date') this.toDate, @JsonKey(name: 'FILE_INFO') this.fileInfo, @JsonKey(name: 'Result') this.result});
  factory _MilkPurchaseBillItem.fromJson(Map<String, dynamic> json) => _$MilkPurchaseBillItemFromJson(json);

@override@JsonKey(name: 'DOC_CODE') final  String? docCode;
@override@JsonKey(name: 'From_Date') final  String? fromDate;
@override@JsonKey(name: 'To_Date') final  String? toDate;
@override@JsonKey(name: 'FILE_INFO') final  String? fileInfo;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of MilkPurchaseBillItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MilkPurchaseBillItemCopyWith<_MilkPurchaseBillItem> get copyWith => __$MilkPurchaseBillItemCopyWithImpl<_MilkPurchaseBillItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MilkPurchaseBillItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MilkPurchaseBillItem&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.fromDate, fromDate) || other.fromDate == fromDate)&&(identical(other.toDate, toDate) || other.toDate == toDate)&&(identical(other.fileInfo, fileInfo) || other.fileInfo == fileInfo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,fromDate,toDate,fileInfo,result);

@override
String toString() {
  return 'MilkPurchaseBillItem(docCode: $docCode, fromDate: $fromDate, toDate: $toDate, fileInfo: $fileInfo, result: $result)';
}


}

/// @nodoc
abstract mixin class _$MilkPurchaseBillItemCopyWith<$Res> implements $MilkPurchaseBillItemCopyWith<$Res> {
  factory _$MilkPurchaseBillItemCopyWith(_MilkPurchaseBillItem value, $Res Function(_MilkPurchaseBillItem) _then) = __$MilkPurchaseBillItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'DOC_CODE') String? docCode,@JsonKey(name: 'From_Date') String? fromDate,@JsonKey(name: 'To_Date') String? toDate,@JsonKey(name: 'FILE_INFO') String? fileInfo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$MilkPurchaseBillItemCopyWithImpl<$Res>
    implements _$MilkPurchaseBillItemCopyWith<$Res> {
  __$MilkPurchaseBillItemCopyWithImpl(this._self, this._then);

  final _MilkPurchaseBillItem _self;
  final $Res Function(_MilkPurchaseBillItem) _then;

/// Create a copy of MilkPurchaseBillItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? docCode = freezed,Object? fromDate = freezed,Object? toDate = freezed,Object? fileInfo = freezed,Object? result = freezed,}) {
  return _then(_MilkPurchaseBillItem(
docCode: freezed == docCode ? _self.docCode : docCode // ignore: cast_nullable_to_non_nullable
as String?,fromDate: freezed == fromDate ? _self.fromDate : fromDate // ignore: cast_nullable_to_non_nullable
as String?,toDate: freezed == toDate ? _self.toDate : toDate // ignore: cast_nullable_to_non_nullable
as String?,fileInfo: freezed == fileInfo ? _self.fileInfo : fileInfo // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
