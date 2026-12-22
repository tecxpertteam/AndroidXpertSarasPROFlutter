// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    _LoginResponse(
      loginData: (json['LoginData'] as List<dynamic>?)
          ?.map((e) => LoginDataItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$LoginResponseToJson(_LoginResponse instance) =>
    <String, dynamic>{
      'LoginData': instance.loginData,
      'Error': const AsmxStringConverter().toJson(instance.error),
    };

_LoginDataItem _$LoginDataItemFromJson(Map<String, dynamic> json) =>
    _LoginDataItem(
      mccName: const AsmxStringConverter().fromJson(json['MCC_NAME']),
      currentUserName: const AsmxStringConverter().fromJson(
        json['Current_UserName'],
      ),
      mccCode: const AsmxStringConverter().fromJson(json['MCC_Code']),
      vendorName: const AsmxStringConverter().fromJson(json['Vendor_Name']),
      mpName: const AsmxStringConverter().fromJson(json['MP_Name']),
      vendorCode: const AsmxStringConverter().fromJson(json['Vendor_Code']),
      vlcCodeVlcUploader: const AsmxStringConverter().fromJson(
        json['VLC_Code_VLC_Uploader'],
      ),
      currentUserCode: const AsmxStringConverter().fromJson(
        json['Current_UserCode'],
      ),
      manualFarmerCollection: const AsmxStringConverter().fromJson(
        json['Manual_Farmer_Collection'],
      ),
      mpCode: const AsmxStringConverter().fromJson(json['MP_Code']),
      mpCodeVlcUploader: const AsmxStringConverter().fromJson(
        json['MP_Code_VLC_Uploader'],
      ),
      userAppType: const AsmxStringConverter().fromJson(json['User_APP_Type']),
      result: const AsmxStringConverter().fromJson(json['Result']),
      mccCodeVlcUploader: const AsmxStringConverter().fromJson(
        json['Mcc_Code_VLC_Uploader'],
      ),
      zoneCode: const AsmxStringConverter().fromJson(json['Zone_Code']),
      zoneName: const AsmxStringConverter().fromJson(json['Zone_Name']),
    );

Map<String, dynamic> _$LoginDataItemToJson(_LoginDataItem instance) =>
    <String, dynamic>{
      'MCC_NAME': const AsmxStringConverter().toJson(instance.mccName),
      'Current_UserName': const AsmxStringConverter().toJson(
        instance.currentUserName,
      ),
      'MCC_Code': const AsmxStringConverter().toJson(instance.mccCode),
      'Vendor_Name': const AsmxStringConverter().toJson(instance.vendorName),
      'MP_Name': const AsmxStringConverter().toJson(instance.mpName),
      'Vendor_Code': const AsmxStringConverter().toJson(instance.vendorCode),
      'VLC_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.vlcCodeVlcUploader,
      ),
      'Current_UserCode': const AsmxStringConverter().toJson(
        instance.currentUserCode,
      ),
      'Manual_Farmer_Collection': const AsmxStringConverter().toJson(
        instance.manualFarmerCollection,
      ),
      'MP_Code': const AsmxStringConverter().toJson(instance.mpCode),
      'MP_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.mpCodeVlcUploader,
      ),
      'User_APP_Type': const AsmxStringConverter().toJson(instance.userAppType),
      'Result': const AsmxStringConverter().toJson(instance.result),
      'Mcc_Code_VLC_Uploader': const AsmxStringConverter().toJson(
        instance.mccCodeVlcUploader,
      ),
      'Zone_Code': const AsmxStringConverter().toJson(instance.zoneCode),
      'Zone_Name': const AsmxStringConverter().toJson(instance.zoneName),
    };
