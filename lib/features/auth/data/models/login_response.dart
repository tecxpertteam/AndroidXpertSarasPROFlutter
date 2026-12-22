import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'login_response.freezed.dart';
part 'login_response.g.dart';

@freezed
abstract class LoginResponse with _$LoginResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory LoginResponse({
    @JsonKey(name: 'LoginData') List<LoginDataItem>? loginData,
    @JsonKey(name: 'Error') String? error,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

@freezed
abstract class LoginDataItem with _$LoginDataItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory LoginDataItem({
    @JsonKey(name: 'MCC_NAME') String? mccName,
    @JsonKey(name: 'Current_UserName') String? currentUserName,
    @JsonKey(name: 'MCC_Code') String? mccCode,
    @JsonKey(name: 'Vendor_Name') String? vendorName,
    @JsonKey(name: 'MP_Name') String? mpName,
    @JsonKey(name: 'Vendor_Code') String? vendorCode,
    @JsonKey(name: 'VLC_Code_VLC_Uploader') String? vlcCodeVlcUploader,
    @JsonKey(name: 'Current_UserCode') String? currentUserCode,
    @JsonKey(name: 'Manual_Farmer_Collection') String? manualFarmerCollection,
    @JsonKey(name: 'MP_Code') String? mpCode,
    @JsonKey(name: 'MP_Code_VLC_Uploader') String? mpCodeVlcUploader,
    @JsonKey(name: 'User_APP_Type') String? userAppType,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'Mcc_Code_VLC_Uploader') String? mccCodeVlcUploader,
    @JsonKey(name: 'Zone_Code') String? zoneCode,
    @JsonKey(name: 'Zone_Name') String? zoneName,
  }) = _LoginDataItem;

  factory LoginDataItem.fromJson(Map<String, dynamic> json) =>
      _$LoginDataItemFromJson(json);
}
