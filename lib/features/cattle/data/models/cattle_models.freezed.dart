// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cattle_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CattleListResponse {

@JsonKey(name: 'FarmerCattleGetList') List<CattleListItem>? get cattleList;@JsonKey(name: 'Error') String? get error;
/// Create a copy of CattleListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CattleListResponseCopyWith<CattleListResponse> get copyWith => _$CattleListResponseCopyWithImpl<CattleListResponse>(this as CattleListResponse, _$identity);

  /// Serializes this CattleListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CattleListResponse&&const DeepCollectionEquality().equals(other.cattleList, cattleList)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(cattleList),error);

@override
String toString() {
  return 'CattleListResponse(cattleList: $cattleList, error: $error)';
}


}

/// @nodoc
abstract mixin class $CattleListResponseCopyWith<$Res>  {
  factory $CattleListResponseCopyWith(CattleListResponse value, $Res Function(CattleListResponse) _then) = _$CattleListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'FarmerCattleGetList') List<CattleListItem>? cattleList,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$CattleListResponseCopyWithImpl<$Res>
    implements $CattleListResponseCopyWith<$Res> {
  _$CattleListResponseCopyWithImpl(this._self, this._then);

  final CattleListResponse _self;
  final $Res Function(CattleListResponse) _then;

/// Create a copy of CattleListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cattleList = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
cattleList: freezed == cattleList ? _self.cattleList : cattleList // ignore: cast_nullable_to_non_nullable
as List<CattleListItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CattleListResponse].
extension CattleListResponsePatterns on CattleListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CattleListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CattleListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CattleListResponse value)  $default,){
final _that = this;
switch (_that) {
case _CattleListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CattleListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CattleListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'FarmerCattleGetList')  List<CattleListItem>? cattleList, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CattleListResponse() when $default != null:
return $default(_that.cattleList,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'FarmerCattleGetList')  List<CattleListItem>? cattleList, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _CattleListResponse():
return $default(_that.cattleList,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'FarmerCattleGetList')  List<CattleListItem>? cattleList, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _CattleListResponse() when $default != null:
return $default(_that.cattleList,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _CattleListResponse implements CattleListResponse {
  const _CattleListResponse({@JsonKey(name: 'FarmerCattleGetList') final  List<CattleListItem>? cattleList, @JsonKey(name: 'Error') this.error}): _cattleList = cattleList;
  factory _CattleListResponse.fromJson(Map<String, dynamic> json) => _$CattleListResponseFromJson(json);

 final  List<CattleListItem>? _cattleList;
@override@JsonKey(name: 'FarmerCattleGetList') List<CattleListItem>? get cattleList {
  final value = _cattleList;
  if (value == null) return null;
  if (_cattleList is EqualUnmodifiableListView) return _cattleList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of CattleListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CattleListResponseCopyWith<_CattleListResponse> get copyWith => __$CattleListResponseCopyWithImpl<_CattleListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CattleListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CattleListResponse&&const DeepCollectionEquality().equals(other._cattleList, _cattleList)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_cattleList),error);

@override
String toString() {
  return 'CattleListResponse(cattleList: $cattleList, error: $error)';
}


}

/// @nodoc
abstract mixin class _$CattleListResponseCopyWith<$Res> implements $CattleListResponseCopyWith<$Res> {
  factory _$CattleListResponseCopyWith(_CattleListResponse value, $Res Function(_CattleListResponse) _then) = __$CattleListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'FarmerCattleGetList') List<CattleListItem>? cattleList,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$CattleListResponseCopyWithImpl<$Res>
    implements _$CattleListResponseCopyWith<$Res> {
  __$CattleListResponseCopyWithImpl(this._self, this._then);

  final _CattleListResponse _self;
  final $Res Function(_CattleListResponse) _then;

/// Create a copy of CattleListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cattleList = freezed,Object? error = freezed,}) {
  return _then(_CattleListResponse(
cattleList: freezed == cattleList ? _self._cattleList : cattleList // ignore: cast_nullable_to_non_nullable
as List<CattleListItem>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CattleListItem {

@JsonKey(name: 'Trans_Code') String? get transCode;@JsonKey(name: 'Line_No') String? get lineNo;@JsonKey(name: 'Type_Of_Animal') String? get typeOfAnimal;@JsonKey(name: 'Count_Of_Animal') String? get countOfAnimal;@JsonKey(name: 'Bread_Of_Animal') String? get breedOfAnimal;@JsonKey(name: 'Animal_Staus') String? get animalStatus;
/// Create a copy of CattleListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CattleListItemCopyWith<CattleListItem> get copyWith => _$CattleListItemCopyWithImpl<CattleListItem>(this as CattleListItem, _$identity);

  /// Serializes this CattleListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CattleListItem&&(identical(other.transCode, transCode) || other.transCode == transCode)&&(identical(other.lineNo, lineNo) || other.lineNo == lineNo)&&(identical(other.typeOfAnimal, typeOfAnimal) || other.typeOfAnimal == typeOfAnimal)&&(identical(other.countOfAnimal, countOfAnimal) || other.countOfAnimal == countOfAnimal)&&(identical(other.breedOfAnimal, breedOfAnimal) || other.breedOfAnimal == breedOfAnimal)&&(identical(other.animalStatus, animalStatus) || other.animalStatus == animalStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transCode,lineNo,typeOfAnimal,countOfAnimal,breedOfAnimal,animalStatus);

@override
String toString() {
  return 'CattleListItem(transCode: $transCode, lineNo: $lineNo, typeOfAnimal: $typeOfAnimal, countOfAnimal: $countOfAnimal, breedOfAnimal: $breedOfAnimal, animalStatus: $animalStatus)';
}


}

/// @nodoc
abstract mixin class $CattleListItemCopyWith<$Res>  {
  factory $CattleListItemCopyWith(CattleListItem value, $Res Function(CattleListItem) _then) = _$CattleListItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Trans_Code') String? transCode,@JsonKey(name: 'Line_No') String? lineNo,@JsonKey(name: 'Type_Of_Animal') String? typeOfAnimal,@JsonKey(name: 'Count_Of_Animal') String? countOfAnimal,@JsonKey(name: 'Bread_Of_Animal') String? breedOfAnimal,@JsonKey(name: 'Animal_Staus') String? animalStatus
});




}
/// @nodoc
class _$CattleListItemCopyWithImpl<$Res>
    implements $CattleListItemCopyWith<$Res> {
  _$CattleListItemCopyWithImpl(this._self, this._then);

  final CattleListItem _self;
  final $Res Function(CattleListItem) _then;

/// Create a copy of CattleListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transCode = freezed,Object? lineNo = freezed,Object? typeOfAnimal = freezed,Object? countOfAnimal = freezed,Object? breedOfAnimal = freezed,Object? animalStatus = freezed,}) {
  return _then(_self.copyWith(
transCode: freezed == transCode ? _self.transCode : transCode // ignore: cast_nullable_to_non_nullable
as String?,lineNo: freezed == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as String?,typeOfAnimal: freezed == typeOfAnimal ? _self.typeOfAnimal : typeOfAnimal // ignore: cast_nullable_to_non_nullable
as String?,countOfAnimal: freezed == countOfAnimal ? _self.countOfAnimal : countOfAnimal // ignore: cast_nullable_to_non_nullable
as String?,breedOfAnimal: freezed == breedOfAnimal ? _self.breedOfAnimal : breedOfAnimal // ignore: cast_nullable_to_non_nullable
as String?,animalStatus: freezed == animalStatus ? _self.animalStatus : animalStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CattleListItem].
extension CattleListItemPatterns on CattleListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CattleListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CattleListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CattleListItem value)  $default,){
final _that = this;
switch (_that) {
case _CattleListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CattleListItem value)?  $default,){
final _that = this;
switch (_that) {
case _CattleListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Trans_Code')  String? transCode, @JsonKey(name: 'Line_No')  String? lineNo, @JsonKey(name: 'Type_Of_Animal')  String? typeOfAnimal, @JsonKey(name: 'Count_Of_Animal')  String? countOfAnimal, @JsonKey(name: 'Bread_Of_Animal')  String? breedOfAnimal, @JsonKey(name: 'Animal_Staus')  String? animalStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CattleListItem() when $default != null:
return $default(_that.transCode,_that.lineNo,_that.typeOfAnimal,_that.countOfAnimal,_that.breedOfAnimal,_that.animalStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Trans_Code')  String? transCode, @JsonKey(name: 'Line_No')  String? lineNo, @JsonKey(name: 'Type_Of_Animal')  String? typeOfAnimal, @JsonKey(name: 'Count_Of_Animal')  String? countOfAnimal, @JsonKey(name: 'Bread_Of_Animal')  String? breedOfAnimal, @JsonKey(name: 'Animal_Staus')  String? animalStatus)  $default,) {final _that = this;
switch (_that) {
case _CattleListItem():
return $default(_that.transCode,_that.lineNo,_that.typeOfAnimal,_that.countOfAnimal,_that.breedOfAnimal,_that.animalStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Trans_Code')  String? transCode, @JsonKey(name: 'Line_No')  String? lineNo, @JsonKey(name: 'Type_Of_Animal')  String? typeOfAnimal, @JsonKey(name: 'Count_Of_Animal')  String? countOfAnimal, @JsonKey(name: 'Bread_Of_Animal')  String? breedOfAnimal, @JsonKey(name: 'Animal_Staus')  String? animalStatus)?  $default,) {final _that = this;
switch (_that) {
case _CattleListItem() when $default != null:
return $default(_that.transCode,_that.lineNo,_that.typeOfAnimal,_that.countOfAnimal,_that.breedOfAnimal,_that.animalStatus);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _CattleListItem implements CattleListItem {
  const _CattleListItem({@JsonKey(name: 'Trans_Code') this.transCode, @JsonKey(name: 'Line_No') this.lineNo, @JsonKey(name: 'Type_Of_Animal') this.typeOfAnimal, @JsonKey(name: 'Count_Of_Animal') this.countOfAnimal, @JsonKey(name: 'Bread_Of_Animal') this.breedOfAnimal, @JsonKey(name: 'Animal_Staus') this.animalStatus});
  factory _CattleListItem.fromJson(Map<String, dynamic> json) => _$CattleListItemFromJson(json);

@override@JsonKey(name: 'Trans_Code') final  String? transCode;
@override@JsonKey(name: 'Line_No') final  String? lineNo;
@override@JsonKey(name: 'Type_Of_Animal') final  String? typeOfAnimal;
@override@JsonKey(name: 'Count_Of_Animal') final  String? countOfAnimal;
@override@JsonKey(name: 'Bread_Of_Animal') final  String? breedOfAnimal;
@override@JsonKey(name: 'Animal_Staus') final  String? animalStatus;

/// Create a copy of CattleListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CattleListItemCopyWith<_CattleListItem> get copyWith => __$CattleListItemCopyWithImpl<_CattleListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CattleListItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CattleListItem&&(identical(other.transCode, transCode) || other.transCode == transCode)&&(identical(other.lineNo, lineNo) || other.lineNo == lineNo)&&(identical(other.typeOfAnimal, typeOfAnimal) || other.typeOfAnimal == typeOfAnimal)&&(identical(other.countOfAnimal, countOfAnimal) || other.countOfAnimal == countOfAnimal)&&(identical(other.breedOfAnimal, breedOfAnimal) || other.breedOfAnimal == breedOfAnimal)&&(identical(other.animalStatus, animalStatus) || other.animalStatus == animalStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transCode,lineNo,typeOfAnimal,countOfAnimal,breedOfAnimal,animalStatus);

@override
String toString() {
  return 'CattleListItem(transCode: $transCode, lineNo: $lineNo, typeOfAnimal: $typeOfAnimal, countOfAnimal: $countOfAnimal, breedOfAnimal: $breedOfAnimal, animalStatus: $animalStatus)';
}


}

/// @nodoc
abstract mixin class _$CattleListItemCopyWith<$Res> implements $CattleListItemCopyWith<$Res> {
  factory _$CattleListItemCopyWith(_CattleListItem value, $Res Function(_CattleListItem) _then) = __$CattleListItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Trans_Code') String? transCode,@JsonKey(name: 'Line_No') String? lineNo,@JsonKey(name: 'Type_Of_Animal') String? typeOfAnimal,@JsonKey(name: 'Count_Of_Animal') String? countOfAnimal,@JsonKey(name: 'Bread_Of_Animal') String? breedOfAnimal,@JsonKey(name: 'Animal_Staus') String? animalStatus
});




}
/// @nodoc
class __$CattleListItemCopyWithImpl<$Res>
    implements _$CattleListItemCopyWith<$Res> {
  __$CattleListItemCopyWithImpl(this._self, this._then);

  final _CattleListItem _self;
  final $Res Function(_CattleListItem) _then;

/// Create a copy of CattleListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transCode = freezed,Object? lineNo = freezed,Object? typeOfAnimal = freezed,Object? countOfAnimal = freezed,Object? breedOfAnimal = freezed,Object? animalStatus = freezed,}) {
  return _then(_CattleListItem(
transCode: freezed == transCode ? _self.transCode : transCode // ignore: cast_nullable_to_non_nullable
as String?,lineNo: freezed == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as String?,typeOfAnimal: freezed == typeOfAnimal ? _self.typeOfAnimal : typeOfAnimal // ignore: cast_nullable_to_non_nullable
as String?,countOfAnimal: freezed == countOfAnimal ? _self.countOfAnimal : countOfAnimal // ignore: cast_nullable_to_non_nullable
as String?,breedOfAnimal: freezed == breedOfAnimal ? _self.breedOfAnimal : breedOfAnimal // ignore: cast_nullable_to_non_nullable
as String?,animalStatus: freezed == animalStatus ? _self.animalStatus : animalStatus // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CattleSaveResponse {

@JsonKey(name: 'Loving') List<CattleSaveLoving>? get loving;@JsonKey(name: 'Error') String? get error;
/// Create a copy of CattleSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CattleSaveResponseCopyWith<CattleSaveResponse> get copyWith => _$CattleSaveResponseCopyWithImpl<CattleSaveResponse>(this as CattleSaveResponse, _$identity);

  /// Serializes this CattleSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CattleSaveResponse&&const DeepCollectionEquality().equals(other.loving, loving)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(loving),error);

@override
String toString() {
  return 'CattleSaveResponse(loving: $loving, error: $error)';
}


}

/// @nodoc
abstract mixin class $CattleSaveResponseCopyWith<$Res>  {
  factory $CattleSaveResponseCopyWith(CattleSaveResponse value, $Res Function(CattleSaveResponse) _then) = _$CattleSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<CattleSaveLoving>? loving,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$CattleSaveResponseCopyWithImpl<$Res>
    implements $CattleSaveResponseCopyWith<$Res> {
  _$CattleSaveResponseCopyWithImpl(this._self, this._then);

  final CattleSaveResponse _self;
  final $Res Function(CattleSaveResponse) _then;

/// Create a copy of CattleSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loving = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
loving: freezed == loving ? _self.loving : loving // ignore: cast_nullable_to_non_nullable
as List<CattleSaveLoving>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CattleSaveResponse].
extension CattleSaveResponsePatterns on CattleSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CattleSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CattleSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CattleSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _CattleSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CattleSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CattleSaveResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<CattleSaveLoving>? loving, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CattleSaveResponse() when $default != null:
return $default(_that.loving,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<CattleSaveLoving>? loving, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _CattleSaveResponse():
return $default(_that.loving,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<CattleSaveLoving>? loving, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _CattleSaveResponse() when $default != null:
return $default(_that.loving,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _CattleSaveResponse implements CattleSaveResponse {
  const _CattleSaveResponse({@JsonKey(name: 'Loving') final  List<CattleSaveLoving>? loving, @JsonKey(name: 'Error') this.error}): _loving = loving;
  factory _CattleSaveResponse.fromJson(Map<String, dynamic> json) => _$CattleSaveResponseFromJson(json);

 final  List<CattleSaveLoving>? _loving;
@override@JsonKey(name: 'Loving') List<CattleSaveLoving>? get loving {
  final value = _loving;
  if (value == null) return null;
  if (_loving is EqualUnmodifiableListView) return _loving;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of CattleSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CattleSaveResponseCopyWith<_CattleSaveResponse> get copyWith => __$CattleSaveResponseCopyWithImpl<_CattleSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CattleSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CattleSaveResponse&&const DeepCollectionEquality().equals(other._loving, _loving)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_loving),error);

@override
String toString() {
  return 'CattleSaveResponse(loving: $loving, error: $error)';
}


}

/// @nodoc
abstract mixin class _$CattleSaveResponseCopyWith<$Res> implements $CattleSaveResponseCopyWith<$Res> {
  factory _$CattleSaveResponseCopyWith(_CattleSaveResponse value, $Res Function(_CattleSaveResponse) _then) = __$CattleSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<CattleSaveLoving>? loving,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$CattleSaveResponseCopyWithImpl<$Res>
    implements _$CattleSaveResponseCopyWith<$Res> {
  __$CattleSaveResponseCopyWithImpl(this._self, this._then);

  final _CattleSaveResponse _self;
  final $Res Function(_CattleSaveResponse) _then;

/// Create a copy of CattleSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loving = freezed,Object? error = freezed,}) {
  return _then(_CattleSaveResponse(
loving: freezed == loving ? _self._loving : loving // ignore: cast_nullable_to_non_nullable
as List<CattleSaveLoving>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CattleSaveLoving {

@JsonKey(name: 'Result') bool? get result;@JsonKey(name: 'Response_Code') String? get responseCode;@JsonKey(name: 'ERROR_Code') String? get errorCode;
/// Create a copy of CattleSaveLoving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CattleSaveLovingCopyWith<CattleSaveLoving> get copyWith => _$CattleSaveLovingCopyWithImpl<CattleSaveLoving>(this as CattleSaveLoving, _$identity);

  /// Serializes this CattleSaveLoving to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CattleSaveLoving&&(identical(other.result, result) || other.result == result)&&(identical(other.responseCode, responseCode) || other.responseCode == responseCode)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,responseCode,errorCode);

@override
String toString() {
  return 'CattleSaveLoving(result: $result, responseCode: $responseCode, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $CattleSaveLovingCopyWith<$Res>  {
  factory $CattleSaveLovingCopyWith(CattleSaveLoving value, $Res Function(CattleSaveLoving) _then) = _$CattleSaveLovingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'Response_Code') String? responseCode,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class _$CattleSaveLovingCopyWithImpl<$Res>
    implements $CattleSaveLovingCopyWith<$Res> {
  _$CattleSaveLovingCopyWithImpl(this._self, this._then);

  final CattleSaveLoving _self;
  final $Res Function(CattleSaveLoving) _then;

/// Create a copy of CattleSaveLoving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = freezed,Object? responseCode = freezed,Object? errorCode = freezed,}) {
  return _then(_self.copyWith(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CattleSaveLoving].
extension CattleSaveLovingPatterns on CattleSaveLoving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CattleSaveLoving value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CattleSaveLoving() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CattleSaveLoving value)  $default,){
final _that = this;
switch (_that) {
case _CattleSaveLoving():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CattleSaveLoving value)?  $default,){
final _that = this;
switch (_that) {
case _CattleSaveLoving() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CattleSaveLoving() when $default != null:
return $default(_that.result,_that.responseCode,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _CattleSaveLoving():
return $default(_that.result,_that.responseCode,_that.errorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Result')  bool? result, @JsonKey(name: 'Response_Code')  String? responseCode, @JsonKey(name: 'ERROR_Code')  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _CattleSaveLoving() when $default != null:
return $default(_that.result,_that.responseCode,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _CattleSaveLoving implements CattleSaveLoving {
  const _CattleSaveLoving({@JsonKey(name: 'Result') this.result, @JsonKey(name: 'Response_Code') this.responseCode, @JsonKey(name: 'ERROR_Code') this.errorCode});
  factory _CattleSaveLoving.fromJson(Map<String, dynamic> json) => _$CattleSaveLovingFromJson(json);

@override@JsonKey(name: 'Result') final  bool? result;
@override@JsonKey(name: 'Response_Code') final  String? responseCode;
@override@JsonKey(name: 'ERROR_Code') final  String? errorCode;

/// Create a copy of CattleSaveLoving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CattleSaveLovingCopyWith<_CattleSaveLoving> get copyWith => __$CattleSaveLovingCopyWithImpl<_CattleSaveLoving>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CattleSaveLovingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CattleSaveLoving&&(identical(other.result, result) || other.result == result)&&(identical(other.responseCode, responseCode) || other.responseCode == responseCode)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,responseCode,errorCode);

@override
String toString() {
  return 'CattleSaveLoving(result: $result, responseCode: $responseCode, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$CattleSaveLovingCopyWith<$Res> implements $CattleSaveLovingCopyWith<$Res> {
  factory _$CattleSaveLovingCopyWith(_CattleSaveLoving value, $Res Function(_CattleSaveLoving) _then) = __$CattleSaveLovingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Result') bool? result,@JsonKey(name: 'Response_Code') String? responseCode,@JsonKey(name: 'ERROR_Code') String? errorCode
});




}
/// @nodoc
class __$CattleSaveLovingCopyWithImpl<$Res>
    implements _$CattleSaveLovingCopyWith<$Res> {
  __$CattleSaveLovingCopyWithImpl(this._self, this._then);

  final _CattleSaveLoving _self;
  final $Res Function(_CattleSaveLoving) _then;

/// Create a copy of CattleSaveLoving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = freezed,Object? responseCode = freezed,Object? errorCode = freezed,}) {
  return _then(_CattleSaveLoving(
result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as bool?,responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
