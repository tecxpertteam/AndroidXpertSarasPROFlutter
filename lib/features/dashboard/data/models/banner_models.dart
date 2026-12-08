import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'banner_models.freezed.dart';
part 'banner_models.g.dart';

@freezed
abstract class BannerResponse with _$BannerResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory BannerResponse({
    @JsonKey(name: 'GetLedgerDashboard') List<LedgerDashboardItem>? items,
    @JsonKey(name: 'Error') String? error,
  }) = _BannerResponse;

  factory BannerResponse.fromJson(Map<String, dynamic> json) =>
      _$BannerResponseFromJson(json);
}

@freezed
abstract class LedgerDashboardItem with _$LedgerDashboardItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory LedgerDashboardItem({
    @JsonKey(name: 'Shift') String? shift,
    @JsonKey(name: 'SNFKG') String? snfKg,
    @JsonKey(name: 'Vlc Uploader Code') String? vlcUploaderCode,
    @JsonKey(name: 'Qty') String? qty,
    @JsonKey(name: 'Amount') String? amount,
    @JsonKey(name: 'SNF(%)') String? snf,
    @JsonKey(name: 'FATKG') String? fatKg,
    @JsonKey(name: 'Date') String? date,
    @JsonKey(name: 'FAT(%)') String? fat,
    @JsonKey(name: 'Reject_Type') String? rejectType,
    @JsonKey(name: 'Result') String? result,
  }) = _LedgerDashboardItem;

  factory LedgerDashboardItem.fromJson(Map<String, dynamic> json) =>
      _$LedgerDashboardItemFromJson(json);
}
