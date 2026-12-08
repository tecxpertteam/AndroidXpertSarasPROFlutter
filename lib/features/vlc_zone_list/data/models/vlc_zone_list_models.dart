class VlcZoneListItem {
  const VlcZoneListItem({
    this.vlcCodeUploader,
    this.vlcCode,
    this.vlcName,
    this.vspCode,
    this.vspName,
    this.mcc,
    this.mccName,
    this.gender,
    this.zoneCode,
    this.zoneName,
    this.bankName,
    this.accountNo,
    this.gramPanchayatCode,
    this.gramPanchayatName,
    this.villageCode,
    this.villageName,
    this.result,
  });

  final String? vlcCodeUploader;
  final String? vlcCode;
  final String? vlcName;
  final String? vspCode;
  final String? vspName;
  final String? mcc;
  final String? mccName;
  final String? gender;
  final String? zoneCode;
  final String? zoneName;
  final String? bankName;
  final String? accountNo;
  final String? gramPanchayatCode;
  final String? gramPanchayatName;
  final String? villageCode;
  final String? villageName;
  final String? result;

  factory VlcZoneListItem.fromJson(Map<String, dynamic> json) {
    return VlcZoneListItem(
      vlcCodeUploader: json['VLC_Code_VLC_Uploader']?.toString(),
      vlcCode: json['VLC_Code']?.toString(),
      vlcName: json['VLC_Name']?.toString(),
      vspCode: json['VSP_Code']?.toString(),
      vspName: json['VSP_Name']?.toString(),
      mcc: json['MCC']?.toString(),
      mccName: json['MCC_NAME']?.toString(),
      gender: json['Gender']?.toString(),
      zoneCode: json['Zone_Code']?.toString(),
      zoneName: json['Zone_Name']?.toString(),
      bankName: json['Bank_Name']?.toString(),
      accountNo: json['Account_No']?.toString(),
      gramPanchayatCode: json['GRAMPANCHAYAT_CODE']?.toString(),
      gramPanchayatName: json['GRAMPANCHAYAT_Name']?.toString(),
      villageCode: json['Village_Code']?.toString(),
      villageName: json['Village_Name']?.toString(),
      result: json['Result']?.toString(),
    );
  }
}

class VlcZoneListResponse {
  const VlcZoneListResponse({this.items});

  final List<VlcZoneListItem>? items;

  factory VlcZoneListResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['VLCData'];
    return VlcZoneListResponse(
      items: raw is List
          ? raw
                .whereType<Map>()
                .map(
                  (e) => VlcZoneListItem.fromJson(Map<String, dynamic>.from(e)),
                )
                .toList()
          : null,
    );
  }
}
