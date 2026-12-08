// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_care_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerCareResponse {

@JsonKey(name: 'MPData') List<CustomerCareItem>? get items;
/// Create a copy of CustomerCareResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerCareResponseCopyWith<CustomerCareResponse> get copyWith => _$CustomerCareResponseCopyWithImpl<CustomerCareResponse>(this as CustomerCareResponse, _$identity);

  /// Serializes this CustomerCareResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerCareResponse&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'CustomerCareResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class $CustomerCareResponseCopyWith<$Res>  {
  factory $CustomerCareResponseCopyWith(CustomerCareResponse value, $Res Function(CustomerCareResponse) _then) = _$CustomerCareResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MPData') List<CustomerCareItem>? items
});




}
/// @nodoc
class _$CustomerCareResponseCopyWithImpl<$Res>
    implements $CustomerCareResponseCopyWith<$Res> {
  _$CustomerCareResponseCopyWithImpl(this._self, this._then);

  final CustomerCareResponse _self;
  final $Res Function(CustomerCareResponse) _then;

/// Create a copy of CustomerCareResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CustomerCareItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerCareResponse].
extension CustomerCareResponsePatterns on CustomerCareResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerCareResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerCareResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerCareResponse value)  $default,){
final _that = this;
switch (_that) {
case _CustomerCareResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerCareResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerCareResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPData')  List<CustomerCareItem>? items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerCareResponse() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MPData')  List<CustomerCareItem>? items)  $default,) {final _that = this;
switch (_that) {
case _CustomerCareResponse():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MPData')  List<CustomerCareItem>? items)?  $default,) {final _that = this;
switch (_that) {
case _CustomerCareResponse() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _CustomerCareResponse implements CustomerCareResponse {
  const _CustomerCareResponse({@JsonKey(name: 'MPData') final  List<CustomerCareItem>? items}): _items = items;
  factory _CustomerCareResponse.fromJson(Map<String, dynamic> json) => _$CustomerCareResponseFromJson(json);

 final  List<CustomerCareItem>? _items;
@override@JsonKey(name: 'MPData') List<CustomerCareItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of CustomerCareResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerCareResponseCopyWith<_CustomerCareResponse> get copyWith => __$CustomerCareResponseCopyWithImpl<_CustomerCareResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerCareResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerCareResponse&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'CustomerCareResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class _$CustomerCareResponseCopyWith<$Res> implements $CustomerCareResponseCopyWith<$Res> {
  factory _$CustomerCareResponseCopyWith(_CustomerCareResponse value, $Res Function(_CustomerCareResponse) _then) = __$CustomerCareResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MPData') List<CustomerCareItem>? items
});




}
/// @nodoc
class __$CustomerCareResponseCopyWithImpl<$Res>
    implements _$CustomerCareResponseCopyWith<$Res> {
  __$CustomerCareResponseCopyWithImpl(this._self, this._then);

  final _CustomerCareResponse _self;
  final $Res Function(_CustomerCareResponse) _then;

/// Create a copy of CustomerCareResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,}) {
  return _then(_CustomerCareResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CustomerCareItem>?,
  ));
}


}


/// @nodoc
mixin _$CustomerCareItem {

@JsonKey(name: 'CustomerCareNo1') String? get number1;@JsonKey(name: 'CustomerCareNo2') String? get number2;@JsonKey(name: 'CustomerCarePerson1') String? get person1;@JsonKey(name: 'CustomerCarePerson2') String? get person2;@JsonKey(name: 'Result') String? get result;
/// Create a copy of CustomerCareItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerCareItemCopyWith<CustomerCareItem> get copyWith => _$CustomerCareItemCopyWithImpl<CustomerCareItem>(this as CustomerCareItem, _$identity);

  /// Serializes this CustomerCareItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerCareItem&&(identical(other.number1, number1) || other.number1 == number1)&&(identical(other.number2, number2) || other.number2 == number2)&&(identical(other.person1, person1) || other.person1 == person1)&&(identical(other.person2, person2) || other.person2 == person2)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,number1,number2,person1,person2,result);

@override
String toString() {
  return 'CustomerCareItem(number1: $number1, number2: $number2, person1: $person1, person2: $person2, result: $result)';
}


}

/// @nodoc
abstract mixin class $CustomerCareItemCopyWith<$Res>  {
  factory $CustomerCareItemCopyWith(CustomerCareItem value, $Res Function(CustomerCareItem) _then) = _$CustomerCareItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'CustomerCareNo1') String? number1,@JsonKey(name: 'CustomerCareNo2') String? number2,@JsonKey(name: 'CustomerCarePerson1') String? person1,@JsonKey(name: 'CustomerCarePerson2') String? person2,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$CustomerCareItemCopyWithImpl<$Res>
    implements $CustomerCareItemCopyWith<$Res> {
  _$CustomerCareItemCopyWithImpl(this._self, this._then);

  final CustomerCareItem _self;
  final $Res Function(CustomerCareItem) _then;

/// Create a copy of CustomerCareItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? number1 = freezed,Object? number2 = freezed,Object? person1 = freezed,Object? person2 = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
number1: freezed == number1 ? _self.number1 : number1 // ignore: cast_nullable_to_non_nullable
as String?,number2: freezed == number2 ? _self.number2 : number2 // ignore: cast_nullable_to_non_nullable
as String?,person1: freezed == person1 ? _self.person1 : person1 // ignore: cast_nullable_to_non_nullable
as String?,person2: freezed == person2 ? _self.person2 : person2 // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerCareItem].
extension CustomerCareItemPatterns on CustomerCareItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerCareItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerCareItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerCareItem value)  $default,){
final _that = this;
switch (_that) {
case _CustomerCareItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerCareItem value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerCareItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'CustomerCareNo1')  String? number1, @JsonKey(name: 'CustomerCareNo2')  String? number2, @JsonKey(name: 'CustomerCarePerson1')  String? person1, @JsonKey(name: 'CustomerCarePerson2')  String? person2, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerCareItem() when $default != null:
return $default(_that.number1,_that.number2,_that.person1,_that.person2,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'CustomerCareNo1')  String? number1, @JsonKey(name: 'CustomerCareNo2')  String? number2, @JsonKey(name: 'CustomerCarePerson1')  String? person1, @JsonKey(name: 'CustomerCarePerson2')  String? person2, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _CustomerCareItem():
return $default(_that.number1,_that.number2,_that.person1,_that.person2,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'CustomerCareNo1')  String? number1, @JsonKey(name: 'CustomerCareNo2')  String? number2, @JsonKey(name: 'CustomerCarePerson1')  String? person1, @JsonKey(name: 'CustomerCarePerson2')  String? person2, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _CustomerCareItem() when $default != null:
return $default(_that.number1,_that.number2,_that.person1,_that.person2,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _CustomerCareItem implements CustomerCareItem {
  const _CustomerCareItem({@JsonKey(name: 'CustomerCareNo1') this.number1, @JsonKey(name: 'CustomerCareNo2') this.number2, @JsonKey(name: 'CustomerCarePerson1') this.person1, @JsonKey(name: 'CustomerCarePerson2') this.person2, @JsonKey(name: 'Result') this.result});
  factory _CustomerCareItem.fromJson(Map<String, dynamic> json) => _$CustomerCareItemFromJson(json);

@override@JsonKey(name: 'CustomerCareNo1') final  String? number1;
@override@JsonKey(name: 'CustomerCareNo2') final  String? number2;
@override@JsonKey(name: 'CustomerCarePerson1') final  String? person1;
@override@JsonKey(name: 'CustomerCarePerson2') final  String? person2;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of CustomerCareItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerCareItemCopyWith<_CustomerCareItem> get copyWith => __$CustomerCareItemCopyWithImpl<_CustomerCareItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerCareItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerCareItem&&(identical(other.number1, number1) || other.number1 == number1)&&(identical(other.number2, number2) || other.number2 == number2)&&(identical(other.person1, person1) || other.person1 == person1)&&(identical(other.person2, person2) || other.person2 == person2)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,number1,number2,person1,person2,result);

@override
String toString() {
  return 'CustomerCareItem(number1: $number1, number2: $number2, person1: $person1, person2: $person2, result: $result)';
}


}

/// @nodoc
abstract mixin class _$CustomerCareItemCopyWith<$Res> implements $CustomerCareItemCopyWith<$Res> {
  factory _$CustomerCareItemCopyWith(_CustomerCareItem value, $Res Function(_CustomerCareItem) _then) = __$CustomerCareItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'CustomerCareNo1') String? number1,@JsonKey(name: 'CustomerCareNo2') String? number2,@JsonKey(name: 'CustomerCarePerson1') String? person1,@JsonKey(name: 'CustomerCarePerson2') String? person2,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$CustomerCareItemCopyWithImpl<$Res>
    implements _$CustomerCareItemCopyWith<$Res> {
  __$CustomerCareItemCopyWithImpl(this._self, this._then);

  final _CustomerCareItem _self;
  final $Res Function(_CustomerCareItem) _then;

/// Create a copy of CustomerCareItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? number1 = freezed,Object? number2 = freezed,Object? person1 = freezed,Object? person2 = freezed,Object? result = freezed,}) {
  return _then(_CustomerCareItem(
number1: freezed == number1 ? _self.number1 : number1 // ignore: cast_nullable_to_non_nullable
as String?,number2: freezed == number2 ? _self.number2 : number2 // ignore: cast_nullable_to_non_nullable
as String?,person1: freezed == person1 ? _self.person1 : person1 // ignore: cast_nullable_to_non_nullable
as String?,person2: freezed == person2 ? _self.person2 : person2 // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
