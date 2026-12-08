import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'society_collection_models.freezed.dart';
part 'society_collection_models.g.dart';

@freezed
abstract class SocietyCollectionResponse with _$SocietyCollectionResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory SocietyCollectionResponse({
    @JsonKey(name: 'GetLedger') List<SocietyCollectionRow>? rows,
  }) = _SocietyCollectionResponse;

  factory SocietyCollectionResponse.fromJson(Map<String, dynamic> json) =>
      _$SocietyCollectionResponseFromJson(json);
}

@freezed
abstract class SocietyCollectionRow with _$SocietyCollectionRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory SocietyCollectionRow({
    @JsonKey(name: 'Date') String? date,
    @JsonKey(name: 'Shift') String? shift,
    @JsonKey(name: 'Vlc Uploader Code') String? vlcUploaderCode,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'FAT(%)') String? fat,
    @JsonKey(name: 'SNF(%)') String? snf,
    @JsonKey(name: 'FATKG') String? fatKg,
    @JsonKey(name: 'SNFKG') String? snfKg,
    @JsonKey(name: 'Amount') String? amount,
    @JsonKey(name: 'Reject_Type') String? rejectType,
    @JsonKey(name: 'Result') String? result,
  }) = _SocietyCollectionRow;

  factory SocietyCollectionRow.fromJson(Map<String, dynamic> json) =>
      _$SocietyCollectionRowFromJson(json);
}
