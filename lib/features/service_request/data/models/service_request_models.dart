import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'service_request_models.freezed.dart';
part 'service_request_models.g.dart';

@freezed
abstract class ServiceRequestListResponse with _$ServiceRequestListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ServiceRequestListResponse({
    @JsonKey(name: 'ServiceRequestGetRegister') List<ServiceRequestRow>? rows,
    @JsonKey(name: 'Error_Msg') String? errorMsg,
  }) = _ServiceRequestListResponse;

  factory ServiceRequestListResponse.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestListResponseFromJson(json);
}

@freezed
abstract class ServiceRequestRow with _$ServiceRequestRow {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ServiceRequestRow({
    @JsonKey(name: 'Doc_Code') String? docCode,
    @JsonKey(name: 'Doc_Date') String? docDate,
    @JsonKey(name: 'MP_Name') String? mpName,
    @JsonKey(name: 'MP_Code') String? mpCode,
    @JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,
    @JsonKey(name: 'VLC_Name') String? vlcName,
    @JsonKey(name: 'Type') String? type,
    @JsonKey(name: 'Remarks') String? remarks,
    @JsonKey(name: 'Result') String? result,
  }) = _ServiceRequestRow;

  factory ServiceRequestRow.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestRowFromJson(json);
}

@freezed
abstract class ServiceRequestDetailResponse
    with _$ServiceRequestDetailResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ServiceRequestDetailResponse({
    @JsonKey(name: 'ServiceRequestGetData') List<ServiceRequestDetail>? data,
    @JsonKey(name: 'Error') String? error,
  }) = _ServiceRequestDetailResponse;

  factory ServiceRequestDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestDetailResponseFromJson(json);
}

@freezed
abstract class ServiceRequestDetail with _$ServiceRequestDetail {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ServiceRequestDetail({
    @JsonKey(name: 'Doc_Code') String? docCode,
    @JsonKey(name: 'Doc_Date') String? docDate,
    @JsonKey(name: 'MP_Name') String? mpName,
    @JsonKey(name: 'MP_Code') String? mpCode,
    @JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,
    @JsonKey(name: 'Type') String? type,
    @JsonKey(name: 'Remarks') String? remarks,
    @JsonKey(name: 'Result') String? result,
  }) = _ServiceRequestDetail;

  factory ServiceRequestDetail.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestDetailFromJson(json);
}

@freezed
abstract class ServiceRequestSaveResponse with _$ServiceRequestSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory ServiceRequestSaveResponse({
    @JsonKey(name: 'Response') String? response,
    @JsonKey(name: 'Error') String? error,
  }) = _ServiceRequestSaveResponse;

  factory ServiceRequestSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestSaveResponseFromJson(json);
}
