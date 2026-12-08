// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dcs_sale_bill_print_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DcsSaleBillResponse {

@JsonKey(name: 'GetDCSSaleBill') List<DcsSaleBillItem>? get bills;@JsonKey(name: 'Error') String? get error;
/// Create a copy of DcsSaleBillResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsSaleBillResponseCopyWith<DcsSaleBillResponse> get copyWith => _$DcsSaleBillResponseCopyWithImpl<DcsSaleBillResponse>(this as DcsSaleBillResponse, _$identity);

  /// Serializes this DcsSaleBillResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsSaleBillResponse&&const DeepCollectionEquality().equals(other.bills, bills)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bills),error);

@override
String toString() {
  return 'DcsSaleBillResponse(bills: $bills, error: $error)';
}


}

/// @nodoc
abstract mixin class $DcsSaleBillResponseCopyWith<$Res>  {
  factory $DcsSaleBillResponseCopyWith(DcsSaleBillResponse value, $Res Function(DcsSaleBillResponse) _then) = _$DcsSaleBillResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetDCSSaleBill') List<DcsSaleBillItem>? bills,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$DcsSaleBillResponseCopyWithImpl<$Res>
    implements $DcsSaleBillResponseCopyWith<$Res> {
  _$DcsSaleBillResponseCopyWithImpl(this._self, this._then);

  final DcsSaleBillResponse _self;
  final $Res Function(DcsSaleBillResponse) _then;

/// Create a copy of DcsSaleBillResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bills = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
bills: freezed == bills ? _self.bills : bills // ignore: cast_nullable_to_non_nullable
as List<DcsSaleBillItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsSaleBillResponse].
extension DcsSaleBillResponsePatterns on DcsSaleBillResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsSaleBillResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsSaleBillResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsSaleBillResponse value)  $default,){
final _that = this;
switch (_that) {
case _DcsSaleBillResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsSaleBillResponse value)?  $default,){
final _that = this;
switch (_that) {
case _DcsSaleBillResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetDCSSaleBill')  List<DcsSaleBillItem>? bills, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsSaleBillResponse() when $default != null:
return $default(_that.bills,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetDCSSaleBill')  List<DcsSaleBillItem>? bills, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _DcsSaleBillResponse():
return $default(_that.bills,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetDCSSaleBill')  List<DcsSaleBillItem>? bills, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _DcsSaleBillResponse() when $default != null:
return $default(_that.bills,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsSaleBillResponse implements DcsSaleBillResponse {
  const _DcsSaleBillResponse({@JsonKey(name: 'GetDCSSaleBill') final  List<DcsSaleBillItem>? bills, @JsonKey(name: 'Error') this.error}): _bills = bills;
  factory _DcsSaleBillResponse.fromJson(Map<String, dynamic> json) => _$DcsSaleBillResponseFromJson(json);

 final  List<DcsSaleBillItem>? _bills;
@override@JsonKey(name: 'GetDCSSaleBill') List<DcsSaleBillItem>? get bills {
  final value = _bills;
  if (value == null) return null;
  if (_bills is EqualUnmodifiableListView) return _bills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of DcsSaleBillResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsSaleBillResponseCopyWith<_DcsSaleBillResponse> get copyWith => __$DcsSaleBillResponseCopyWithImpl<_DcsSaleBillResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsSaleBillResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsSaleBillResponse&&const DeepCollectionEquality().equals(other._bills, _bills)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_bills),error);

@override
String toString() {
  return 'DcsSaleBillResponse(bills: $bills, error: $error)';
}


}

/// @nodoc
abstract mixin class _$DcsSaleBillResponseCopyWith<$Res> implements $DcsSaleBillResponseCopyWith<$Res> {
  factory _$DcsSaleBillResponseCopyWith(_DcsSaleBillResponse value, $Res Function(_DcsSaleBillResponse) _then) = __$DcsSaleBillResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetDCSSaleBill') List<DcsSaleBillItem>? bills,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$DcsSaleBillResponseCopyWithImpl<$Res>
    implements _$DcsSaleBillResponseCopyWith<$Res> {
  __$DcsSaleBillResponseCopyWithImpl(this._self, this._then);

  final _DcsSaleBillResponse _self;
  final $Res Function(_DcsSaleBillResponse) _then;

/// Create a copy of DcsSaleBillResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bills = freezed,Object? error = freezed,}) {
  return _then(_DcsSaleBillResponse(
bills: freezed == bills ? _self._bills : bills // ignore: cast_nullable_to_non_nullable
as List<DcsSaleBillItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DcsSaleBillItem {

@JsonKey(name: 'Document_Code') String? get documentCode;@JsonKey(name: 'Date') String? get date;@JsonKey(name: 'FILE_INFO') String? get fileInfo;@JsonKey(name: 'Result') String? get result;
/// Create a copy of DcsSaleBillItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DcsSaleBillItemCopyWith<DcsSaleBillItem> get copyWith => _$DcsSaleBillItemCopyWithImpl<DcsSaleBillItem>(this as DcsSaleBillItem, _$identity);

  /// Serializes this DcsSaleBillItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DcsSaleBillItem&&(identical(other.documentCode, documentCode) || other.documentCode == documentCode)&&(identical(other.date, date) || other.date == date)&&(identical(other.fileInfo, fileInfo) || other.fileInfo == fileInfo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,documentCode,date,fileInfo,result);

@override
String toString() {
  return 'DcsSaleBillItem(documentCode: $documentCode, date: $date, fileInfo: $fileInfo, result: $result)';
}


}

/// @nodoc
abstract mixin class $DcsSaleBillItemCopyWith<$Res>  {
  factory $DcsSaleBillItemCopyWith(DcsSaleBillItem value, $Res Function(DcsSaleBillItem) _then) = _$DcsSaleBillItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Document_Code') String? documentCode,@JsonKey(name: 'Date') String? date,@JsonKey(name: 'FILE_INFO') String? fileInfo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$DcsSaleBillItemCopyWithImpl<$Res>
    implements $DcsSaleBillItemCopyWith<$Res> {
  _$DcsSaleBillItemCopyWithImpl(this._self, this._then);

  final DcsSaleBillItem _self;
  final $Res Function(DcsSaleBillItem) _then;

/// Create a copy of DcsSaleBillItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documentCode = freezed,Object? date = freezed,Object? fileInfo = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
documentCode: freezed == documentCode ? _self.documentCode : documentCode // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,fileInfo: freezed == fileInfo ? _self.fileInfo : fileInfo // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DcsSaleBillItem].
extension DcsSaleBillItemPatterns on DcsSaleBillItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DcsSaleBillItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DcsSaleBillItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DcsSaleBillItem value)  $default,){
final _that = this;
switch (_that) {
case _DcsSaleBillItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DcsSaleBillItem value)?  $default,){
final _that = this;
switch (_that) {
case _DcsSaleBillItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Document_Code')  String? documentCode, @JsonKey(name: 'Date')  String? date, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DcsSaleBillItem() when $default != null:
return $default(_that.documentCode,_that.date,_that.fileInfo,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Document_Code')  String? documentCode, @JsonKey(name: 'Date')  String? date, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _DcsSaleBillItem():
return $default(_that.documentCode,_that.date,_that.fileInfo,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Document_Code')  String? documentCode, @JsonKey(name: 'Date')  String? date, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _DcsSaleBillItem() when $default != null:
return $default(_that.documentCode,_that.date,_that.fileInfo,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _DcsSaleBillItem implements DcsSaleBillItem {
  const _DcsSaleBillItem({@JsonKey(name: 'Document_Code') this.documentCode, @JsonKey(name: 'Date') this.date, @JsonKey(name: 'FILE_INFO') this.fileInfo, @JsonKey(name: 'Result') this.result});
  factory _DcsSaleBillItem.fromJson(Map<String, dynamic> json) => _$DcsSaleBillItemFromJson(json);

@override@JsonKey(name: 'Document_Code') final  String? documentCode;
@override@JsonKey(name: 'Date') final  String? date;
@override@JsonKey(name: 'FILE_INFO') final  String? fileInfo;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of DcsSaleBillItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DcsSaleBillItemCopyWith<_DcsSaleBillItem> get copyWith => __$DcsSaleBillItemCopyWithImpl<_DcsSaleBillItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DcsSaleBillItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DcsSaleBillItem&&(identical(other.documentCode, documentCode) || other.documentCode == documentCode)&&(identical(other.date, date) || other.date == date)&&(identical(other.fileInfo, fileInfo) || other.fileInfo == fileInfo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,documentCode,date,fileInfo,result);

@override
String toString() {
  return 'DcsSaleBillItem(documentCode: $documentCode, date: $date, fileInfo: $fileInfo, result: $result)';
}


}

/// @nodoc
abstract mixin class _$DcsSaleBillItemCopyWith<$Res> implements $DcsSaleBillItemCopyWith<$Res> {
  factory _$DcsSaleBillItemCopyWith(_DcsSaleBillItem value, $Res Function(_DcsSaleBillItem) _then) = __$DcsSaleBillItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Document_Code') String? documentCode,@JsonKey(name: 'Date') String? date,@JsonKey(name: 'FILE_INFO') String? fileInfo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$DcsSaleBillItemCopyWithImpl<$Res>
    implements _$DcsSaleBillItemCopyWith<$Res> {
  __$DcsSaleBillItemCopyWithImpl(this._self, this._then);

  final _DcsSaleBillItem _self;
  final $Res Function(_DcsSaleBillItem) _then;

/// Create a copy of DcsSaleBillItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documentCode = freezed,Object? date = freezed,Object? fileInfo = freezed,Object? result = freezed,}) {
  return _then(_DcsSaleBillItem(
documentCode: freezed == documentCode ? _self.documentCode : documentCode // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,fileInfo: freezed == fileInfo ? _self.fileInfo : fileInfo // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
