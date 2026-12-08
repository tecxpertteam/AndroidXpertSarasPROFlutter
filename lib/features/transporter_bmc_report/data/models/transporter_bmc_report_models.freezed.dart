// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transporter_bmc_report_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransporterRouteResponse {

@JsonKey(name: 'MilkcollectionBMCGetBulkRoute') List<TransporterRouteItem>? get routes;
/// Create a copy of TransporterRouteResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransporterRouteResponseCopyWith<TransporterRouteResponse> get copyWith => _$TransporterRouteResponseCopyWithImpl<TransporterRouteResponse>(this as TransporterRouteResponse, _$identity);

  /// Serializes this TransporterRouteResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransporterRouteResponse&&const DeepCollectionEquality().equals(other.routes, routes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(routes));

@override
String toString() {
  return 'TransporterRouteResponse(routes: $routes)';
}


}

/// @nodoc
abstract mixin class $TransporterRouteResponseCopyWith<$Res>  {
  factory $TransporterRouteResponseCopyWith(TransporterRouteResponse value, $Res Function(TransporterRouteResponse) _then) = _$TransporterRouteResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCGetBulkRoute') List<TransporterRouteItem>? routes
});




}
/// @nodoc
class _$TransporterRouteResponseCopyWithImpl<$Res>
    implements $TransporterRouteResponseCopyWith<$Res> {
  _$TransporterRouteResponseCopyWithImpl(this._self, this._then);

  final TransporterRouteResponse _self;
  final $Res Function(TransporterRouteResponse) _then;

/// Create a copy of TransporterRouteResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? routes = freezed,}) {
  return _then(_self.copyWith(
routes: freezed == routes ? _self.routes : routes // ignore: cast_nullable_to_non_nullable
as List<TransporterRouteItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransporterRouteResponse].
extension TransporterRouteResponsePatterns on TransporterRouteResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransporterRouteResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransporterRouteResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransporterRouteResponse value)  $default,){
final _that = this;
switch (_that) {
case _TransporterRouteResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransporterRouteResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TransporterRouteResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCGetBulkRoute')  List<TransporterRouteItem>? routes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransporterRouteResponse() when $default != null:
return $default(_that.routes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCGetBulkRoute')  List<TransporterRouteItem>? routes)  $default,) {final _that = this;
switch (_that) {
case _TransporterRouteResponse():
return $default(_that.routes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MilkcollectionBMCGetBulkRoute')  List<TransporterRouteItem>? routes)?  $default,) {final _that = this;
switch (_that) {
case _TransporterRouteResponse() when $default != null:
return $default(_that.routes);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TransporterRouteResponse implements TransporterRouteResponse {
  const _TransporterRouteResponse({@JsonKey(name: 'MilkcollectionBMCGetBulkRoute') final  List<TransporterRouteItem>? routes}): _routes = routes;
  factory _TransporterRouteResponse.fromJson(Map<String, dynamic> json) => _$TransporterRouteResponseFromJson(json);

 final  List<TransporterRouteItem>? _routes;
@override@JsonKey(name: 'MilkcollectionBMCGetBulkRoute') List<TransporterRouteItem>? get routes {
  final value = _routes;
  if (value == null) return null;
  if (_routes is EqualUnmodifiableListView) return _routes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TransporterRouteResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransporterRouteResponseCopyWith<_TransporterRouteResponse> get copyWith => __$TransporterRouteResponseCopyWithImpl<_TransporterRouteResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransporterRouteResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransporterRouteResponse&&const DeepCollectionEquality().equals(other._routes, _routes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_routes));

@override
String toString() {
  return 'TransporterRouteResponse(routes: $routes)';
}


}

/// @nodoc
abstract mixin class _$TransporterRouteResponseCopyWith<$Res> implements $TransporterRouteResponseCopyWith<$Res> {
  factory _$TransporterRouteResponseCopyWith(_TransporterRouteResponse value, $Res Function(_TransporterRouteResponse) _then) = __$TransporterRouteResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCGetBulkRoute') List<TransporterRouteItem>? routes
});




}
/// @nodoc
class __$TransporterRouteResponseCopyWithImpl<$Res>
    implements _$TransporterRouteResponseCopyWith<$Res> {
  __$TransporterRouteResponseCopyWithImpl(this._self, this._then);

  final _TransporterRouteResponse _self;
  final $Res Function(_TransporterRouteResponse) _then;

/// Create a copy of TransporterRouteResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? routes = freezed,}) {
  return _then(_TransporterRouteResponse(
routes: freezed == routes ? _self._routes : routes // ignore: cast_nullable_to_non_nullable
as List<TransporterRouteItem>?,
  ));
}


}


/// @nodoc
mixin _$TransporterRouteItem {

@JsonKey(name: 'Code') String? get code;@JsonKey(name: 'Name') String? get name;@JsonKey(name: 'Result') String? get result;
/// Create a copy of TransporterRouteItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransporterRouteItemCopyWith<TransporterRouteItem> get copyWith => _$TransporterRouteItemCopyWithImpl<TransporterRouteItem>(this as TransporterRouteItem, _$identity);

  /// Serializes this TransporterRouteItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransporterRouteItem&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,name,result);

@override
String toString() {
  return 'TransporterRouteItem(code: $code, name: $name, result: $result)';
}


}

/// @nodoc
abstract mixin class $TransporterRouteItemCopyWith<$Res>  {
  factory $TransporterRouteItemCopyWith(TransporterRouteItem value, $Res Function(TransporterRouteItem) _then) = _$TransporterRouteItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$TransporterRouteItemCopyWithImpl<$Res>
    implements $TransporterRouteItemCopyWith<$Res> {
  _$TransporterRouteItemCopyWithImpl(this._self, this._then);

  final TransporterRouteItem _self;
  final $Res Function(TransporterRouteItem) _then;

/// Create a copy of TransporterRouteItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? name = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransporterRouteItem].
extension TransporterRouteItemPatterns on TransporterRouteItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransporterRouteItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransporterRouteItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransporterRouteItem value)  $default,){
final _that = this;
switch (_that) {
case _TransporterRouteItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransporterRouteItem value)?  $default,){
final _that = this;
switch (_that) {
case _TransporterRouteItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransporterRouteItem() when $default != null:
return $default(_that.code,_that.name,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _TransporterRouteItem():
return $default(_that.code,_that.name,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Code')  String? code, @JsonKey(name: 'Name')  String? name, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _TransporterRouteItem() when $default != null:
return $default(_that.code,_that.name,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TransporterRouteItem implements TransporterRouteItem {
  const _TransporterRouteItem({@JsonKey(name: 'Code') this.code, @JsonKey(name: 'Name') this.name, @JsonKey(name: 'Result') this.result});
  factory _TransporterRouteItem.fromJson(Map<String, dynamic> json) => _$TransporterRouteItemFromJson(json);

@override@JsonKey(name: 'Code') final  String? code;
@override@JsonKey(name: 'Name') final  String? name;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of TransporterRouteItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransporterRouteItemCopyWith<_TransporterRouteItem> get copyWith => __$TransporterRouteItemCopyWithImpl<_TransporterRouteItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransporterRouteItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransporterRouteItem&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,name,result);

@override
String toString() {
  return 'TransporterRouteItem(code: $code, name: $name, result: $result)';
}


}

/// @nodoc
abstract mixin class _$TransporterRouteItemCopyWith<$Res> implements $TransporterRouteItemCopyWith<$Res> {
  factory _$TransporterRouteItemCopyWith(_TransporterRouteItem value, $Res Function(_TransporterRouteItem) _then) = __$TransporterRouteItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Code') String? code,@JsonKey(name: 'Name') String? name,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$TransporterRouteItemCopyWithImpl<$Res>
    implements _$TransporterRouteItemCopyWith<$Res> {
  __$TransporterRouteItemCopyWithImpl(this._self, this._then);

  final _TransporterRouteItem _self;
  final $Res Function(_TransporterRouteItem) _then;

/// Create a copy of TransporterRouteItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? name = freezed,Object? result = freezed,}) {
  return _then(_TransporterRouteItem(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TransporterTripResponse {

@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip') List<TransporterTripRow>? get rows;
/// Create a copy of TransporterTripResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransporterTripResponseCopyWith<TransporterTripResponse> get copyWith => _$TransporterTripResponseCopyWithImpl<TransporterTripResponse>(this as TransporterTripResponse, _$identity);

  /// Serializes this TransporterTripResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransporterTripResponse&&const DeepCollectionEquality().equals(other.rows, rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows));

@override
String toString() {
  return 'TransporterTripResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class $TransporterTripResponseCopyWith<$Res>  {
  factory $TransporterTripResponseCopyWith(TransporterTripResponse value, $Res Function(TransporterTripResponse) _then) = _$TransporterTripResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip') List<TransporterTripRow>? rows
});




}
/// @nodoc
class _$TransporterTripResponseCopyWithImpl<$Res>
    implements $TransporterTripResponseCopyWith<$Res> {
  _$TransporterTripResponseCopyWithImpl(this._self, this._then);

  final TransporterTripResponse _self;
  final $Res Function(TransporterTripResponse) _then;

/// Create a copy of TransporterTripResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<TransporterTripRow>?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransporterTripResponse].
extension TransporterTripResponsePatterns on TransporterTripResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransporterTripResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransporterTripResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransporterTripResponse value)  $default,){
final _that = this;
switch (_that) {
case _TransporterTripResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransporterTripResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TransporterTripResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip')  List<TransporterTripRow>? rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransporterTripResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip')  List<TransporterTripRow>? rows)  $default,) {final _that = this;
switch (_that) {
case _TransporterTripResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip')  List<TransporterTripRow>? rows)?  $default,) {final _that = this;
switch (_that) {
case _TransporterTripResponse() when $default != null:
return $default(_that.rows);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TransporterTripResponse implements TransporterTripResponse {
  const _TransporterTripResponse({@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip') final  List<TransporterTripRow>? rows}): _rows = rows;
  factory _TransporterTripResponse.fromJson(Map<String, dynamic> json) => _$TransporterTripResponseFromJson(json);

 final  List<TransporterTripRow>? _rows;
@override@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip') List<TransporterTripRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TransporterTripResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransporterTripResponseCopyWith<_TransporterTripResponse> get copyWith => __$TransporterTripResponseCopyWithImpl<_TransporterTripResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransporterTripResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransporterTripResponse&&const DeepCollectionEquality().equals(other._rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'TransporterTripResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$TransporterTripResponseCopyWith<$Res> implements $TransporterTripResponseCopyWith<$Res> {
  factory _$TransporterTripResponseCopyWith(_TransporterTripResponse value, $Res Function(_TransporterTripResponse) _then) = __$TransporterTripResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MilkcollectionBMCDCSGetRegisterTrip') List<TransporterTripRow>? rows
});




}
/// @nodoc
class __$TransporterTripResponseCopyWithImpl<$Res>
    implements _$TransporterTripResponseCopyWith<$Res> {
  __$TransporterTripResponseCopyWithImpl(this._self, this._then);

  final _TransporterTripResponse _self;
  final $Res Function(_TransporterTripResponse) _then;

/// Create a copy of TransporterTripResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,}) {
  return _then(_TransporterTripResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<TransporterTripRow>?,
  ));
}


}


/// @nodoc
mixin _$TransporterTripRow {

@JsonKey(name: 'Route_Code') String? get routeCode;@JsonKey(name: 'Arrive_Time') String? get arriveTime;@JsonKey(name: 'Gaze_Reading') String? get gazeReading;@JsonKey(name: 'Mcc_Code_VLC_Uploader') String? get mccCodeUploader;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'ROUTE_NAME') String? get routeName;@JsonKey(name: 'Dispatch_Time') String? get dispatchTime;@JsonKey(name: 'Vehicle_No') String? get vehicleNo;@JsonKey(name: 'IDate') String? get date;@JsonKey(name: 'MCC_NAME') String? get mccName;@JsonKey(name: 'Temp') String? get temp;@JsonKey(name: 'Trip_No') String? get tripNo;@JsonKey(name: 'MCC_Code') String? get mccCode;@JsonKey(name: 'SNO') String? get sno;@JsonKey(name: 'Qty') String? get qty;@JsonKey(name: 'Sample_No') String? get sampleNo;@JsonKey(name: 'Last_BMC_Seal_No') String? get lastBmcSealNo;
/// Create a copy of TransporterTripRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransporterTripRowCopyWith<TransporterTripRow> get copyWith => _$TransporterTripRowCopyWithImpl<TransporterTripRow>(this as TransporterTripRow, _$identity);

  /// Serializes this TransporterTripRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransporterTripRow&&(identical(other.routeCode, routeCode) || other.routeCode == routeCode)&&(identical(other.arriveTime, arriveTime) || other.arriveTime == arriveTime)&&(identical(other.gazeReading, gazeReading) || other.gazeReading == gazeReading)&&(identical(other.mccCodeUploader, mccCodeUploader) || other.mccCodeUploader == mccCodeUploader)&&(identical(other.result, result) || other.result == result)&&(identical(other.routeName, routeName) || other.routeName == routeName)&&(identical(other.dispatchTime, dispatchTime) || other.dispatchTime == dispatchTime)&&(identical(other.vehicleNo, vehicleNo) || other.vehicleNo == vehicleNo)&&(identical(other.date, date) || other.date == date)&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.tripNo, tripNo) || other.tripNo == tripNo)&&(identical(other.mccCode, mccCode) || other.mccCode == mccCode)&&(identical(other.sno, sno) || other.sno == sno)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.sampleNo, sampleNo) || other.sampleNo == sampleNo)&&(identical(other.lastBmcSealNo, lastBmcSealNo) || other.lastBmcSealNo == lastBmcSealNo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,routeCode,arriveTime,gazeReading,mccCodeUploader,result,routeName,dispatchTime,vehicleNo,date,mccName,temp,tripNo,mccCode,sno,qty,sampleNo,lastBmcSealNo);

@override
String toString() {
  return 'TransporterTripRow(routeCode: $routeCode, arriveTime: $arriveTime, gazeReading: $gazeReading, mccCodeUploader: $mccCodeUploader, result: $result, routeName: $routeName, dispatchTime: $dispatchTime, vehicleNo: $vehicleNo, date: $date, mccName: $mccName, temp: $temp, tripNo: $tripNo, mccCode: $mccCode, sno: $sno, qty: $qty, sampleNo: $sampleNo, lastBmcSealNo: $lastBmcSealNo)';
}


}

/// @nodoc
abstract mixin class $TransporterTripRowCopyWith<$Res>  {
  factory $TransporterTripRowCopyWith(TransporterTripRow value, $Res Function(TransporterTripRow) _then) = _$TransporterTripRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Route_Code') String? routeCode,@JsonKey(name: 'Arrive_Time') String? arriveTime,@JsonKey(name: 'Gaze_Reading') String? gazeReading,@JsonKey(name: 'Mcc_Code_VLC_Uploader') String? mccCodeUploader,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ROUTE_NAME') String? routeName,@JsonKey(name: 'Dispatch_Time') String? dispatchTime,@JsonKey(name: 'Vehicle_No') String? vehicleNo,@JsonKey(name: 'IDate') String? date,@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'Temp') String? temp,@JsonKey(name: 'Trip_No') String? tripNo,@JsonKey(name: 'MCC_Code') String? mccCode,@JsonKey(name: 'SNO') String? sno,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Sample_No') String? sampleNo,@JsonKey(name: 'Last_BMC_Seal_No') String? lastBmcSealNo
});




}
/// @nodoc
class _$TransporterTripRowCopyWithImpl<$Res>
    implements $TransporterTripRowCopyWith<$Res> {
  _$TransporterTripRowCopyWithImpl(this._self, this._then);

  final TransporterTripRow _self;
  final $Res Function(TransporterTripRow) _then;

/// Create a copy of TransporterTripRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? routeCode = freezed,Object? arriveTime = freezed,Object? gazeReading = freezed,Object? mccCodeUploader = freezed,Object? result = freezed,Object? routeName = freezed,Object? dispatchTime = freezed,Object? vehicleNo = freezed,Object? date = freezed,Object? mccName = freezed,Object? temp = freezed,Object? tripNo = freezed,Object? mccCode = freezed,Object? sno = freezed,Object? qty = freezed,Object? sampleNo = freezed,Object? lastBmcSealNo = freezed,}) {
  return _then(_self.copyWith(
routeCode: freezed == routeCode ? _self.routeCode : routeCode // ignore: cast_nullable_to_non_nullable
as String?,arriveTime: freezed == arriveTime ? _self.arriveTime : arriveTime // ignore: cast_nullable_to_non_nullable
as String?,gazeReading: freezed == gazeReading ? _self.gazeReading : gazeReading // ignore: cast_nullable_to_non_nullable
as String?,mccCodeUploader: freezed == mccCodeUploader ? _self.mccCodeUploader : mccCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,routeName: freezed == routeName ? _self.routeName : routeName // ignore: cast_nullable_to_non_nullable
as String?,dispatchTime: freezed == dispatchTime ? _self.dispatchTime : dispatchTime // ignore: cast_nullable_to_non_nullable
as String?,vehicleNo: freezed == vehicleNo ? _self.vehicleNo : vehicleNo // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,temp: freezed == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as String?,tripNo: freezed == tripNo ? _self.tripNo : tripNo // ignore: cast_nullable_to_non_nullable
as String?,mccCode: freezed == mccCode ? _self.mccCode : mccCode // ignore: cast_nullable_to_non_nullable
as String?,sno: freezed == sno ? _self.sno : sno // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,sampleNo: freezed == sampleNo ? _self.sampleNo : sampleNo // ignore: cast_nullable_to_non_nullable
as String?,lastBmcSealNo: freezed == lastBmcSealNo ? _self.lastBmcSealNo : lastBmcSealNo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransporterTripRow].
extension TransporterTripRowPatterns on TransporterTripRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransporterTripRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransporterTripRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransporterTripRow value)  $default,){
final _that = this;
switch (_that) {
case _TransporterTripRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransporterTripRow value)?  $default,){
final _that = this;
switch (_that) {
case _TransporterTripRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Route_Code')  String? routeCode, @JsonKey(name: 'Arrive_Time')  String? arriveTime, @JsonKey(name: 'Gaze_Reading')  String? gazeReading, @JsonKey(name: 'Mcc_Code_VLC_Uploader')  String? mccCodeUploader, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ROUTE_NAME')  String? routeName, @JsonKey(name: 'Dispatch_Time')  String? dispatchTime, @JsonKey(name: 'Vehicle_No')  String? vehicleNo, @JsonKey(name: 'IDate')  String? date, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'SNO')  String? sno, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'Last_BMC_Seal_No')  String? lastBmcSealNo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransporterTripRow() when $default != null:
return $default(_that.routeCode,_that.arriveTime,_that.gazeReading,_that.mccCodeUploader,_that.result,_that.routeName,_that.dispatchTime,_that.vehicleNo,_that.date,_that.mccName,_that.temp,_that.tripNo,_that.mccCode,_that.sno,_that.qty,_that.sampleNo,_that.lastBmcSealNo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Route_Code')  String? routeCode, @JsonKey(name: 'Arrive_Time')  String? arriveTime, @JsonKey(name: 'Gaze_Reading')  String? gazeReading, @JsonKey(name: 'Mcc_Code_VLC_Uploader')  String? mccCodeUploader, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ROUTE_NAME')  String? routeName, @JsonKey(name: 'Dispatch_Time')  String? dispatchTime, @JsonKey(name: 'Vehicle_No')  String? vehicleNo, @JsonKey(name: 'IDate')  String? date, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'SNO')  String? sno, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'Last_BMC_Seal_No')  String? lastBmcSealNo)  $default,) {final _that = this;
switch (_that) {
case _TransporterTripRow():
return $default(_that.routeCode,_that.arriveTime,_that.gazeReading,_that.mccCodeUploader,_that.result,_that.routeName,_that.dispatchTime,_that.vehicleNo,_that.date,_that.mccName,_that.temp,_that.tripNo,_that.mccCode,_that.sno,_that.qty,_that.sampleNo,_that.lastBmcSealNo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Route_Code')  String? routeCode, @JsonKey(name: 'Arrive_Time')  String? arriveTime, @JsonKey(name: 'Gaze_Reading')  String? gazeReading, @JsonKey(name: 'Mcc_Code_VLC_Uploader')  String? mccCodeUploader, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'ROUTE_NAME')  String? routeName, @JsonKey(name: 'Dispatch_Time')  String? dispatchTime, @JsonKey(name: 'Vehicle_No')  String? vehicleNo, @JsonKey(name: 'IDate')  String? date, @JsonKey(name: 'MCC_NAME')  String? mccName, @JsonKey(name: 'Temp')  String? temp, @JsonKey(name: 'Trip_No')  String? tripNo, @JsonKey(name: 'MCC_Code')  String? mccCode, @JsonKey(name: 'SNO')  String? sno, @JsonKey(name: 'Qty')  String? qty, @JsonKey(name: 'Sample_No')  String? sampleNo, @JsonKey(name: 'Last_BMC_Seal_No')  String? lastBmcSealNo)?  $default,) {final _that = this;
switch (_that) {
case _TransporterTripRow() when $default != null:
return $default(_that.routeCode,_that.arriveTime,_that.gazeReading,_that.mccCodeUploader,_that.result,_that.routeName,_that.dispatchTime,_that.vehicleNo,_that.date,_that.mccName,_that.temp,_that.tripNo,_that.mccCode,_that.sno,_that.qty,_that.sampleNo,_that.lastBmcSealNo);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TransporterTripRow implements TransporterTripRow {
  const _TransporterTripRow({@JsonKey(name: 'Route_Code') this.routeCode, @JsonKey(name: 'Arrive_Time') this.arriveTime, @JsonKey(name: 'Gaze_Reading') this.gazeReading, @JsonKey(name: 'Mcc_Code_VLC_Uploader') this.mccCodeUploader, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'ROUTE_NAME') this.routeName, @JsonKey(name: 'Dispatch_Time') this.dispatchTime, @JsonKey(name: 'Vehicle_No') this.vehicleNo, @JsonKey(name: 'IDate') this.date, @JsonKey(name: 'MCC_NAME') this.mccName, @JsonKey(name: 'Temp') this.temp, @JsonKey(name: 'Trip_No') this.tripNo, @JsonKey(name: 'MCC_Code') this.mccCode, @JsonKey(name: 'SNO') this.sno, @JsonKey(name: 'Qty') this.qty, @JsonKey(name: 'Sample_No') this.sampleNo, @JsonKey(name: 'Last_BMC_Seal_No') this.lastBmcSealNo});
  factory _TransporterTripRow.fromJson(Map<String, dynamic> json) => _$TransporterTripRowFromJson(json);

@override@JsonKey(name: 'Route_Code') final  String? routeCode;
@override@JsonKey(name: 'Arrive_Time') final  String? arriveTime;
@override@JsonKey(name: 'Gaze_Reading') final  String? gazeReading;
@override@JsonKey(name: 'Mcc_Code_VLC_Uploader') final  String? mccCodeUploader;
@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'ROUTE_NAME') final  String? routeName;
@override@JsonKey(name: 'Dispatch_Time') final  String? dispatchTime;
@override@JsonKey(name: 'Vehicle_No') final  String? vehicleNo;
@override@JsonKey(name: 'IDate') final  String? date;
@override@JsonKey(name: 'MCC_NAME') final  String? mccName;
@override@JsonKey(name: 'Temp') final  String? temp;
@override@JsonKey(name: 'Trip_No') final  String? tripNo;
@override@JsonKey(name: 'MCC_Code') final  String? mccCode;
@override@JsonKey(name: 'SNO') final  String? sno;
@override@JsonKey(name: 'Qty') final  String? qty;
@override@JsonKey(name: 'Sample_No') final  String? sampleNo;
@override@JsonKey(name: 'Last_BMC_Seal_No') final  String? lastBmcSealNo;

/// Create a copy of TransporterTripRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransporterTripRowCopyWith<_TransporterTripRow> get copyWith => __$TransporterTripRowCopyWithImpl<_TransporterTripRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransporterTripRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransporterTripRow&&(identical(other.routeCode, routeCode) || other.routeCode == routeCode)&&(identical(other.arriveTime, arriveTime) || other.arriveTime == arriveTime)&&(identical(other.gazeReading, gazeReading) || other.gazeReading == gazeReading)&&(identical(other.mccCodeUploader, mccCodeUploader) || other.mccCodeUploader == mccCodeUploader)&&(identical(other.result, result) || other.result == result)&&(identical(other.routeName, routeName) || other.routeName == routeName)&&(identical(other.dispatchTime, dispatchTime) || other.dispatchTime == dispatchTime)&&(identical(other.vehicleNo, vehicleNo) || other.vehicleNo == vehicleNo)&&(identical(other.date, date) || other.date == date)&&(identical(other.mccName, mccName) || other.mccName == mccName)&&(identical(other.temp, temp) || other.temp == temp)&&(identical(other.tripNo, tripNo) || other.tripNo == tripNo)&&(identical(other.mccCode, mccCode) || other.mccCode == mccCode)&&(identical(other.sno, sno) || other.sno == sno)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.sampleNo, sampleNo) || other.sampleNo == sampleNo)&&(identical(other.lastBmcSealNo, lastBmcSealNo) || other.lastBmcSealNo == lastBmcSealNo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,routeCode,arriveTime,gazeReading,mccCodeUploader,result,routeName,dispatchTime,vehicleNo,date,mccName,temp,tripNo,mccCode,sno,qty,sampleNo,lastBmcSealNo);

@override
String toString() {
  return 'TransporterTripRow(routeCode: $routeCode, arriveTime: $arriveTime, gazeReading: $gazeReading, mccCodeUploader: $mccCodeUploader, result: $result, routeName: $routeName, dispatchTime: $dispatchTime, vehicleNo: $vehicleNo, date: $date, mccName: $mccName, temp: $temp, tripNo: $tripNo, mccCode: $mccCode, sno: $sno, qty: $qty, sampleNo: $sampleNo, lastBmcSealNo: $lastBmcSealNo)';
}


}

/// @nodoc
abstract mixin class _$TransporterTripRowCopyWith<$Res> implements $TransporterTripRowCopyWith<$Res> {
  factory _$TransporterTripRowCopyWith(_TransporterTripRow value, $Res Function(_TransporterTripRow) _then) = __$TransporterTripRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Route_Code') String? routeCode,@JsonKey(name: 'Arrive_Time') String? arriveTime,@JsonKey(name: 'Gaze_Reading') String? gazeReading,@JsonKey(name: 'Mcc_Code_VLC_Uploader') String? mccCodeUploader,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'ROUTE_NAME') String? routeName,@JsonKey(name: 'Dispatch_Time') String? dispatchTime,@JsonKey(name: 'Vehicle_No') String? vehicleNo,@JsonKey(name: 'IDate') String? date,@JsonKey(name: 'MCC_NAME') String? mccName,@JsonKey(name: 'Temp') String? temp,@JsonKey(name: 'Trip_No') String? tripNo,@JsonKey(name: 'MCC_Code') String? mccCode,@JsonKey(name: 'SNO') String? sno,@JsonKey(name: 'Qty') String? qty,@JsonKey(name: 'Sample_No') String? sampleNo,@JsonKey(name: 'Last_BMC_Seal_No') String? lastBmcSealNo
});




}
/// @nodoc
class __$TransporterTripRowCopyWithImpl<$Res>
    implements _$TransporterTripRowCopyWith<$Res> {
  __$TransporterTripRowCopyWithImpl(this._self, this._then);

  final _TransporterTripRow _self;
  final $Res Function(_TransporterTripRow) _then;

/// Create a copy of TransporterTripRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? routeCode = freezed,Object? arriveTime = freezed,Object? gazeReading = freezed,Object? mccCodeUploader = freezed,Object? result = freezed,Object? routeName = freezed,Object? dispatchTime = freezed,Object? vehicleNo = freezed,Object? date = freezed,Object? mccName = freezed,Object? temp = freezed,Object? tripNo = freezed,Object? mccCode = freezed,Object? sno = freezed,Object? qty = freezed,Object? sampleNo = freezed,Object? lastBmcSealNo = freezed,}) {
  return _then(_TransporterTripRow(
routeCode: freezed == routeCode ? _self.routeCode : routeCode // ignore: cast_nullable_to_non_nullable
as String?,arriveTime: freezed == arriveTime ? _self.arriveTime : arriveTime // ignore: cast_nullable_to_non_nullable
as String?,gazeReading: freezed == gazeReading ? _self.gazeReading : gazeReading // ignore: cast_nullable_to_non_nullable
as String?,mccCodeUploader: freezed == mccCodeUploader ? _self.mccCodeUploader : mccCodeUploader // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,routeName: freezed == routeName ? _self.routeName : routeName // ignore: cast_nullable_to_non_nullable
as String?,dispatchTime: freezed == dispatchTime ? _self.dispatchTime : dispatchTime // ignore: cast_nullable_to_non_nullable
as String?,vehicleNo: freezed == vehicleNo ? _self.vehicleNo : vehicleNo // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,mccName: freezed == mccName ? _self.mccName : mccName // ignore: cast_nullable_to_non_nullable
as String?,temp: freezed == temp ? _self.temp : temp // ignore: cast_nullable_to_non_nullable
as String?,tripNo: freezed == tripNo ? _self.tripNo : tripNo // ignore: cast_nullable_to_non_nullable
as String?,mccCode: freezed == mccCode ? _self.mccCode : mccCode // ignore: cast_nullable_to_non_nullable
as String?,sno: freezed == sno ? _self.sno : sno // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as String?,sampleNo: freezed == sampleNo ? _self.sampleNo : sampleNo // ignore: cast_nullable_to_non_nullable
as String?,lastBmcSealNo: freezed == lastBmcSealNo ? _self.lastBmcSealNo : lastBmcSealNo // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
