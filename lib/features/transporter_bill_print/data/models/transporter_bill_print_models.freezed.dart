// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transporter_bill_print_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransporterBillResponse {

@JsonKey(name: 'GetTransporterBill') List<TransporterBillItem>? get bills;
/// Create a copy of TransporterBillResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransporterBillResponseCopyWith<TransporterBillResponse> get copyWith => _$TransporterBillResponseCopyWithImpl<TransporterBillResponse>(this as TransporterBillResponse, _$identity);

  /// Serializes this TransporterBillResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransporterBillResponse&&const DeepCollectionEquality().equals(other.bills, bills));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bills));

@override
String toString() {
  return 'TransporterBillResponse(bills: $bills)';
}


}

/// @nodoc
abstract mixin class $TransporterBillResponseCopyWith<$Res>  {
  factory $TransporterBillResponseCopyWith(TransporterBillResponse value, $Res Function(TransporterBillResponse) _then) = _$TransporterBillResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetTransporterBill') List<TransporterBillItem>? bills
});




}
/// @nodoc
class _$TransporterBillResponseCopyWithImpl<$Res>
    implements $TransporterBillResponseCopyWith<$Res> {
  _$TransporterBillResponseCopyWithImpl(this._self, this._then);

  final TransporterBillResponse _self;
  final $Res Function(TransporterBillResponse) _then;

/// Create a copy of TransporterBillResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bills = freezed,}) {
  return _then(_self.copyWith(
bills: freezed == bills ? _self.bills : bills // ignore: cast_nullable_to_non_nullable
as List<TransporterBillItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransporterBillResponse].
extension TransporterBillResponsePatterns on TransporterBillResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransporterBillResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransporterBillResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransporterBillResponse value)  $default,){
final _that = this;
switch (_that) {
case _TransporterBillResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransporterBillResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TransporterBillResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetTransporterBill')  List<TransporterBillItem>? bills)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransporterBillResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetTransporterBill')  List<TransporterBillItem>? bills)  $default,) {final _that = this;
switch (_that) {
case _TransporterBillResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetTransporterBill')  List<TransporterBillItem>? bills)?  $default,) {final _that = this;
switch (_that) {
case _TransporterBillResponse() when $default != null:
return $default(_that.bills);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TransporterBillResponse implements TransporterBillResponse {
  const _TransporterBillResponse({@JsonKey(name: 'GetTransporterBill') final  List<TransporterBillItem>? bills}): _bills = bills;
  factory _TransporterBillResponse.fromJson(Map<String, dynamic> json) => _$TransporterBillResponseFromJson(json);

 final  List<TransporterBillItem>? _bills;
@override@JsonKey(name: 'GetTransporterBill') List<TransporterBillItem>? get bills {
  final value = _bills;
  if (value == null) return null;
  if (_bills is EqualUnmodifiableListView) return _bills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TransporterBillResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransporterBillResponseCopyWith<_TransporterBillResponse> get copyWith => __$TransporterBillResponseCopyWithImpl<_TransporterBillResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransporterBillResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransporterBillResponse&&const DeepCollectionEquality().equals(other._bills, _bills));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_bills));

@override
String toString() {
  return 'TransporterBillResponse(bills: $bills)';
}


}

/// @nodoc
abstract mixin class _$TransporterBillResponseCopyWith<$Res> implements $TransporterBillResponseCopyWith<$Res> {
  factory _$TransporterBillResponseCopyWith(_TransporterBillResponse value, $Res Function(_TransporterBillResponse) _then) = __$TransporterBillResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetTransporterBill') List<TransporterBillItem>? bills
});




}
/// @nodoc
class __$TransporterBillResponseCopyWithImpl<$Res>
    implements _$TransporterBillResponseCopyWith<$Res> {
  __$TransporterBillResponseCopyWithImpl(this._self, this._then);

  final _TransporterBillResponse _self;
  final $Res Function(_TransporterBillResponse) _then;

/// Create a copy of TransporterBillResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bills = freezed,}) {
  return _then(_TransporterBillResponse(
bills: freezed == bills ? _self._bills : bills // ignore: cast_nullable_to_non_nullable
as List<TransporterBillItem>?,
  ));
}


}


/// @nodoc
mixin _$TransporterBillItem {

@JsonKey(name: 'Document_Code') String? get docCode;@JsonKey(name: 'From_Date') String? get fromDate;@JsonKey(name: 'To_Date') String? get toDate;@JsonKey(name: 'FILE_INFO') String? get fileInfo;@JsonKey(name: 'Result') String? get result;
/// Create a copy of TransporterBillItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransporterBillItemCopyWith<TransporterBillItem> get copyWith => _$TransporterBillItemCopyWithImpl<TransporterBillItem>(this as TransporterBillItem, _$identity);

  /// Serializes this TransporterBillItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransporterBillItem&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.fromDate, fromDate) || other.fromDate == fromDate)&&(identical(other.toDate, toDate) || other.toDate == toDate)&&(identical(other.fileInfo, fileInfo) || other.fileInfo == fileInfo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,fromDate,toDate,fileInfo,result);

@override
String toString() {
  return 'TransporterBillItem(docCode: $docCode, fromDate: $fromDate, toDate: $toDate, fileInfo: $fileInfo, result: $result)';
}


}

/// @nodoc
abstract mixin class $TransporterBillItemCopyWith<$Res>  {
  factory $TransporterBillItemCopyWith(TransporterBillItem value, $Res Function(TransporterBillItem) _then) = _$TransporterBillItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Document_Code') String? docCode,@JsonKey(name: 'From_Date') String? fromDate,@JsonKey(name: 'To_Date') String? toDate,@JsonKey(name: 'FILE_INFO') String? fileInfo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$TransporterBillItemCopyWithImpl<$Res>
    implements $TransporterBillItemCopyWith<$Res> {
  _$TransporterBillItemCopyWithImpl(this._self, this._then);

  final TransporterBillItem _self;
  final $Res Function(TransporterBillItem) _then;

/// Create a copy of TransporterBillItem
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


/// Adds pattern-matching-related methods to [TransporterBillItem].
extension TransporterBillItemPatterns on TransporterBillItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransporterBillItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransporterBillItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransporterBillItem value)  $default,){
final _that = this;
switch (_that) {
case _TransporterBillItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransporterBillItem value)?  $default,){
final _that = this;
switch (_that) {
case _TransporterBillItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Document_Code')  String? docCode, @JsonKey(name: 'From_Date')  String? fromDate, @JsonKey(name: 'To_Date')  String? toDate, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransporterBillItem() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Document_Code')  String? docCode, @JsonKey(name: 'From_Date')  String? fromDate, @JsonKey(name: 'To_Date')  String? toDate, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _TransporterBillItem():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Document_Code')  String? docCode, @JsonKey(name: 'From_Date')  String? fromDate, @JsonKey(name: 'To_Date')  String? toDate, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _TransporterBillItem() when $default != null:
return $default(_that.docCode,_that.fromDate,_that.toDate,_that.fileInfo,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TransporterBillItem implements TransporterBillItem {
  const _TransporterBillItem({@JsonKey(name: 'Document_Code') this.docCode, @JsonKey(name: 'From_Date') this.fromDate, @JsonKey(name: 'To_Date') this.toDate, @JsonKey(name: 'FILE_INFO') this.fileInfo, @JsonKey(name: 'Result') this.result});
  factory _TransporterBillItem.fromJson(Map<String, dynamic> json) => _$TransporterBillItemFromJson(json);

@override@JsonKey(name: 'Document_Code') final  String? docCode;
@override@JsonKey(name: 'From_Date') final  String? fromDate;
@override@JsonKey(name: 'To_Date') final  String? toDate;
@override@JsonKey(name: 'FILE_INFO') final  String? fileInfo;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of TransporterBillItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransporterBillItemCopyWith<_TransporterBillItem> get copyWith => __$TransporterBillItemCopyWithImpl<_TransporterBillItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransporterBillItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransporterBillItem&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.fromDate, fromDate) || other.fromDate == fromDate)&&(identical(other.toDate, toDate) || other.toDate == toDate)&&(identical(other.fileInfo, fileInfo) || other.fileInfo == fileInfo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,fromDate,toDate,fileInfo,result);

@override
String toString() {
  return 'TransporterBillItem(docCode: $docCode, fromDate: $fromDate, toDate: $toDate, fileInfo: $fileInfo, result: $result)';
}


}

/// @nodoc
abstract mixin class _$TransporterBillItemCopyWith<$Res> implements $TransporterBillItemCopyWith<$Res> {
  factory _$TransporterBillItemCopyWith(_TransporterBillItem value, $Res Function(_TransporterBillItem) _then) = __$TransporterBillItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Document_Code') String? docCode,@JsonKey(name: 'From_Date') String? fromDate,@JsonKey(name: 'To_Date') String? toDate,@JsonKey(name: 'FILE_INFO') String? fileInfo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$TransporterBillItemCopyWithImpl<$Res>
    implements _$TransporterBillItemCopyWith<$Res> {
  __$TransporterBillItemCopyWithImpl(this._self, this._then);

  final _TransporterBillItem _self;
  final $Res Function(_TransporterBillItem) _then;

/// Create a copy of TransporterBillItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? docCode = freezed,Object? fromDate = freezed,Object? toDate = freezed,Object? fileInfo = freezed,Object? result = freezed,}) {
  return _then(_TransporterBillItem(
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
