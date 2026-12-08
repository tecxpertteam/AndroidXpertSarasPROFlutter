class DbtRecoSnapshot {
  const DbtRecoSnapshot({
    required this.qty,
    required this.mpQty,
    required this.upQty,
    required this.downQty,
    required this.pkId,
    required this.locked,
    this.errorMessage,
  });

  final String qty;
  final String mpQty;
  final String upQty;
  final String downQty;
  final String pkId;
  final bool locked;

  /// Native still keeps To Date and shows a toast when reco has no rows.
  final String? errorMessage;
}

abstract class DbtApproveRepository {
  Future<String> getPaymentCycleToDate({
    required String mccCode,
    required String fromDate,
  });

  Future<DbtRecoSnapshot> getRecoStatus({
    required String vlcCode,
    required String fromDate,
    required String toDate,
  });

  Future<({String message1, String message2})> getCustomMessages();

  /// null = success.
  Future<String?> approve({
    required String vlcCode,
    required String pkId,
    required String latitude,
    required String longitude,
    required String address,
  });
}
