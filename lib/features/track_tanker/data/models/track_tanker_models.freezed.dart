// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_tanker_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrackTankerLocationResponse {

@JsonKey(name: 'result') String? get result;@JsonKey(name: 'GetTankerLocation') List<TrackTankerLocationItem>? get points;
/// Create a copy of TrackTankerLocationResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackTankerLocationResponseCopyWith<TrackTankerLocationResponse> get copyWith => _$TrackTankerLocationResponseCopyWithImpl<TrackTankerLocationResponse>(this as TrackTankerLocationResponse, _$identity);

  /// Serializes this TrackTankerLocationResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackTankerLocationResponse&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other.points, points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(points));

@override
String toString() {
  return 'TrackTankerLocationResponse(result: $result, points: $points)';
}


}

/// @nodoc
abstract mixin class $TrackTankerLocationResponseCopyWith<$Res>  {
  factory $TrackTankerLocationResponseCopyWith(TrackTankerLocationResponse value, $Res Function(TrackTankerLocationResponse) _then) = _$TrackTankerLocationResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'result') String? result,@JsonKey(name: 'GetTankerLocation') List<TrackTankerLocationItem>? points
});




}
/// @nodoc
class _$TrackTankerLocationResponseCopyWithImpl<$Res>
    implements $TrackTankerLocationResponseCopyWith<$Res> {
  _$TrackTankerLocationResponseCopyWithImpl(this._self, this._then);

  final TrackTankerLocationResponse _self;
  final $Res Function(TrackTankerLocationResponse) _then;

/// Create a copy of TrackTankerLocationResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? points = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,points: freezed == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as List<TrackTankerLocationItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackTankerLocationResponse].
extension TrackTankerLocationResponsePatterns on TrackTankerLocationResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackTankerLocationResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackTankerLocationResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackTankerLocationResponse value)  $default,){
final _that = this;
switch (_that) {
case _TrackTankerLocationResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackTankerLocationResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TrackTankerLocationResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'result')  String? result, @JsonKey(name: 'GetTankerLocation')  List<TrackTankerLocationItem>? points)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackTankerLocationResponse() when $default != null:
return $default(_that.result,_that.points);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'result')  String? result, @JsonKey(name: 'GetTankerLocation')  List<TrackTankerLocationItem>? points)  $default,) {final _that = this;
switch (_that) {
case _TrackTankerLocationResponse():
return $default(_that.result,_that.points);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'result')  String? result, @JsonKey(name: 'GetTankerLocation')  List<TrackTankerLocationItem>? points)?  $default,) {final _that = this;
switch (_that) {
case _TrackTankerLocationResponse() when $default != null:
return $default(_that.result,_that.points);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TrackTankerLocationResponse implements TrackTankerLocationResponse {
  const _TrackTankerLocationResponse({@JsonKey(name: 'result') this.result, @JsonKey(name: 'GetTankerLocation') final  List<TrackTankerLocationItem>? points}): _points = points;
  factory _TrackTankerLocationResponse.fromJson(Map<String, dynamic> json) => _$TrackTankerLocationResponseFromJson(json);

@override@JsonKey(name: 'result') final  String? result;
 final  List<TrackTankerLocationItem>? _points;
@override@JsonKey(name: 'GetTankerLocation') List<TrackTankerLocationItem>? get points {
  final value = _points;
  if (value == null) return null;
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TrackTankerLocationResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackTankerLocationResponseCopyWith<_TrackTankerLocationResponse> get copyWith => __$TrackTankerLocationResponseCopyWithImpl<_TrackTankerLocationResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackTankerLocationResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackTankerLocationResponse&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other._points, _points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,const DeepCollectionEquality().hash(_points));

@override
String toString() {
  return 'TrackTankerLocationResponse(result: $result, points: $points)';
}


}

/// @nodoc
abstract mixin class _$TrackTankerLocationResponseCopyWith<$Res> implements $TrackTankerLocationResponseCopyWith<$Res> {
  factory _$TrackTankerLocationResponseCopyWith(_TrackTankerLocationResponse value, $Res Function(_TrackTankerLocationResponse) _then) = __$TrackTankerLocationResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'result') String? result,@JsonKey(name: 'GetTankerLocation') List<TrackTankerLocationItem>? points
});




}
/// @nodoc
class __$TrackTankerLocationResponseCopyWithImpl<$Res>
    implements _$TrackTankerLocationResponseCopyWith<$Res> {
  __$TrackTankerLocationResponseCopyWithImpl(this._self, this._then);

  final _TrackTankerLocationResponse _self;
  final $Res Function(_TrackTankerLocationResponse) _then;

/// Create a copy of TrackTankerLocationResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? points = freezed,}) {
  return _then(_TrackTankerLocationResponse(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,points: freezed == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<TrackTankerLocationItem>?,
  ));
}


}


/// @nodoc
mixin _$TrackTankerLocationItem {

@JsonKey(name: 'Latitude') double? get latitude;@JsonKey(name: 'Longitude') double? get longitude;@JsonKey(name: 'Ignition') bool? get ignition;@JsonKey(name: 'VehicleStatus') String? get vehicleStatus;@JsonKey(name: 'Direction') int? get direction;@JsonKey(name: 'Result') String? get result;
/// Create a copy of TrackTankerLocationItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackTankerLocationItemCopyWith<TrackTankerLocationItem> get copyWith => _$TrackTankerLocationItemCopyWithImpl<TrackTankerLocationItem>(this as TrackTankerLocationItem, _$identity);

  /// Serializes this TrackTankerLocationItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackTankerLocationItem&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.ignition, ignition) || other.ignition == ignition)&&(identical(other.vehicleStatus, vehicleStatus) || other.vehicleStatus == vehicleStatus)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,ignition,vehicleStatus,direction,result);

@override
String toString() {
  return 'TrackTankerLocationItem(latitude: $latitude, longitude: $longitude, ignition: $ignition, vehicleStatus: $vehicleStatus, direction: $direction, result: $result)';
}


}

/// @nodoc
abstract mixin class $TrackTankerLocationItemCopyWith<$Res>  {
  factory $TrackTankerLocationItemCopyWith(TrackTankerLocationItem value, $Res Function(TrackTankerLocationItem) _then) = _$TrackTankerLocationItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Latitude') double? latitude,@JsonKey(name: 'Longitude') double? longitude,@JsonKey(name: 'Ignition') bool? ignition,@JsonKey(name: 'VehicleStatus') String? vehicleStatus,@JsonKey(name: 'Direction') int? direction,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$TrackTankerLocationItemCopyWithImpl<$Res>
    implements $TrackTankerLocationItemCopyWith<$Res> {
  _$TrackTankerLocationItemCopyWithImpl(this._self, this._then);

  final TrackTankerLocationItem _self;
  final $Res Function(TrackTankerLocationItem) _then;

/// Create a copy of TrackTankerLocationItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = freezed,Object? longitude = freezed,Object? ignition = freezed,Object? vehicleStatus = freezed,Object? direction = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,ignition: freezed == ignition ? _self.ignition : ignition // ignore: cast_nullable_to_non_nullable
as bool?,vehicleStatus: freezed == vehicleStatus ? _self.vehicleStatus : vehicleStatus // ignore: cast_nullable_to_non_nullable
as String?,direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as int?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackTankerLocationItem].
extension TrackTankerLocationItemPatterns on TrackTankerLocationItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackTankerLocationItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackTankerLocationItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackTankerLocationItem value)  $default,){
final _that = this;
switch (_that) {
case _TrackTankerLocationItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackTankerLocationItem value)?  $default,){
final _that = this;
switch (_that) {
case _TrackTankerLocationItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Latitude')  double? latitude, @JsonKey(name: 'Longitude')  double? longitude, @JsonKey(name: 'Ignition')  bool? ignition, @JsonKey(name: 'VehicleStatus')  String? vehicleStatus, @JsonKey(name: 'Direction')  int? direction, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackTankerLocationItem() when $default != null:
return $default(_that.latitude,_that.longitude,_that.ignition,_that.vehicleStatus,_that.direction,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Latitude')  double? latitude, @JsonKey(name: 'Longitude')  double? longitude, @JsonKey(name: 'Ignition')  bool? ignition, @JsonKey(name: 'VehicleStatus')  String? vehicleStatus, @JsonKey(name: 'Direction')  int? direction, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _TrackTankerLocationItem():
return $default(_that.latitude,_that.longitude,_that.ignition,_that.vehicleStatus,_that.direction,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Latitude')  double? latitude, @JsonKey(name: 'Longitude')  double? longitude, @JsonKey(name: 'Ignition')  bool? ignition, @JsonKey(name: 'VehicleStatus')  String? vehicleStatus, @JsonKey(name: 'Direction')  int? direction, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _TrackTankerLocationItem() when $default != null:
return $default(_that.latitude,_that.longitude,_that.ignition,_that.vehicleStatus,_that.direction,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _TrackTankerLocationItem implements TrackTankerLocationItem {
  const _TrackTankerLocationItem({@JsonKey(name: 'Latitude') this.latitude, @JsonKey(name: 'Longitude') this.longitude, @JsonKey(name: 'Ignition') this.ignition, @JsonKey(name: 'VehicleStatus') this.vehicleStatus, @JsonKey(name: 'Direction') this.direction, @JsonKey(name: 'Result') this.result});
  factory _TrackTankerLocationItem.fromJson(Map<String, dynamic> json) => _$TrackTankerLocationItemFromJson(json);

@override@JsonKey(name: 'Latitude') final  double? latitude;
@override@JsonKey(name: 'Longitude') final  double? longitude;
@override@JsonKey(name: 'Ignition') final  bool? ignition;
@override@JsonKey(name: 'VehicleStatus') final  String? vehicleStatus;
@override@JsonKey(name: 'Direction') final  int? direction;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of TrackTankerLocationItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackTankerLocationItemCopyWith<_TrackTankerLocationItem> get copyWith => __$TrackTankerLocationItemCopyWithImpl<_TrackTankerLocationItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackTankerLocationItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackTankerLocationItem&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.ignition, ignition) || other.ignition == ignition)&&(identical(other.vehicleStatus, vehicleStatus) || other.vehicleStatus == vehicleStatus)&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,ignition,vehicleStatus,direction,result);

@override
String toString() {
  return 'TrackTankerLocationItem(latitude: $latitude, longitude: $longitude, ignition: $ignition, vehicleStatus: $vehicleStatus, direction: $direction, result: $result)';
}


}

/// @nodoc
abstract mixin class _$TrackTankerLocationItemCopyWith<$Res> implements $TrackTankerLocationItemCopyWith<$Res> {
  factory _$TrackTankerLocationItemCopyWith(_TrackTankerLocationItem value, $Res Function(_TrackTankerLocationItem) _then) = __$TrackTankerLocationItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Latitude') double? latitude,@JsonKey(name: 'Longitude') double? longitude,@JsonKey(name: 'Ignition') bool? ignition,@JsonKey(name: 'VehicleStatus') String? vehicleStatus,@JsonKey(name: 'Direction') int? direction,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$TrackTankerLocationItemCopyWithImpl<$Res>
    implements _$TrackTankerLocationItemCopyWith<$Res> {
  __$TrackTankerLocationItemCopyWithImpl(this._self, this._then);

  final _TrackTankerLocationItem _self;
  final $Res Function(_TrackTankerLocationItem) _then;

/// Create a copy of TrackTankerLocationItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = freezed,Object? longitude = freezed,Object? ignition = freezed,Object? vehicleStatus = freezed,Object? direction = freezed,Object? result = freezed,}) {
  return _then(_TrackTankerLocationItem(
latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,ignition: freezed == ignition ? _self.ignition : ignition // ignore: cast_nullable_to_non_nullable
as bool?,vehicleStatus: freezed == vehicleStatus ? _self.vehicleStatus : vehicleStatus // ignore: cast_nullable_to_non_nullable
as String?,direction: freezed == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as int?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
