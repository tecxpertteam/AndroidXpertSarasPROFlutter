class ZoneReportRow {
  const ZoneReportRow({
    this.sno,
    this.maxSno,
    this.routeCode,
    this.zoneName,
    this.zoneCode,
    this.mccName,
    this.mccCode,
    this.mccCodeVlcUploader,
    this.dispatch,
    this.opBal,
    this.dcsQty,
    this.dispatchQty,
    this.localSaleQty,
    this.balanceQty,
    this.pkId,
    this.result,
  });

  final String? sno;
  final String? maxSno;
  final String? routeCode;
  final String? zoneName;
  final String? zoneCode;
  final String? mccName;
  final String? mccCode;
  final String? mccCodeVlcUploader;
  final String? dispatch;
  final String? opBal;
  final String? dcsQty;
  final String? dispatchQty;
  final String? localSaleQty;
  final String? balanceQty;
  final String? pkId;
  final String? result;

  bool get isDispatched => (dispatch ?? '').toUpperCase() == 'Y';

  factory ZoneReportRow.fromJson(Map<String, dynamic> json) {
    return ZoneReportRow(
      sno: json['SNO']?.toString(),
      maxSno: json['MAXSNo']?.toString(),
      routeCode: json['Route_Code']?.toString(),
      zoneName: json['Zone_Name']?.toString(),
      zoneCode: json['Zone_Code']?.toString(),
      mccName: json['MCC_NAME']?.toString(),
      mccCode: json['MCC_Code']?.toString(),
      mccCodeVlcUploader: json['Mcc_Code_VLC_Uploader']?.toString(),
      dispatch: json['Dispatch']?.toString(),
      opBal: json['OPBal']?.toString(),
      dcsQty: json['DCSQty']?.toString(),
      dispatchQty: json['DispatchQty']?.toString(),
      localSaleQty: json['LocalSaleQty']?.toString(),
      balanceQty: json['BalanceQty']?.toString(),
      pkId: json['PK_ID']?.toString(),
      result: json['Result']?.toString(),
    );
  }
}

class ZoneReportListResponse {
  const ZoneReportListResponse({this.rows, this.errorMsg});

  final List<ZoneReportRow>? rows;
  final String? errorMsg;

  factory ZoneReportListResponse.summary(Map<String, dynamic> json) {
    return _parse(json, 'MilkcollectionBMCDCSGetRegisterTrip');
  }

  factory ZoneReportListResponse.routeWise(Map<String, dynamic> json) {
    return _parse(json, 'MilkcollectionBMCDCSGetZoneReportRouteWise');
  }

  static ZoneReportListResponse _parse(
    Map<String, dynamic> json,
    String listKey,
  ) {
    final raw = json[listKey];
    return ZoneReportListResponse(
      rows: raw is List
          ? raw
                .whereType<Map>()
                .map(
                  (e) => ZoneReportRow.fromJson(Map<String, dynamic>.from(e)),
                )
                .toList()
          : null,
      errorMsg: json['Error_Msg']?.toString() ?? json['Error']?.toString(),
    );
  }
}
