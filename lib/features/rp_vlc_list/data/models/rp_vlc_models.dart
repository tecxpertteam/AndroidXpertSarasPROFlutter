class RpVlcItem {
  const RpVlcItem({
    this.vlcCodeUploader,
    this.vlcCode,
    this.vlcName,
    this.vspCode,
    this.vspName,
    this.noOfFarmer,
    this.recoQty,
    this.qty,
    this.diffQty,
    this.result,
  });

  final String? vlcCodeUploader;
  final String? vlcCode;
  final String? vlcName;
  final String? vspCode;
  final String? vspName;
  final String? noOfFarmer;
  final String? recoQty;
  final String? qty;
  final String? diffQty;
  final String? result;

  factory RpVlcItem.fromJson(Map<String, dynamic> json) {
    return RpVlcItem(
      vlcCodeUploader: json['VLC_Code_VLC_Uploader']?.toString(),
      vlcCode: json['VLC_Code']?.toString(),
      vlcName: json['VLC_Name']?.toString(),
      vspCode: json['VSP_Code']?.toString(),
      vspName: json['VSP_Name']?.toString(),
      noOfFarmer: json['NoOFFarmer']?.toString(),
      recoQty: json['RecoQty']?.toString(),
      qty: json['Qty']?.toString(),
      diffQty: json['DiffQty']?.toString(),
      result: json['Result']?.toString(),
    );
  }
}

class RpVlcListResponse {
  const RpVlcListResponse({this.items, this.errorMsg});

  final List<RpVlcItem>? items;
  final String? errorMsg;

  factory RpVlcListResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['GetRPVLCList'];
    return RpVlcListResponse(
      items: raw is List
          ? raw
                .whereType<Map>()
                .map((e) => RpVlcItem.fromJson(Map<String, dynamic>.from(e)))
                .toList()
          : null,
      errorMsg: json['Error_Msg']?.toString(),
    );
  }
}
