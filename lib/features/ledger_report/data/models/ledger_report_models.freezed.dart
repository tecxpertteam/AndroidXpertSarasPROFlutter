// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ledger_report_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LedgerReportResponse {

@JsonKey(name: 'GetVendorCustomerLedger') List<LedgerRow>? get rows;
/// Create a copy of LedgerReportResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedgerReportResponseCopyWith<LedgerReportResponse> get copyWith => _$LedgerReportResponseCopyWithImpl<LedgerReportResponse>(this as LedgerReportResponse, _$identity);

  /// Serializes this LedgerReportResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedgerReportResponse&&const DeepCollectionEquality().equals(other.rows, rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rows));

@override
String toString() {
  return 'LedgerReportResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class $LedgerReportResponseCopyWith<$Res>  {
  factory $LedgerReportResponseCopyWith(LedgerReportResponse value, $Res Function(LedgerReportResponse) _then) = _$LedgerReportResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'GetVendorCustomerLedger') List<LedgerRow>? rows
});




}
/// @nodoc
class _$LedgerReportResponseCopyWithImpl<$Res>
    implements $LedgerReportResponseCopyWith<$Res> {
  _$LedgerReportResponseCopyWithImpl(this._self, this._then);

  final LedgerReportResponse _self;
  final $Res Function(LedgerReportResponse) _then;

/// Create a copy of LedgerReportResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = freezed,}) {
  return _then(_self.copyWith(
rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<LedgerRow>?,
  ));
}

}


/// Adds pattern-matching-related methods to [LedgerReportResponse].
extension LedgerReportResponsePatterns on LedgerReportResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedgerReportResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedgerReportResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedgerReportResponse value)  $default,){
final _that = this;
switch (_that) {
case _LedgerReportResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedgerReportResponse value)?  $default,){
final _that = this;
switch (_that) {
case _LedgerReportResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetVendorCustomerLedger')  List<LedgerRow>? rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedgerReportResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'GetVendorCustomerLedger')  List<LedgerRow>? rows)  $default,) {final _that = this;
switch (_that) {
case _LedgerReportResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'GetVendorCustomerLedger')  List<LedgerRow>? rows)?  $default,) {final _that = this;
switch (_that) {
case _LedgerReportResponse() when $default != null:
return $default(_that.rows);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _LedgerReportResponse implements LedgerReportResponse {
  const _LedgerReportResponse({@JsonKey(name: 'GetVendorCustomerLedger') final  List<LedgerRow>? rows}): _rows = rows;
  factory _LedgerReportResponse.fromJson(Map<String, dynamic> json) => _$LedgerReportResponseFromJson(json);

 final  List<LedgerRow>? _rows;
@override@JsonKey(name: 'GetVendorCustomerLedger') List<LedgerRow>? get rows {
  final value = _rows;
  if (value == null) return null;
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of LedgerReportResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedgerReportResponseCopyWith<_LedgerReportResponse> get copyWith => __$LedgerReportResponseCopyWithImpl<_LedgerReportResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LedgerReportResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedgerReportResponse&&const DeepCollectionEquality().equals(other._rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'LedgerReportResponse(rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$LedgerReportResponseCopyWith<$Res> implements $LedgerReportResponseCopyWith<$Res> {
  factory _$LedgerReportResponseCopyWith(_LedgerReportResponse value, $Res Function(_LedgerReportResponse) _then) = __$LedgerReportResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'GetVendorCustomerLedger') List<LedgerRow>? rows
});




}
/// @nodoc
class __$LedgerReportResponseCopyWithImpl<$Res>
    implements _$LedgerReportResponseCopyWith<$Res> {
  __$LedgerReportResponseCopyWithImpl(this._self, this._then);

  final _LedgerReportResponse _self;
  final $Res Function(_LedgerReportResponse) _then;

/// Create a copy of LedgerReportResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = freezed,}) {
  return _then(_LedgerReportResponse(
rows: freezed == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<LedgerRow>?,
  ));
}


}


/// @nodoc
mixin _$LedgerRow {

@JsonKey(name: 'RowNo') String? get rowNo;@JsonKey(name: 'DocNo') String? get docNo;@JsonKey(name: 'DocDate') String? get docDate;@JsonKey(name: 'DocType') String? get docType;@JsonKey(name: 'SourceCode') String? get sourceCode;@JsonKey(name: 'DocNarr') String? get docNarr;@JsonKey(name: 'Amount') String? get amount;@JsonKey(name: 'Result') String? get result;
/// Create a copy of LedgerRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LedgerRowCopyWith<LedgerRow> get copyWith => _$LedgerRowCopyWithImpl<LedgerRow>(this as LedgerRow, _$identity);

  /// Serializes this LedgerRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LedgerRow&&(identical(other.rowNo, rowNo) || other.rowNo == rowNo)&&(identical(other.docNo, docNo) || other.docNo == docNo)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.docType, docType) || other.docType == docType)&&(identical(other.sourceCode, sourceCode) || other.sourceCode == sourceCode)&&(identical(other.docNarr, docNarr) || other.docNarr == docNarr)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rowNo,docNo,docDate,docType,sourceCode,docNarr,amount,result);

@override
String toString() {
  return 'LedgerRow(rowNo: $rowNo, docNo: $docNo, docDate: $docDate, docType: $docType, sourceCode: $sourceCode, docNarr: $docNarr, amount: $amount, result: $result)';
}


}

/// @nodoc
abstract mixin class $LedgerRowCopyWith<$Res>  {
  factory $LedgerRowCopyWith(LedgerRow value, $Res Function(LedgerRow) _then) = _$LedgerRowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'RowNo') String? rowNo,@JsonKey(name: 'DocNo') String? docNo,@JsonKey(name: 'DocDate') String? docDate,@JsonKey(name: 'DocType') String? docType,@JsonKey(name: 'SourceCode') String? sourceCode,@JsonKey(name: 'DocNarr') String? docNarr,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class _$LedgerRowCopyWithImpl<$Res>
    implements $LedgerRowCopyWith<$Res> {
  _$LedgerRowCopyWithImpl(this._self, this._then);

  final LedgerRow _self;
  final $Res Function(LedgerRow) _then;

/// Create a copy of LedgerRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rowNo = freezed,Object? docNo = freezed,Object? docDate = freezed,Object? docType = freezed,Object? sourceCode = freezed,Object? docNarr = freezed,Object? amount = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
rowNo: freezed == rowNo ? _self.rowNo : rowNo // ignore: cast_nullable_to_non_nullable
as String?,docNo: freezed == docNo ? _self.docNo : docNo // ignore: cast_nullable_to_non_nullable
as String?,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,docType: freezed == docType ? _self.docType : docType // ignore: cast_nullable_to_non_nullable
as String?,sourceCode: freezed == sourceCode ? _self.sourceCode : sourceCode // ignore: cast_nullable_to_non_nullable
as String?,docNarr: freezed == docNarr ? _self.docNarr : docNarr // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LedgerRow].
extension LedgerRowPatterns on LedgerRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LedgerRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LedgerRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LedgerRow value)  $default,){
final _that = this;
switch (_that) {
case _LedgerRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LedgerRow value)?  $default,){
final _that = this;
switch (_that) {
case _LedgerRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'RowNo')  String? rowNo, @JsonKey(name: 'DocNo')  String? docNo, @JsonKey(name: 'DocDate')  String? docDate, @JsonKey(name: 'DocType')  String? docType, @JsonKey(name: 'SourceCode')  String? sourceCode, @JsonKey(name: 'DocNarr')  String? docNarr, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Result')  String? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LedgerRow() when $default != null:
return $default(_that.rowNo,_that.docNo,_that.docDate,_that.docType,_that.sourceCode,_that.docNarr,_that.amount,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'RowNo')  String? rowNo, @JsonKey(name: 'DocNo')  String? docNo, @JsonKey(name: 'DocDate')  String? docDate, @JsonKey(name: 'DocType')  String? docType, @JsonKey(name: 'SourceCode')  String? sourceCode, @JsonKey(name: 'DocNarr')  String? docNarr, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Result')  String? result)  $default,) {final _that = this;
switch (_that) {
case _LedgerRow():
return $default(_that.rowNo,_that.docNo,_that.docDate,_that.docType,_that.sourceCode,_that.docNarr,_that.amount,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'RowNo')  String? rowNo, @JsonKey(name: 'DocNo')  String? docNo, @JsonKey(name: 'DocDate')  String? docDate, @JsonKey(name: 'DocType')  String? docType, @JsonKey(name: 'SourceCode')  String? sourceCode, @JsonKey(name: 'DocNarr')  String? docNarr, @JsonKey(name: 'Amount')  String? amount, @JsonKey(name: 'Result')  String? result)?  $default,) {final _that = this;
switch (_that) {
case _LedgerRow() when $default != null:
return $default(_that.rowNo,_that.docNo,_that.docDate,_that.docType,_that.sourceCode,_that.docNarr,_that.amount,_that.result);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(converters: asmxJsonConverters)
class _LedgerRow implements LedgerRow {
  const _LedgerRow({@JsonKey(name: 'RowNo') this.rowNo, @JsonKey(name: 'DocNo') this.docNo, @JsonKey(name: 'DocDate') this.docDate, @JsonKey(name: 'DocType') this.docType, @JsonKey(name: 'SourceCode') this.sourceCode, @JsonKey(name: 'DocNarr') this.docNarr, @JsonKey(name: 'Amount') this.amount, @JsonKey(name: 'Result') this.result});
  factory _LedgerRow.fromJson(Map<String, dynamic> json) => _$LedgerRowFromJson(json);

@override@JsonKey(name: 'RowNo') final  String? rowNo;
@override@JsonKey(name: 'DocNo') final  String? docNo;
@override@JsonKey(name: 'DocDate') final  String? docDate;
@override@JsonKey(name: 'DocType') final  String? docType;
@override@JsonKey(name: 'SourceCode') final  String? sourceCode;
@override@JsonKey(name: 'DocNarr') final  String? docNarr;
@override@JsonKey(name: 'Amount') final  String? amount;
@override@JsonKey(name: 'Result') final  String? result;

/// Create a copy of LedgerRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LedgerRowCopyWith<_LedgerRow> get copyWith => __$LedgerRowCopyWithImpl<_LedgerRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LedgerRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LedgerRow&&(identical(other.rowNo, rowNo) || other.rowNo == rowNo)&&(identical(other.docNo, docNo) || other.docNo == docNo)&&(identical(other.docDate, docDate) || other.docDate == docDate)&&(identical(other.docType, docType) || other.docType == docType)&&(identical(other.sourceCode, sourceCode) || other.sourceCode == sourceCode)&&(identical(other.docNarr, docNarr) || other.docNarr == docNarr)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rowNo,docNo,docDate,docType,sourceCode,docNarr,amount,result);

@override
String toString() {
  return 'LedgerRow(rowNo: $rowNo, docNo: $docNo, docDate: $docDate, docType: $docType, sourceCode: $sourceCode, docNarr: $docNarr, amount: $amount, result: $result)';
}


}

/// @nodoc
abstract mixin class _$LedgerRowCopyWith<$Res> implements $LedgerRowCopyWith<$Res> {
  factory _$LedgerRowCopyWith(_LedgerRow value, $Res Function(_LedgerRow) _then) = __$LedgerRowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'RowNo') String? rowNo,@JsonKey(name: 'DocNo') String? docNo,@JsonKey(name: 'DocDate') String? docDate,@JsonKey(name: 'DocType') String? docType,@JsonKey(name: 'SourceCode') String? sourceCode,@JsonKey(name: 'DocNarr') String? docNarr,@JsonKey(name: 'Amount') String? amount,@JsonKey(name: 'Result') String? result
});




}
/// @nodoc
class __$LedgerRowCopyWithImpl<$Res>
    implements _$LedgerRowCopyWith<$Res> {
  __$LedgerRowCopyWithImpl(this._self, this._then);

  final _LedgerRow _self;
  final $Res Function(_LedgerRow) _then;

/// Create a copy of LedgerRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rowNo = freezed,Object? docNo = freezed,Object? docDate = freezed,Object? docType = freezed,Object? sourceCode = freezed,Object? docNarr = freezed,Object? amount = freezed,Object? result = freezed,}) {
  return _then(_LedgerRow(
rowNo: freezed == rowNo ? _self.rowNo : rowNo // ignore: cast_nullable_to_non_nullable
as String?,docNo: freezed == docNo ? _self.docNo : docNo // ignore: cast_nullable_to_non_nullable
as String?,docDate: freezed == docDate ? _self.docDate : docDate // ignore: cast_nullable_to_non_nullable
as String?,docType: freezed == docType ? _self.docType : docType // ignore: cast_nullable_to_non_nullable
as String?,sourceCode: freezed == sourceCode ? _self.sourceCode : sourceCode // ignore: cast_nullable_to_non_nullable
as String?,docNarr: freezed == docNarr ? _self.docNarr : docNarr // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
