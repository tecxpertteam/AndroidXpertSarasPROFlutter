import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'dbt_admin_models.freezed.dart';
part 'dbt_admin_models.g.dart';

@freezed
abstract class NewVlcListResponse with _$NewVlcListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory NewVlcListResponse({
    @JsonKey(name: 'VLCData') List<VlcDataItem>? vlcData,
  }) = _NewVlcListResponse;

  factory NewVlcListResponse.fromJson(Map<String, dynamic> json) =>
      _$NewVlcListResponseFromJson(json);
}

@freezed
abstract class VlcListAllResponse with _$VlcListAllResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory VlcListAllResponse({
    @JsonKey(name: 'GetVLCListWithALL') List<VlcDataItem>? vlcList,
  }) = _VlcListAllResponse;

  factory VlcListAllResponse.fromJson(Map<String, dynamic> json) =>
      _$VlcListAllResponseFromJson(json);
}

@freezed
abstract class VlcDataItem with _$VlcDataItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory VlcDataItem({
    @JsonKey(name: 'VLC_Code') String? vlcCode,
    @JsonKey(name: 'VSP_Code') String? vspCode,
    @JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeUploader,
    @JsonKey(name: 'VSP_Name') String? vspName,
    @JsonKey(name: 'VLC_Name') String? vlcName,
    @JsonKey(name: 'Latitude') String? latitude,
    @JsonKey(name: 'Longitude') String? longitude,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'MCC') String? mcc,
    @JsonKey(name: 'MCC_NAME') String? mccName,
  }) = _VlcDataItem;

  factory VlcDataItem.fromJson(Map<String, dynamic> json) =>
      _$VlcDataItemFromJson(json);
}
