// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'banner_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BannerResponse {

@JsonKey(name: 'GetLedgerDashboard') List<LedgerDashboardItem>? get items;@JsonKey(name: 'Error') String? get error;
/// Create a copy of BannerResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BannerResponseCopyWith<BannerResponse> get copyWith => _$BannerResponseCopyWithImpl<BannerResponse>(this as BannerResponse, _$identity);

  /// Serializes this BannerResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BannerResponse&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),error);

@override
String toString() {
  return 'BannerResponse(items: $items, error: $error)';
}


}

/// @nodoc
abstract mixin class $BannerResponseCopyWith<$Res>  {
  factory $BannerResponseCopyWith(BannerResponse value, $Res Function(BannerResponse) _then) = _$BannerResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetLedgerDashboard') List<LedgerDashboardItem>? items,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$BannerResponseCopyWithImpl<$Res>
    implements $BannerResponseCopyWith<$Res> {
  _$BannerResponseCopyWithImpl(this._self, this._then);

  final BannerResponse _self;
  final $Res Function(BannerResponse) _then;

/// Create a copy of BannerResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<LedgerDashboardItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BannerResponse].
extension BannerResponsePatterns on BannerResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BannerResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BannerResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BannerResponse value)  $default,){
final _that = this;
switch (_that) {
case _BannerResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BannerResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BannerResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetLedgerDashboard')  List<LedgerDashboardItem>? items, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BannerResponse() when $default != null:
return $default(_that.items,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetLedgerDashboard')  List<LedgerDashboardItem>? items, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _BannerResponse():
return $default(_that.items,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetLedgerDashboard')  List<LedgerDashboardItem>? items, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _BannerResponse() when $default != null:
return $default(_that.items,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _BannerResponse implements BannerResponse {
  const _BannerResponse({@JsonKey(name: 'GetLedgerDashboard') final  List<LedgerDashboardItem>? items, @JsonKey(name: 'Error') this.error}): _items = items;
  factory _BannerResponse.fromJson(Map<String, dynamic> json) => _$BannerResponseFromJson(json);

 final  List<LedgerDashboardItem>? _items;
@override@JsonKey(name: 'GetLedgerDashboard') List<LedgerDashboardItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of BannerResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BannerResponseCopyWith<_BannerResponse> get copyWith => __$BannerResponseCopyWithImpl<_BannerResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BannerResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BannerResponse&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),error);

@override
String toString() {
  return 'BannerResponse(items: $items, error: $error)';
}


}

/// @nodoc
abstract mixin class _$BannerResponseCopyWith<$Res> implements $BannerResponseCopyWith<$Res> {
  factory _$BannerResponseCopyWith(_BannerResponse value, $Res Function(_BannerResponse) _then) = __$BannerResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetLedgerDashboard') List<LedgerDashboardItem>? items,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$BannerResponseCopyWithImpl<$Res>
    implements _$BannerResponseCopyWith<$Res> {
  __$BannerResponseCopyWithImpl(this._self, this._then);

  final _BannerResponse _self;
  final $Res Function(_BannerResponse) _then;

/// Create a copy of BannerResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,Object? error = freezed,}) {
  return _then(_BannerResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<LedgerDashboardItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LedgerDashboardItem {

@JsonKey(name: 'Shift') String? get shift;@JsonKey(name: 'SNFKG') String? get snfKg;@JsonKey(name: 'Vlc Uploader Code') String? get vlcUploaderCode;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'Amount') String? get amount;@JsonKey(name: 'SNF(%)') String? get snf;@JsonKey(name: 'FATKG') String? get fatKg;@JsonKey(name: 'Date') String? get date;@JsonKey(name: 'FAT(%)') String? get fat;@JsonKey(name: 'Reject_Type') String? get rejectType;@JsonKey(name: 'Result') String? get result;
/// Create a copy of LedgerDashboardItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedgerDashboardItemCopyWith<LedgerDashboardItem> get copyWith => _$LedgerDashboardItemCopyWithImpl<LedgerDashboardItem>(this as LedgerDashboardItem, _$identity);

  /// Serializes this LedgerDashboardItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedgerDashboardItem&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.vlcUploaderCode, vlcUploaderCode) || other.vlcUploaderCode == vlcUploaderCode)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.date, date) || other.date == date)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.rejectType, rejectType) || other.rejectType == rejectType)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shift,snfKg,vlcUploaderCode,qty,amount,snf,fatKg,date,fat,rejectType,result);

@override
String toString() {
  return 'LedgerDashboardItem(shift: $shift, snfKg: $snfKg, vlcUploaderCode: $vlcUploaderCode, qty: $qty, amount: $amount, snf: $snf, fatKg: $fatKg, date: $date, fat: $fat, rejectType: $rejectType, result: $result)';
}


}

/// @nodoc
abstract mixin class $LedgerDashboardItemCopyWith<$Res>  {
  factory $LedgerDashboardItemCopyWith(LedgerDashboardItem value, $Res Function(LedgerDashboardItem) _then) = _$LedgerDashboardItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Shift') String? shift,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'Vlc Uploader Code') String? vlcUploaderCode,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'SNF(%)') String? snf,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'Date') String? date,@JsonKey(name: 'FAT(%)') String? fat,@JsonKey(name: 'Reject_Type') String? rejectType,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$LedgerDashboardItemCopyWithImpl<$Res>
    implements $LedgerDashboardItemCopyWith<$Res> {
  _$LedgerDashboardItemCopyWithImpl(this._self, this._then);

  final LedgerDashboardItem _self;
  final $Res Function(LedgerDashboardItem) _then;

/// Create a copy of LedgerDashboardItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shift = freezed,Object? snfKg = freezed,Object? vlcUploaderCode = freezed,Object? qty = freezed,Object? amount = freezed,Object? snf = freezed,Object? fatKg = freezed,Object? date = freezed,Object? fat = freezed,Object? rejectType = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,vlcUploaderCode: freezed == vlcUploaderCode ? _self.vlcUploaderCode : vlcUploaderCode // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,rejectType: freezed == rejectType ? _self.rejectType : rejectType // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LedgerDashboardItem].
extension LedgerDashboardItemPatterns on LedgerDashboardItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedgerDashboardItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedgerDashboardItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedgerDashboardItem value)  $default,){
final _that = this;
switch (_that) {
case _LedgerDashboardItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedgerDashboardItem value)?  $default,){
final _that = this;
switch (_that) {
case _LedgerDashboardItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Shift')  String? shift, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Vlc Uploader Code')  String? vlcUploaderCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'SNF(%)')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'Date')  String? date, @JsonKey(name: 'FAT(%)')  String? fat, @JsonKey(name: 'Reject_Type')  String? rejectType, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedgerDashboardItem() when $default != null:
return $default(_that.shift,_that.snfKg,_that.vlcUploaderCode,_that.qty,_that.amount,_that.snf,_that.fatKg,_that.date,_that.fat,_that.rejectType,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Shift')  String? shift, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Vlc Uploader Code')  String? vlcUploaderCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'SNF(%)')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'Date')  String? date, @JsonKey(name: 'FAT(%)')  String? fat, @JsonKey(name: 'Reject_Type')  String? rejectType, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _LedgerDashboardItem():
return $default(_that.shift,_that.snfKg,_that.vlcUploaderCode,_that.qty,_that.amount,_that.snf,_that.fatKg,_that.date,_that.fat,_that.rejectType,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Shift')  String? shift, @JsonKey(name: 'SNFKG')  String? snfKg, @JsonKey(name: 'Vlc Uploader Code')  String? vlcUploaderCode, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'SNF(%)')  String? snf, @JsonKey(name: 'FATKG')  String? fatKg, @JsonKey(name: 'Date')  String? date, @JsonKey(name: 'FAT(%)')  String? fat, @JsonKey(name: 'Reject_Type')  String? rejectType, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _LedgerDashboardItem() when $default != null:
return $default(_that.shift,_that.snfKg,_that.vlcUploaderCode,_that.qty,_that.amount,_that.snf,_that.fatKg,_that.date,_that.fat,_that.rejectType,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _LedgerDashboardItem implements LedgerDashboardItem {
  const _LedgerDashboardItem({@JsonKey(name: 'Shift') this.shift, @JsonKey(name: 'SNFKG') this.snfKg, @JsonKey(name: 'Vlc Uploader Code') this.vlcUploaderCode, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'Amount') this.amount, @JsonKey(name: 'SNF(%)') this.snf, @JsonKey(name: 'FATKG') this.fatKg, @JsonKey(name: 'Date') this.date, @JsonKey(name: 'FAT(%)') this.fat, @JsonKey(name: 'Reject_Type') this.rejectType, @JsonKey(name: 'Result') this.result});
  factory _LedgerDashboardItem.fromJson(Map<String, dynamic> json) => _$LedgerDashboardItemFromJson(json);

@override@JsonKey(name: 'Shift') final  String? shift;
@override@JsonKey(name: 'SNFKG') final  String? snfKg;
@override@JsonKey(name: 'Vlc Uploader Code') final  String? vlcUploaderCode;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'Amount') final  String? amount;
@override@JsonKey(name: 'SNF(%)') final  String? snf;
@override@JsonKey(name: 'FATKG') final  String? fatKg;
@override@JsonKey(name: 'Date') final  String? date;
@override@JsonKey(name: 'FAT(%)') final  String? fat;
@override@JsonKey(name: 'Reject_Type') final  String? rejectType;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of LedgerDashboardItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedgerDashboardItemCopyWith<_LedgerDashboardItem> get copyWith => __$LedgerDashboardItemCopyWithImpl<_LedgerDashboardItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LedgerDashboardItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedgerDashboardItem&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.snfKg, snfKg) || other.snfKg == snfKg)&&(identical(other.vlcUploaderCode, vlcUploaderCode) || other.vlcUploaderCode == vlcUploaderCode)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.snf, snf) || other.snf == snf)&&(identical(other.fatKg, fatKg) || other.fatKg == fatKg)&&(identical(other.date, date) || other.date == date)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.rejectType, rejectType) || other.rejectType == rejectType)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shift,snfKg,vlcUploaderCode,qty,amount,snf,fatKg,date,fat,rejectType,result);

@override
String toString() {
  return 'LedgerDashboardItem(shift: $shift, snfKg: $snfKg, vlcUploaderCode: $vlcUploaderCode, qty: $qty, amount: $amount, snf: $snf, fatKg: $fatKg, date: $date, fat: $fat, rejectType: $rejectType, result: $result)';
}


}

/// @nodoc
abstract mixin class _$LedgerDashboardItemCopyWith<$Res> implements $LedgerDashboardItemCopyWith<$Res> {
  factory _$LedgerDashboardItemCopyWith(_LedgerDashboardItem value, $Res Function(_LedgerDashboardItem) _then) = __$LedgerDashboardItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Shift') String? shift,@JsonKey(name: 'SNFKG') String? snfKg,@JsonKey(name: 'Vlc Uploader Code') String? vlcUploaderCode,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'SNF(%)') String? snf,@JsonKey(name: 'FATKG') String? fatKg,@JsonKey(name: 'Date') String? date,@JsonKey(name: 'FAT(%)') String? fat,@JsonKey(name: 'Reject_Type') String? rejectType,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$LedgerDashboardItemCopyWithImpl<$Res>
    implements _$LedgerDashboardItemCopyWith<$Res> {
  __$LedgerDashboardItemCopyWithImpl(this._self, this._then);

  final _LedgerDashboardItem _self;
  final $Res Function(_LedgerDashboardItem) _then;

/// Create a copy of LedgerDashboardItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shift = freezed,Object? snfKg = freezed,Object? vlcUploaderCode = freezed,Object? qty = freezed,Object? amount = freezed,Object? snf = freezed,Object? fatKg = freezed,Object? date = freezed,Object? fat = freezed,Object? rejectType = freezed,Object? result = freezed,}) {
  return _then(_LedgerDashboardItem(
shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as String?,snfKg: freezed == snfKg ? _self.snfKg : snfKg // ignore: cast_nullable_to_non_nullable
as String?,vlcUploaderCode: freezed == vlcUploaderCode ? _self.vlcUploaderCode : vlcUploaderCode // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,snf: freezed == snf ? _self.snf : snf // ignore: cast_nullable_to_non_nullable
as String?,fatKg: freezed == fatKg ? _self.fatKg : fatKg // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,fat: freezed == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as String?,rejectType: freezed == rejectType ? _self.rejectType : rejectType // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
