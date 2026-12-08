// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationListResponse {

@JsonKey(name: 'Loving') List<NotificationListItem>? get items;
/// Create a copy of NotificationListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationListResponseCopyWith<NotificationListResponse> get copyWith => _$NotificationListResponseCopyWithImpl<NotificationListResponse>(this as NotificationListResponse, _$identity);

  /// Serializes this NotificationListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationListResponse&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'NotificationListResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class $NotificationListResponseCopyWith<$Res>  {
  factory $NotificationListResponseCopyWith(NotificationListResponse value, $Res Function(NotificationListResponse) _then) = _$NotificationListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<NotificationListItem>? items
});




}
/// @nodoc
class _$NotificationListResponseCopyWithImpl<$Res>
    implements $NotificationListResponseCopyWith<$Res> {
  _$NotificationListResponseCopyWithImpl(this._self, this._then);

  final NotificationListResponse _self;
  final $Res Function(NotificationListResponse) _then;

/// Create a copy of NotificationListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NotificationListItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationListResponse].
extension NotificationListResponsePatterns on NotificationListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationListResponse value)  $default,){
final _that = this;
switch (_that) {
case _NotificationListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<NotificationListItem>? items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<NotificationListItem>? items)  $default,) {final _that = this;
switch (_that) {
case _NotificationListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<NotificationListItem>? items)?  $default,) {final _that = this;
switch (_that) {
case _NotificationListResponse() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _NotificationListResponse implements NotificationListResponse {
  const _NotificationListResponse({@JsonKey(name: 'Loving') final  List<NotificationListItem>? items}): _items = items;
  factory _NotificationListResponse.fromJson(Map<String, dynamic> json) => _$NotificationListResponseFromJson(json);

 final  List<NotificationListItem>? _items;
@override@JsonKey(name: 'Loving') List<NotificationListItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of NotificationListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationListResponseCopyWith<_NotificationListResponse> get copyWith => __$NotificationListResponseCopyWithImpl<_NotificationListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationListResponse&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'NotificationListResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class _$NotificationListResponseCopyWith<$Res> implements $NotificationListResponseCopyWith<$Res> {
  factory _$NotificationListResponseCopyWith(_NotificationListResponse value, $Res Function(_NotificationListResponse) _then) = __$NotificationListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<NotificationListItem>? items
});




}
/// @nodoc
class __$NotificationListResponseCopyWithImpl<$Res>
    implements _$NotificationListResponseCopyWith<$Res> {
  __$NotificationListResponseCopyWithImpl(this._self, this._then);

  final _NotificationListResponse _self;
  final $Res Function(_NotificationListResponse) _then;

/// Create a copy of NotificationListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,}) {
  return _then(_NotificationListResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NotificationListItem>?,
  ));
}


}


/// @nodoc
mixin _$NotificationListItem {

@JsonKey(name: 'Document_No') String? get documentNo;@JsonKey(name: 'Subject') String? get subject;@JsonKey(name: 'Description') String? get description;@JsonKey(name: 'Document_Date') String? get documentDate;@JsonKey(name: 'Attachment_Count') String? get attachmentCount;@JsonKey(name: 'Result') String? get result;@JsonKey(name: 'Response_Code') String? get responseCode;
/// Create a copy of NotificationListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationListItemCopyWith<NotificationListItem> get copyWith => _$NotificationListItemCopyWithImpl<NotificationListItem>(this as NotificationListItem, _$identity);

  /// Serializes this NotificationListItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationListItem&&(identical(other.documentNo, documentNo) || other.documentNo == documentNo)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.description, description) || other.description == description)&&(identical(other.documentDate, documentDate) || other.documentDate == documentDate)&&(identical(other.attachmentCount, attachmentCount) || other.attachmentCount == attachmentCount)&&(identical(other.result, result) || other.result == result)&&(identical(other.responseCode, responseCode) || other.responseCode == responseCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,documentNo,subject,description,documentDate,attachmentCount,result,responseCode);

@override
String toString() {
  return 'NotificationListItem(documentNo: $documentNo, subject: $subject, description: $description, documentDate: $documentDate, attachmentCount: $attachmentCount, result: $result, responseCode: $responseCode)';
}


}

/// @nodoc
abstract mixin class $NotificationListItemCopyWith<$Res>  {
  factory $NotificationListItemCopyWith(NotificationListItem value, $Res Function(NotificationListItem) _then) = _$NotificationListItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Document_No') String? documentNo,@JsonKey(name: 'Subject') String? subject,@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Document_Date') String? documentDate,@JsonKey(name: 'Attachment_Count') String? attachmentCount,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Response_Code') String? responseCode
});




}
/// @nodoc
class _$NotificationListItemCopyWithImpl<$Res>
    implements $NotificationListItemCopyWith<$Res> {
  _$NotificationListItemCopyWithImpl(this._self, this._then);

  final NotificationListItem _self;
  final $Res Function(NotificationListItem) _then;

/// Create a copy of NotificationListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documentNo = freezed,Object? subject = freezed,Object? description = freezed,Object? documentDate = freezed,Object? attachmentCount = freezed,Object? result = freezed,Object? responseCode = freezed,}) {
  return _then(_self.copyWith(
documentNo: freezed == documentNo ? _self.documentNo : documentNo // ignore: cast_nullable_to_non_nullable
as String?,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as String?,attachmentCount: freezed == attachmentCount ? _self.attachmentCount : attachmentCount // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationListItem].
extension NotificationListItemPatterns on NotificationListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationListItem value)  $default,){
final _that = this;
switch (_that) {
case _NotificationListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationListItem value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationListItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Document_No')  String? documentNo, @JsonKey(name: 'Subject')  String? subject, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Document_Date')  String? documentDate, @JsonKey(name: 'Attachment_Count')  String? attachmentCount, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response_Code')  String? responseCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationListItem() when $default != null:
return $default(_that.documentNo,_that.subject,_that.description,_that.documentDate,_that.attachmentCount,_that.result,_that.responseCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Document_No')  String? documentNo, @JsonKey(name: 'Subject')  String? subject, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Document_Date')  String? documentDate, @JsonKey(name: 'Attachment_Count')  String? attachmentCount, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response_Code')  String? responseCode)  $default,) {final _that = this;
switch (_that) {
case _NotificationListItem():
return $default(_that.documentNo,_that.subject,_that.description,_that.documentDate,_that.attachmentCount,_that.result,_that.responseCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Document_No')  String? documentNo, @JsonKey(name: 'Subject')  String? subject, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Document_Date')  String? documentDate, @JsonKey(name: 'Attachment_Count')  String? attachmentCount, @JsonKey(name: 'Result')  String? result, @JsonKey(name: 'Response_Code')  String? responseCode)?  $default,) {final _that = this;
switch (_that) {
case _NotificationListItem() when $default != null:
return $default(_that.documentNo,_that.subject,_that.description,_that.documentDate,_that.attachmentCount,_that.result,_that.responseCode);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _NotificationListItem implements NotificationListItem {
  const _NotificationListItem({@JsonKey(name: 'Document_No') this.documentNo, @JsonKey(name: 'Subject') this.subject, @JsonKey(name: 'Description') this.description, @JsonKey(name: 'Document_Date') this.documentDate, @JsonKey(name: 'Attachment_Count') this.attachmentCount, @JsonKey(name: 'Result') this.result, @JsonKey(name: 'Response_Code') this.responseCode});
  factory _NotificationListItem.fromJson(Map<String, dynamic> json) => _$NotificationListItemFromJson(json);

@override@JsonKey(name: 'Document_No') final  String? documentNo;
@override@JsonKey(name: 'Subject') final  String? subject;
@override@JsonKey(name: 'Description') final  String? description;
@override@JsonKey(name: 'Document_Date') final  String? documentDate;
@override@JsonKey(name: 'Attachment_Count') final  String? attachmentCount;
@override@JsonKey(name: 'Result') final  String? result;
@override@JsonKey(name: 'Response_Code') final  String? responseCode;

/// Create a copy of NotificationListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationListItemCopyWith<_NotificationListItem> get copyWith => __$NotificationListItemCopyWithImpl<_NotificationListItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationListItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationListItem&&(identical(other.documentNo, documentNo) || other.documentNo == documentNo)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.description, description) || other.description == description)&&(identical(other.documentDate, documentDate) || other.documentDate == documentDate)&&(identical(other.attachmentCount, attachmentCount) || other.attachmentCount == attachmentCount)&&(identical(other.result, result) || other.result == result)&&(identical(other.responseCode, responseCode) || other.responseCode == responseCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,documentNo,subject,description,documentDate,attachmentCount,result,responseCode);

@override
String toString() {
  return 'NotificationListItem(documentNo: $documentNo, subject: $subject, description: $description, documentDate: $documentDate, attachmentCount: $attachmentCount, result: $result, responseCode: $responseCode)';
}


}

/// @nodoc
abstract mixin class _$NotificationListItemCopyWith<$Res> implements $NotificationListItemCopyWith<$Res> {
  factory _$NotificationListItemCopyWith(_NotificationListItem value, $Res Function(_NotificationListItem) _then) = __$NotificationListItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Document_No') String? documentNo,@JsonKey(name: 'Subject') String? subject,@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Document_Date') String? documentDate,@JsonKey(name: 'Attachment_Count') String? attachmentCount,@JsonKey(name: 'Result') String? result,@JsonKey(name: 'Response_Code') String? responseCode
});




}
/// @nodoc
class __$NotificationListItemCopyWithImpl<$Res>
    implements _$NotificationListItemCopyWith<$Res> {
  __$NotificationListItemCopyWithImpl(this._self, this._then);

  final _NotificationListItem _self;
  final $Res Function(_NotificationListItem) _then;

/// Create a copy of NotificationListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documentNo = freezed,Object? subject = freezed,Object? description = freezed,Object? documentDate = freezed,Object? attachmentCount = freezed,Object? result = freezed,Object? responseCode = freezed,}) {
  return _then(_NotificationListItem(
documentNo: freezed == documentNo ? _self.documentNo : documentNo // ignore: cast_nullable_to_non_nullable
as String?,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as String?,attachmentCount: freezed == attachmentCount ? _self.attachmentCount : attachmentCount // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,responseCode: freezed == responseCode ? _self.responseCode : responseCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$NotificationDetailResponse {

@JsonKey(name: 'Loving') List<NotificationDetailItem>? get items;
/// Create a copy of NotificationDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationDetailResponseCopyWith<NotificationDetailResponse> get copyWith => _$NotificationDetailResponseCopyWithImpl<NotificationDetailResponse>(this as NotificationDetailResponse, _$identity);

  /// Serializes this NotificationDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationDetailResponse&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'NotificationDetailResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class $NotificationDetailResponseCopyWith<$Res>  {
  factory $NotificationDetailResponseCopyWith(NotificationDetailResponse value, $Res Function(NotificationDetailResponse) _then) = _$NotificationDetailResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<NotificationDetailItem>? items
});




}
/// @nodoc
class _$NotificationDetailResponseCopyWithImpl<$Res>
    implements $NotificationDetailResponseCopyWith<$Res> {
  _$NotificationDetailResponseCopyWithImpl(this._self, this._then);

  final NotificationDetailResponse _self;
  final $Res Function(NotificationDetailResponse) _then;

/// Create a copy of NotificationDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NotificationDetailItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationDetailResponse].
extension NotificationDetailResponsePatterns on NotificationDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _NotificationDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<NotificationDetailItem>? items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationDetailResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<NotificationDetailItem>? items)  $default,) {final _that = this;
switch (_that) {
case _NotificationDetailResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<NotificationDetailItem>? items)?  $default,) {final _that = this;
switch (_that) {
case _NotificationDetailResponse() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _NotificationDetailResponse implements NotificationDetailResponse {
  const _NotificationDetailResponse({@JsonKey(name: 'Loving') final  List<NotificationDetailItem>? items}): _items = items;
  factory _NotificationDetailResponse.fromJson(Map<String, dynamic> json) => _$NotificationDetailResponseFromJson(json);

 final  List<NotificationDetailItem>? _items;
@override@JsonKey(name: 'Loving') List<NotificationDetailItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of NotificationDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationDetailResponseCopyWith<_NotificationDetailResponse> get copyWith => __$NotificationDetailResponseCopyWithImpl<_NotificationDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationDetailResponse&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'NotificationDetailResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class _$NotificationDetailResponseCopyWith<$Res> implements $NotificationDetailResponseCopyWith<$Res> {
  factory _$NotificationDetailResponseCopyWith(_NotificationDetailResponse value, $Res Function(_NotificationDetailResponse) _then) = __$NotificationDetailResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<NotificationDetailItem>? items
});




}
/// @nodoc
class __$NotificationDetailResponseCopyWithImpl<$Res>
    implements _$NotificationDetailResponseCopyWith<$Res> {
  __$NotificationDetailResponseCopyWithImpl(this._self, this._then);

  final _NotificationDetailResponse _self;
  final $Res Function(_NotificationDetailResponse) _then;

/// Create a copy of NotificationDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,}) {
  return _then(_NotificationDetailResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NotificationDetailItem>?,
  ));
}


}


/// @nodoc
mixin _$NotificationDetailItem {

@JsonKey(name: 'Document_No') String? get documentNo;@JsonKey(name: 'Subject') String? get subject;@JsonKey(name: 'Description') String? get description;@JsonKey(name: 'Document_Date') String? get documentDate;@JsonKey(name: 'Attachment_Count') String? get attachmentCount;@JsonKey(name: 'Result') String? get result;
/// Create a copy of NotificationDetailItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationDetailItemCopyWith<NotificationDetailItem> get copyWith => _$NotificationDetailItemCopyWithImpl<NotificationDetailItem>(this as NotificationDetailItem, _$identity);

  /// Serializes this NotificationDetailItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationDetailItem&&(identical(other.documentNo, documentNo) || other.documentNo == documentNo)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.description, description) || other.description == description)&&(identical(other.documentDate, documentDate) || other.documentDate == documentDate)&&(identical(other.attachmentCount, attachmentCount) || other.attachmentCount == attachmentCount)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,documentNo,subject,description,documentDate,attachmentCount,result);

@override
String toString() {
  return 'NotificationDetailItem(documentNo: $documentNo, subject: $subject, description: $description, documentDate: $documentDate, attachmentCount: $attachmentCount, result: $result)';
}


}

/// @nodoc
abstract mixin class $NotificationDetailItemCopyWith<$Res>  {
  factory $NotificationDetailItemCopyWith(NotificationDetailItem value, $Res Function(NotificationDetailItem) _then) = _$NotificationDetailItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Document_No') String? documentNo,@JsonKey(name: 'Subject') String? subject,@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Document_Date') String? documentDate,@JsonKey(name: 'Attachment_Count') String? attachmentCount,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$NotificationDetailItemCopyWithImpl<$Res>
    implements $NotificationDetailItemCopyWith<$Res> {
  _$NotificationDetailItemCopyWithImpl(this._self, this._then);

  final NotificationDetailItem _self;
  final $Res Function(NotificationDetailItem) _then;

/// Create a copy of NotificationDetailItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documentNo = freezed,Object? subject = freezed,Object? description = freezed,Object? documentDate = freezed,Object? attachmentCount = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
documentNo: freezed == documentNo ? _self.documentNo : documentNo // ignore: cast_nullable_to_non_nullable
as String?,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as String?,attachmentCount: freezed == attachmentCount ? _self.attachmentCount : attachmentCount // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationDetailItem].
extension NotificationDetailItemPatterns on NotificationDetailItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationDetailItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationDetailItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationDetailItem value)  $default,){
final _that = this;
switch (_that) {
case _NotificationDetailItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationDetailItem value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationDetailItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Document_No')  String? documentNo, @JsonKey(name: 'Subject')  String? subject, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Document_Date')  String? documentDate, @JsonKey(name: 'Attachment_Count')  String? attachmentCount, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationDetailItem() when $default != null:
return $default(_that.documentNo,_that.subject,_that.description,_that.documentDate,_that.attachmentCount,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Document_No')  String? documentNo, @JsonKey(name: 'Subject')  String? subject, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Document_Date')  String? documentDate, @JsonKey(name: 'Attachment_Count')  String? attachmentCount, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _NotificationDetailItem():
return $default(_that.documentNo,_that.subject,_that.description,_that.documentDate,_that.attachmentCount,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Document_No')  String? documentNo, @JsonKey(name: 'Subject')  String? subject, @JsonKey(name: 'Description')  String? description, @JsonKey(name: 'Document_Date')  String? documentDate, @JsonKey(name: 'Attachment_Count')  String? attachmentCount, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _NotificationDetailItem() when $default != null:
return $default(_that.documentNo,_that.subject,_that.description,_that.documentDate,_that.attachmentCount,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _NotificationDetailItem implements NotificationDetailItem {
  const _NotificationDetailItem({@JsonKey(name: 'Document_No') this.documentNo, @JsonKey(name: 'Subject') this.subject, @JsonKey(name: 'Description') this.description, @JsonKey(name: 'Document_Date') this.documentDate, @JsonKey(name: 'Attachment_Count') this.attachmentCount, @JsonKey(name: 'Result') this.result});
  factory _NotificationDetailItem.fromJson(Map<String, dynamic> json) => _$NotificationDetailItemFromJson(json);

@override@JsonKey(name: 'Document_No') final  String? documentNo;
@override@JsonKey(name: 'Subject') final  String? subject;
@override@JsonKey(name: 'Description') final  String? description;
@override@JsonKey(name: 'Document_Date') final  String? documentDate;
@override@JsonKey(name: 'Attachment_Count') final  String? attachmentCount;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of NotificationDetailItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationDetailItemCopyWith<_NotificationDetailItem> get copyWith => __$NotificationDetailItemCopyWithImpl<_NotificationDetailItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationDetailItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationDetailItem&&(identical(other.documentNo, documentNo) || other.documentNo == documentNo)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.description, description) || other.description == description)&&(identical(other.documentDate, documentDate) || other.documentDate == documentDate)&&(identical(other.attachmentCount, attachmentCount) || other.attachmentCount == attachmentCount)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,documentNo,subject,description,documentDate,attachmentCount,result);

@override
String toString() {
  return 'NotificationDetailItem(documentNo: $documentNo, subject: $subject, description: $description, documentDate: $documentDate, attachmentCount: $attachmentCount, result: $result)';
}


}

/// @nodoc
abstract mixin class _$NotificationDetailItemCopyWith<$Res> implements $NotificationDetailItemCopyWith<$Res> {
  factory _$NotificationDetailItemCopyWith(_NotificationDetailItem value, $Res Function(_NotificationDetailItem) _then) = __$NotificationDetailItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Document_No') String? documentNo,@JsonKey(name: 'Subject') String? subject,@JsonKey(name: 'Description') String? description,@JsonKey(name: 'Document_Date') String? documentDate,@JsonKey(name: 'Attachment_Count') String? attachmentCount,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$NotificationDetailItemCopyWithImpl<$Res>
    implements _$NotificationDetailItemCopyWith<$Res> {
  __$NotificationDetailItemCopyWithImpl(this._self, this._then);

  final _NotificationDetailItem _self;
  final $Res Function(_NotificationDetailItem) _then;

/// Create a copy of NotificationDetailItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documentNo = freezed,Object? subject = freezed,Object? description = freezed,Object? documentDate = freezed,Object? attachmentCount = freezed,Object? result = freezed,}) {
  return _then(_NotificationDetailItem(
documentNo: freezed == documentNo ? _self.documentNo : documentNo // ignore: cast_nullable_to_non_nullable
as String?,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,documentDate: freezed == documentDate ? _self.documentDate : documentDate // ignore: cast_nullable_to_non_nullable
as String?,attachmentCount: freezed == attachmentCount ? _self.attachmentCount : attachmentCount // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$NotificationAttachmentResponse {

@JsonKey(name: 'Loving') List<NotificationAttachmentItem>? get items;
/// Create a copy of NotificationAttachmentResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationAttachmentResponseCopyWith<NotificationAttachmentResponse> get copyWith => _$NotificationAttachmentResponseCopyWithImpl<NotificationAttachmentResponse>(this as NotificationAttachmentResponse, _$identity);

  /// Serializes this NotificationAttachmentResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationAttachmentResponse&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'NotificationAttachmentResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class $NotificationAttachmentResponseCopyWith<$Res>  {
  factory $NotificationAttachmentResponseCopyWith(NotificationAttachmentResponse value, $Res Function(NotificationAttachmentResponse) _then) = _$NotificationAttachmentResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Loving') List<NotificationAttachmentItem>? items
});




}
/// @nodoc
class _$NotificationAttachmentResponseCopyWithImpl<$Res>
    implements $NotificationAttachmentResponseCopyWith<$Res> {
  _$NotificationAttachmentResponseCopyWithImpl(this._self, this._then);

  final NotificationAttachmentResponse _self;
  final $Res Function(NotificationAttachmentResponse) _then;

/// Create a copy of NotificationAttachmentResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = freezed,}) {
  return _then(_self.copyWith(
items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NotificationAttachmentItem>?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationAttachmentResponse].
extension NotificationAttachmentResponsePatterns on NotificationAttachmentResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationAttachmentResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationAttachmentResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationAttachmentResponse value)  $default,){
final _that = this;
switch (_that) {
case _NotificationAttachmentResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationAttachmentResponse value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationAttachmentResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<NotificationAttachmentItem>? items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationAttachmentResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Loving')  List<NotificationAttachmentItem>? items)  $default,) {final _that = this;
switch (_that) {
case _NotificationAttachmentResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Loving')  List<NotificationAttachmentItem>? items)?  $default,) {final _that = this;
switch (_that) {
case _NotificationAttachmentResponse() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _NotificationAttachmentResponse implements NotificationAttachmentResponse {
  const _NotificationAttachmentResponse({@JsonKey(name: 'Loving') final  List<NotificationAttachmentItem>? items}): _items = items;
  factory _NotificationAttachmentResponse.fromJson(Map<String, dynamic> json) => _$NotificationAttachmentResponseFromJson(json);

 final  List<NotificationAttachmentItem>? _items;
@override@JsonKey(name: 'Loving') List<NotificationAttachmentItem>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of NotificationAttachmentResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationAttachmentResponseCopyWith<_NotificationAttachmentResponse> get copyWith => __$NotificationAttachmentResponseCopyWithImpl<_NotificationAttachmentResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationAttachmentResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationAttachmentResponse&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'NotificationAttachmentResponse(items: $items)';
}


}

/// @nodoc
abstract mixin class _$NotificationAttachmentResponseCopyWith<$Res> implements $NotificationAttachmentResponseCopyWith<$Res> {
  factory _$NotificationAttachmentResponseCopyWith(_NotificationAttachmentResponse value, $Res Function(_NotificationAttachmentResponse) _then) = __$NotificationAttachmentResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Loving') List<NotificationAttachmentItem>? items
});




}
/// @nodoc
class __$NotificationAttachmentResponseCopyWithImpl<$Res>
    implements _$NotificationAttachmentResponseCopyWith<$Res> {
  __$NotificationAttachmentResponseCopyWithImpl(this._self, this._then);

  final _NotificationAttachmentResponse _self;
  final $Res Function(_NotificationAttachmentResponse) _then;

/// Create a copy of NotificationAttachmentResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = freezed,}) {
  return _then(_NotificationAttachmentResponse(
items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NotificationAttachmentItem>?,
  ));
}


}


/// @nodoc
mixin _$NotificationAttachmentItem {

@JsonKey(name: 'FileName') String? get fileName;@JsonKey(name: 'FILE_INFO') String? get fileInfo;@JsonKey(name: 'Result') String? get result;
/// Create a copy of NotificationAttachmentItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationAttachmentItemCopyWith<NotificationAttachmentItem> get copyWith => _$NotificationAttachmentItemCopyWithImpl<NotificationAttachmentItem>(this as NotificationAttachmentItem, _$identity);

  /// Serializes this NotificationAttachmentItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationAttachmentItem&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.fileInfo, fileInfo) || other.fileInfo == fileInfo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fileName,fileInfo,result);

@override
String toString() {
  return 'NotificationAttachmentItem(fileName: $fileName, fileInfo: $fileInfo, result: $result)';
}


}

/// @nodoc
abstract mixin class $NotificationAttachmentItemCopyWith<$Res>  {
  factory $NotificationAttachmentItemCopyWith(NotificationAttachmentItem value, $Res Function(NotificationAttachmentItem) _then) = _$NotificationAttachmentItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'FileName') String? fileName,@JsonKey(name: 'FILE_INFO') String? fileInfo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$NotificationAttachmentItemCopyWithImpl<$Res>
    implements $NotificationAttachmentItemCopyWith<$Res> {
  _$NotificationAttachmentItemCopyWithImpl(this._self, this._then);

  final NotificationAttachmentItem _self;
  final $Res Function(NotificationAttachmentItem) _then;

/// Create a copy of NotificationAttachmentItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fileName = freezed,Object? fileInfo = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,fileInfo: freezed == fileInfo ? _self.fileInfo : fileInfo // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationAttachmentItem].
extension NotificationAttachmentItemPatterns on NotificationAttachmentItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationAttachmentItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationAttachmentItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationAttachmentItem value)  $default,){
final _that = this;
switch (_that) {
case _NotificationAttachmentItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationAttachmentItem value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationAttachmentItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'FileName')  String? fileName, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationAttachmentItem() when $default != null:
return $default(_that.fileName,_that.fileInfo,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'FileName')  String? fileName, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _NotificationAttachmentItem():
return $default(_that.fileName,_that.fileInfo,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'FileName')  String? fileName, @JsonKey(name: 'FILE_INFO')  String? fileInfo, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _NotificationAttachmentItem() when $default != null:
return $default(_that.fileName,_that.fileInfo,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _NotificationAttachmentItem implements NotificationAttachmentItem {
  const _NotificationAttachmentItem({@JsonKey(name: 'FileName') this.fileName, @JsonKey(name: 'FILE_INFO') this.fileInfo, @JsonKey(name: 'Result') this.result});
  factory _NotificationAttachmentItem.fromJson(Map<String, dynamic> json) => _$NotificationAttachmentItemFromJson(json);

@override@JsonKey(name: 'FileName') final  String? fileName;
@override@JsonKey(name: 'FILE_INFO') final  String? fileInfo;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of NotificationAttachmentItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationAttachmentItemCopyWith<_NotificationAttachmentItem> get copyWith => __$NotificationAttachmentItemCopyWithImpl<_NotificationAttachmentItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationAttachmentItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationAttachmentItem&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.fileInfo, fileInfo) || other.fileInfo == fileInfo)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fileName,fileInfo,result);

@override
String toString() {
  return 'NotificationAttachmentItem(fileName: $fileName, fileInfo: $fileInfo, result: $result)';
}


}

/// @nodoc
abstract mixin class _$NotificationAttachmentItemCopyWith<$Res> implements $NotificationAttachmentItemCopyWith<$Res> {
  factory _$NotificationAttachmentItemCopyWith(_NotificationAttachmentItem value, $Res Function(_NotificationAttachmentItem) _then) = __$NotificationAttachmentItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'FileName') String? fileName,@JsonKey(name: 'FILE_INFO') String? fileInfo,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$NotificationAttachmentItemCopyWithImpl<$Res>
    implements _$NotificationAttachmentItemCopyWith<$Res> {
  __$NotificationAttachmentItemCopyWithImpl(this._self, this._then);

  final _NotificationAttachmentItem _self;
  final $Res Function(_NotificationAttachmentItem) _then;

/// Create a copy of NotificationAttachmentItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fileName = freezed,Object? fileInfo = freezed,Object? result = freezed,}) {
  return _then(_NotificationAttachmentItem(
fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,fileInfo: freezed == fileInfo ? _self.fileInfo : fileInfo // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
