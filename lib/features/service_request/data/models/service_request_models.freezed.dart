// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_request_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServiceRequestListResponse {

@JsonKey(name: 'ServiceRequestGetRegister') List<ServiceRequestRow>? get rows;@JsonKey(name: 'Error_Msg') String? get errorMsg;
/// Create a copy of ServiceRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceRequestListResponseCopyWith<ServiceRequestListResponse> get copyWith => _$ServiceRequestListResponseCopyWithImpl<ServiceRequestListResponse>(this as ServiceRequestListResponse, _$identity);

  /// Serializes this ServiceRequestListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceRequestListResponse&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows),errorMsg);

@override
String toString() {
  return 'ServiceRequestListResponse(rows: $rows, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class $ServiceRequestListResponseCopyWith<$Res>  {
  factory $ServiceRequestListResponseCopyWith(ServiceRequestListResponse value, $Res Function(ServiceRequestListResponse) _then) = _$ServiceRequestListResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'ServiceRequestGetRegister') List<ServiceRequestRow>? rows,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class _$ServiceRequestListResponseCopyWithImpl<$Res>
    implements $ServiceRequestListResponseCopyWith<$Res> {
  _$ServiceRequestListResponseCopyWithImpl(this._self, this._then);

  final ServiceRequestListResponse _self;
  final $Res Function(ServiceRequestListResponse) _then;

/// Create a copy of ServiceRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,Object? errorMsg = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<ServiceRequestRow>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceRequestListResponse].
extension ServiceRequestListResponsePatterns on ServiceRequestListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceRequestListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceRequestListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceRequestListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ServiceRequestListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceRequestListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceRequestListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'ServiceRequestGetRegister')  List<ServiceRequestRow>? rows, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceRequestListResponse() when $default != null:
return $default(_that.rows,_that.errorMsg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'ServiceRequestGetRegister')  List<ServiceRequestRow>? rows, @JsonKey(name: 'Error_Msg')  String? errorMsg)  $default,) {final _that = this;
switch (_that) {
case _ServiceRequestListResponse():
return $default(_that.rows,_that.errorMsg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'ServiceRequestGetRegister')  List<ServiceRequestRow>? rows, @JsonKey(name: 'Error_Msg')  String? errorMsg)?  $default,) {final _that = this;
switch (_that) {
case _ServiceRequestListResponse() when $default != null:
return $default(_that.rows,_that.errorMsg);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ServiceRequestListResponse implements ServiceRequestListResponse {
  const _ServiceRequestListResponse({@JsonKey(name: 'ServiceRequestGetRegister') final  List<ServiceRequestRow>? rows, @JsonKey(name: 'Error_Msg') this.errorMsg}): _rows = rows;
  factory _ServiceRequestListResponse.fromJson(Map<String, dynamic> json) => _$ServiceRequestListResponseFromJson(json);

 final  List<ServiceRequestRow>? _rows;
@override@JsonKey(name: 'ServiceRequestGetRegister') List<ServiceRequestRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error_Msg') final  String? errorMsg;

/// Create a copy of ServiceRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceRequestListResponseCopyWith<_ServiceRequestListResponse> get copyWith => __$ServiceRequestListResponseCopyWithImpl<_ServiceRequestListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceRequestListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceRequestListResponse&&const DeepCollectionEquality().equals(other._rows, _rows)&&(identical(other.errorMsg, errorMsg) || other.errorMsg == errorMsg));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows),errorMsg);

@override
String toString() {
  return 'ServiceRequestListResponse(rows: $rows, errorMsg: $errorMsg)';
}


}

/// @nodoc
abstract mixin class _$ServiceRequestListResponseCopyWith<$Res> implements $ServiceRequestListResponseCopyWith<$Res> {
  factory _$ServiceRequestListResponseCopyWith(_ServiceRequestListResponse value, $Res Function(_ServiceRequestListResponse) _then) = __$ServiceRequestListResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'ServiceRequestGetRegister') List<ServiceRequestRow>? rows,@JsonKey(name: 'Error_Msg') String? errorMsg
});




}
/// @nodoc
class __$ServiceRequestListResponseCopyWithImpl<$Res>
    implements _$ServiceRequestListResponseCopyWith<$Res> {
  __$ServiceRequestListResponseCopyWithImpl(this._self, this._then);

  final _ServiceRequestListResponse _self;
  final $Res Function(_ServiceRequestListResponse) _then;

/// Create a copy of ServiceRequestListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,Object? errorMsg = freezed,}) {
  return _then(_ServiceRequestListResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<ServiceRequestRow>?,errorMsg: freezed == errorMsg ? _self.errorMsg : errorMsg // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ServiceRequestRow {

@JsonKey(name: 'Doc_Code') String? get docCode;@JsonKey(name: 'Doc_Date') String? get docDate;@JsonKey(name: 'MP_Name') String? get mpName;@JsonKey(name: 'MP_Code') String? get mpCode;@JsonKey(name: 'MP_Code_VLC_Uploader') String? get mpCodeVlcUploader;@JsonKey(name: 'VLC_Name') String? get vlcName;@JsonKey(name: 'Type') String? get type;@JsonKey(name: 'Remarks') String? get remarks;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ServiceRequestRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceRequestRowCopyWith<ServiceRequestRow> get copyWith => _$ServiceRequestRowCopyWithImpl<ServiceRequestRow>(this as ServiceRequestRow, _$identity);

  /// Serializes this ServiceRequestRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceRequestRow&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.type, type) || other.type == type)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,docDate,mpName,mpCode,mpCodeVlcUploader,vlcName,type,remarks,result);

@override
String toString() {
  return 'ServiceRequestRow(docCode: $docCode, docDate: $docDate, mpName: $mpName, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, vlcName: $vlcName, type: $type, remarks: $remarks, result: $result)';
}


}

/// @nodoc
abstract mixin class $ServiceRequestRowCopyWith<$Res>  {
  factory $ServiceRequestRowCopyWith(ServiceRequestRow value, $Res Function(ServiceRequestRow) _then) = _$ServiceRequestRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Doc_Code') String? docCode,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Type') String? type,@JsonKey(name: 'Remarks') String? remarks,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ServiceRequestRowCopyWithImpl<$Res>
    implements $ServiceRequestRowCopyWith<$Res> {
  _$ServiceRequestRowCopyWithImpl(this._self, this._then);

  final ServiceRequestRow _self;
  final $Res Function(ServiceRequestRow) _then;

/// Create a copy of ServiceRequestRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? docCode = freezed,Object? docDate = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? vlcName = freezed,Object? type = freezed,Object? remarks = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
docCode: freezed == docCode ? _self.docCode : docCode // ignore: cast_nullable_to_non_nullable
as String?,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceRequestRow].
extension ServiceRequestRowPatterns on ServiceRequestRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceRequestRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceRequestRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceRequestRow value)  $default,){
final _that = this;
switch (_that) {
case _ServiceRequestRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceRequestRow value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceRequestRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Type')  String? type, @JsonKey(name: 'Remarks')  String? remarks, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceRequestRow() when $default != null:
return $default(_that.docCode,_that.docDate,_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.vlcName,_that.type,_that.remarks,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Type')  String? type, @JsonKey(name: 'Remarks')  String? remarks, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ServiceRequestRow():
return $default(_that.docCode,_that.docDate,_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.vlcName,_that.type,_that.remarks,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'VLC_Name')  String? vlcName, @JsonKey(name: 'Type')  String? type, @JsonKey(name: 'Remarks')  String? remarks, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ServiceRequestRow() when $default != null:
return $default(_that.docCode,_that.docDate,_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.vlcName,_that.type,_that.remarks,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ServiceRequestRow implements ServiceRequestRow {
  const _ServiceRequestRow({@JsonKey(name: 'Doc_Code') this.docCode, @JsonKey(name: 'Doc_Date') this.docDate, @JsonKey(name: 'MP_Name') this.mpName, @JsonKey(name: 'MP_Code') this.mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader') this.mpCodeVlcUploader, @JsonKey(name: 'VLC_Name') this.vlcName, @JsonKey(name: 'Type') this.type, @JsonKey(name: 'Remarks') this.remarks, @JsonKey(name: 'Result') this.result});
  factory _ServiceRequestRow.fromJson(Map<String, dynamic> json) => _$ServiceRequestRowFromJson(json);

@override@JsonKey(name: 'Doc_Code') final  String? docCode;
@override@JsonKey(name: 'Doc_Date') final  String? docDate;
@override@JsonKey(name: 'MP_Name') final  String? mpName;
@override@JsonKey(name: 'MP_Code') final  String? mpCode;
@override@JsonKey(name: 'MP_Code_VLC_Uploader') final  String? mpCodeVlcUploader;
@override@JsonKey(name: 'VLC_Name') final  String? vlcName;
@override@JsonKey(name: 'Type') final  String? type;
@override@JsonKey(name: 'Remarks') final  String? remarks;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ServiceRequestRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceRequestRowCopyWith<_ServiceRequestRow> get copyWith => __$ServiceRequestRowCopyWithImpl<_ServiceRequestRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceRequestRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceRequestRow&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.vlcName, vlcName) || other.vlcName == vlcName)&&(identical(other.type, type) || other.type == type)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,docDate,mpName,mpCode,mpCodeVlcUploader,vlcName,type,remarks,result);

@override
String toString() {
  return 'ServiceRequestRow(docCode: $docCode, docDate: $docDate, mpName: $mpName, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, vlcName: $vlcName, type: $type, remarks: $remarks, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ServiceRequestRowCopyWith<$Res> implements $ServiceRequestRowCopyWith<$Res> {
  factory _$ServiceRequestRowCopyWith(_ServiceRequestRow value, $Res Function(_ServiceRequestRow) _then) = __$ServiceRequestRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Doc_Code') String? docCode,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'VLC_Name') String? vlcName,@JsonKey(name: 'Type') String? type,@JsonKey(name: 'Remarks') String? remarks,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ServiceRequestRowCopyWithImpl<$Res>
    implements _$ServiceRequestRowCopyWith<$Res> {
  __$ServiceRequestRowCopyWithImpl(this._self, this._then);

  final _ServiceRequestRow _self;
  final $Res Function(_ServiceRequestRow) _then;

/// Create a copy of ServiceRequestRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? docCode = freezed,Object? docDate = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? vlcName = freezed,Object? type = freezed,Object? remarks = freezed,Object? result = freezed,}) {
  return _then(_ServiceRequestRow(
docCode: freezed == docCode ? _self.docCode : docCode // ignore: cast_nullable_to_non_nullable
as String?,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,vlcName: freezed == vlcName ? _self.vlcName : vlcName // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ServiceRequestDetailResponse {

@JsonKey(name: 'ServiceRequestGetData') List<ServiceRequestDetail>? get data;@JsonKey(name: 'Error') String? get error;
/// Create a copy of ServiceRequestDetailResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceRequestDetailResponseCopyWith<ServiceRequestDetailResponse> get copyWith => _$ServiceRequestDetailResponseCopyWithImpl<ServiceRequestDetailResponse>(this as ServiceRequestDetailResponse, _$identity);

  /// Serializes this ServiceRequestDetailResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceRequestDetailResponse&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),error);

@override
String toString() {
  return 'ServiceRequestDetailResponse(data: $data, error: $error)';
}


}

/// @nodoc
abstract mixin class $ServiceRequestDetailResponseCopyWith<$Res>  {
  factory $ServiceRequestDetailResponseCopyWith(ServiceRequestDetailResponse value, $Res Function(ServiceRequestDetailResponse) _then) = _$ServiceRequestDetailResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'ServiceRequestGetData') List<ServiceRequestDetail>? data,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$ServiceRequestDetailResponseCopyWithImpl<$Res>
    implements $ServiceRequestDetailResponseCopyWith<$Res> {
  _$ServiceRequestDetailResponseCopyWithImpl(this._self, this._then);

  final ServiceRequestDetailResponse _self;
  final $Res Function(ServiceRequestDetailResponse) _then;

/// Create a copy of ServiceRequestDetailResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<ServiceRequestDetail>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceRequestDetailResponse].
extension ServiceRequestDetailResponsePatterns on ServiceRequestDetailResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceRequestDetailResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceRequestDetailResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceRequestDetailResponse value)  $default,){
final _that = this;
switch (_that) {
case _ServiceRequestDetailResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceRequestDetailResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceRequestDetailResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'ServiceRequestGetData')  List<ServiceRequestDetail>? data, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceRequestDetailResponse() when $default != null:
return $default(_that.data,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'ServiceRequestGetData')  List<ServiceRequestDetail>? data, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _ServiceRequestDetailResponse():
return $default(_that.data,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'ServiceRequestGetData')  List<ServiceRequestDetail>? data, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ServiceRequestDetailResponse() when $default != null:
return $default(_that.data,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ServiceRequestDetailResponse implements ServiceRequestDetailResponse {
  const _ServiceRequestDetailResponse({@JsonKey(name: 'ServiceRequestGetData') final  List<ServiceRequestDetail>? data, @JsonKey(name: 'Error') this.error}): _data = data;
  factory _ServiceRequestDetailResponse.fromJson(Map<String, dynamic> json) => _$ServiceRequestDetailResponseFromJson(json);

 final  List<ServiceRequestDetail>? _data;
@override@JsonKey(name: 'ServiceRequestGetData') List<ServiceRequestDetail>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of ServiceRequestDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceRequestDetailResponseCopyWith<_ServiceRequestDetailResponse> get copyWith => __$ServiceRequestDetailResponseCopyWithImpl<_ServiceRequestDetailResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceRequestDetailResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceRequestDetailResponse&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),error);

@override
String toString() {
  return 'ServiceRequestDetailResponse(data: $data, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ServiceRequestDetailResponseCopyWith<$Res> implements $ServiceRequestDetailResponseCopyWith<$Res> {
  factory _$ServiceRequestDetailResponseCopyWith(_ServiceRequestDetailResponse value, $Res Function(_ServiceRequestDetailResponse) _then) = __$ServiceRequestDetailResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'ServiceRequestGetData') List<ServiceRequestDetail>? data,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$ServiceRequestDetailResponseCopyWithImpl<$Res>
    implements _$ServiceRequestDetailResponseCopyWith<$Res> {
  __$ServiceRequestDetailResponseCopyWithImpl(this._self, this._then);

  final _ServiceRequestDetailResponse _self;
  final $Res Function(_ServiceRequestDetailResponse) _then;

/// Create a copy of ServiceRequestDetailResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? error = freezed,}) {
  return _then(_ServiceRequestDetailResponse(
data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<ServiceRequestDetail>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ServiceRequestDetail {

@JsonKey(name: 'Doc_Code') String? get docCode;@JsonKey(name: 'Doc_Date') String? get docDate;@JsonKey(name: 'MP_Name') String? get mpName;@JsonKey(name: 'MP_Code') String? get mpCode;@JsonKey(name: 'MP_Code_VLC_Uploader') String? get mpCodeVlcUploader;@JsonKey(name: 'Type') String? get type;@JsonKey(name: 'Remarks') String? get remarks;@JsonKey(name: 'Result') String? get result;
/// Create a copy of ServiceRequestDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceRequestDetailCopyWith<ServiceRequestDetail> get copyWith => _$ServiceRequestDetailCopyWithImpl<ServiceRequestDetail>(this as ServiceRequestDetail, _$identity);

  /// Serializes this ServiceRequestDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceRequestDetail&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.type, type) || other.type == type)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,docDate,mpName,mpCode,mpCodeVlcUploader,type,remarks,result);

@override
String toString() {
  return 'ServiceRequestDetail(docCode: $docCode, docDate: $docDate, mpName: $mpName, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, type: $type, remarks: $remarks, result: $result)';
}


}

/// @nodoc
abstract mixin class $ServiceRequestDetailCopyWith<$Res>  {
  factory $ServiceRequestDetailCopyWith(ServiceRequestDetail value, $Res Function(ServiceRequestDetail) _then) = _$ServiceRequestDetailCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Doc_Code') String? docCode,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Type') String? type,@JsonKey(name: 'Remarks') String? remarks,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$ServiceRequestDetailCopyWithImpl<$Res>
    implements $ServiceRequestDetailCopyWith<$Res> {
  _$ServiceRequestDetailCopyWithImpl(this._self, this._then);

  final ServiceRequestDetail _self;
  final $Res Function(ServiceRequestDetail) _then;

/// Create a copy of ServiceRequestDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? docCode = freezed,Object? docDate = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? type = freezed,Object? remarks = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
docCode: freezed == docCode ? _self.docCode : docCode // ignore: cast_nullable_to_non_nullable
as String?,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceRequestDetail].
extension ServiceRequestDetailPatterns on ServiceRequestDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceRequestDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceRequestDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceRequestDetail value)  $default,){
final _that = this;
switch (_that) {
case _ServiceRequestDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceRequestDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceRequestDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Type')  String? type, @JsonKey(name: 'Remarks')  String? remarks, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceRequestDetail() when $default != null:
return $default(_that.docCode,_that.docDate,_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.type,_that.remarks,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Type')  String? type, @JsonKey(name: 'Remarks')  String? remarks, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _ServiceRequestDetail():
return $default(_that.docCode,_that.docDate,_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.type,_that.remarks,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Doc_Code')  String? docCode, @JsonKey(name: 'Doc_Date')  String? docDate, @JsonKey(name: 'MP_Name')  String? mpName, @JsonKey(name: 'MP_Code')  String? mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader')  String? mpCodeVlcUploader, @JsonKey(name: 'Type')  String? type, @JsonKey(name: 'Remarks')  String? remarks, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _ServiceRequestDetail() when $default != null:
return $default(_that.docCode,_that.docDate,_that.mpName,_that.mpCode,_that.mpCodeVlcUploader,_that.type,_that.remarks,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ServiceRequestDetail implements ServiceRequestDetail {
  const _ServiceRequestDetail({@JsonKey(name: 'Doc_Code') this.docCode, @JsonKey(name: 'Doc_Date') this.docDate, @JsonKey(name: 'MP_Name') this.mpName, @JsonKey(name: 'MP_Code') this.mpCode, @JsonKey(name: 'MP_Code_VLC_Uploader') this.mpCodeVlcUploader, @JsonKey(name: 'Type') this.type, @JsonKey(name: 'Remarks') this.remarks, @JsonKey(name: 'Result') this.result});
  factory _ServiceRequestDetail.fromJson(Map<String, dynamic> json) => _$ServiceRequestDetailFromJson(json);

@override@JsonKey(name: 'Doc_Code') final  String? docCode;
@override@JsonKey(name: 'Doc_Date') final  String? docDate;
@override@JsonKey(name: 'MP_Name') final  String? mpName;
@override@JsonKey(name: 'MP_Code') final  String? mpCode;
@override@JsonKey(name: 'MP_Code_VLC_Uploader') final  String? mpCodeVlcUploader;
@override@JsonKey(name: 'Type') final  String? type;
@override@JsonKey(name: 'Remarks') final  String? remarks;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of ServiceRequestDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceRequestDetailCopyWith<_ServiceRequestDetail> get copyWith => __$ServiceRequestDetailCopyWithImpl<_ServiceRequestDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceRequestDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceRequestDetail&&(identical(other.docCode, docCode) || other.docCode == docCode)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.mpName, mpName) || other.mpName == mpName)&&(identical(other.mpCode, mpCode) || other.mpCode == mpCode)&&(identical(other.mpCodeVlcUploader, mpCodeVlcUploader) || other.mpCodeVlcUploader == mpCodeVlcUploader)&&(identical(other.type, type) || other.type == type)&&(identical(other.remarks, remarks) || other.remarks == remarks)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,docCode,docDate,mpName,mpCode,mpCodeVlcUploader,type,remarks,result);

@override
String toString() {
  return 'ServiceRequestDetail(docCode: $docCode, docDate: $docDate, mpName: $mpName, mpCode: $mpCode, mpCodeVlcUploader: $mpCodeVlcUploader, type: $type, remarks: $remarks, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ServiceRequestDetailCopyWith<$Res> implements $ServiceRequestDetailCopyWith<$Res> {
  factory _$ServiceRequestDetailCopyWith(_ServiceRequestDetail value, $Res Function(_ServiceRequestDetail) _then) = __$ServiceRequestDetailCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Doc_Code') String? docCode,@JsonKey(name: 'Doc_Date') String? docDate,@JsonKey(name: 'MP_Name') String? mpName,@JsonKey(name: 'MP_Code') String? mpCode,@JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,@JsonKey(name: 'Type') String? type,@JsonKey(name: 'Remarks') String? remarks,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$ServiceRequestDetailCopyWithImpl<$Res>
    implements _$ServiceRequestDetailCopyWith<$Res> {
  __$ServiceRequestDetailCopyWithImpl(this._self, this._then);

  final _ServiceRequestDetail _self;
  final $Res Function(_ServiceRequestDetail) _then;

/// Create a copy of ServiceRequestDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? docCode = freezed,Object? docDate = freezed,Object? mpName = freezed,Object? mpCode = freezed,Object? mpCodeVlcUploader = freezed,Object? type = freezed,Object? remarks = freezed,Object? result = freezed,}) {
  return _then(_ServiceRequestDetail(
docCode: freezed == docCode ? _self.docCode : docCode // ignore: cast_nullable_to_non_nullable
as String?,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,mpName: freezed == mpName ? _self.mpName : mpName // ignore: cast_nullable_to_non_nullable
as String?,mpCode: freezed == mpCode ? _self.mpCode : mpCode // ignore: cast_nullable_to_non_nullable
as String?,mpCodeVlcUploader: freezed == mpCodeVlcUploader ? _self.mpCodeVlcUploader : mpCodeVlcUploader // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ServiceRequestSaveResponse {

@JsonKey(name: 'Response') String? get response;@JsonKey(name: 'Error') String? get error;
/// Create a copy of ServiceRequestSaveResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServiceRequestSaveResponseCopyWith<ServiceRequestSaveResponse> get copyWith => _$ServiceRequestSaveResponseCopyWithImpl<ServiceRequestSaveResponse>(this as ServiceRequestSaveResponse, _$identity);

  /// Serializes this ServiceRequestSaveResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceRequestSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'ServiceRequestSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class $ServiceRequestSaveResponseCopyWith<$Res>  {
  factory $ServiceRequestSaveResponseCopyWith(ServiceRequestSaveResponse value, $Res Function(ServiceRequestSaveResponse) _then) = _$ServiceRequestSaveResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class _$ServiceRequestSaveResponseCopyWithImpl<$Res>
    implements $ServiceRequestSaveResponseCopyWith<$Res> {
  _$ServiceRequestSaveResponseCopyWithImpl(this._self, this._then);

  final ServiceRequestSaveResponse _self;
  final $Res Function(ServiceRequestSaveResponse) _then;

/// Create a copy of ServiceRequestSaveResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServiceRequestSaveResponse].
extension ServiceRequestSaveResponsePatterns on ServiceRequestSaveResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServiceRequestSaveResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServiceRequestSaveResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServiceRequestSaveResponse value)  $default,){
final _that = this;
switch (_that) {
case _ServiceRequestSaveResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServiceRequestSaveResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ServiceRequestSaveResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServiceRequestSaveResponse() when $default != null:
return $default(_that.response,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)  $default,) {final _that = this;
switch (_that) {
case _ServiceRequestSaveResponse():
return $default(_that.response,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'Response')  String? response, @JsonKey(name: 'Error')  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ServiceRequestSaveResponse() when $default != null:
return $default(_that.response,_that.error);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _ServiceRequestSaveResponse implements ServiceRequestSaveResponse {
  const _ServiceRequestSaveResponse({@JsonKey(name: 'Response') this.response, @JsonKey(name: 'Error') this.error});
  factory _ServiceRequestSaveResponse.fromJson(Map<String, dynamic> json) => _$ServiceRequestSaveResponseFromJson(json);

@override@JsonKey(name: 'Response') final  String? response;
@override@JsonKey(name: 'Error') final  String? error;

/// Create a copy of ServiceRequestSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceRequestSaveResponseCopyWith<_ServiceRequestSaveResponse> get copyWith => __$ServiceRequestSaveResponseCopyWithImpl<_ServiceRequestSaveResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServiceRequestSaveResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceRequestSaveResponse&&(identical(other.response, response) || other.response == response)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,response,error);

@override
String toString() {
  return 'ServiceRequestSaveResponse(response: $response, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ServiceRequestSaveResponseCopyWith<$Res> implements $ServiceRequestSaveResponseCopyWith<$Res> {
  factory _$ServiceRequestSaveResponseCopyWith(_ServiceRequestSaveResponse value, $Res Function(_ServiceRequestSaveResponse) _then) = __$ServiceRequestSaveResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Response') String? response,@JsonKey(name: 'Error') String? error
});




}
/// @nodoc
class __$ServiceRequestSaveResponseCopyWithImpl<$Res>
    implements _$ServiceRequestSaveResponseCopyWith<$Res> {
  __$ServiceRequestSaveResponseCopyWithImpl(this._self, this._then);

  final _ServiceRequestSaveResponse _self;
  final $Res Function(_ServiceRequestSaveResponse) _then;

/// Create a copy of ServiceRequestSaveResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? response = freezed,Object? error = freezed,}) {
  return _then(_ServiceRequestSaveResponse(
response: freezed == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
