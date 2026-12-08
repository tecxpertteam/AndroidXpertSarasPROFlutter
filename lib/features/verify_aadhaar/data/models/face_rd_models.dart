/// Parsed Face RD `PidData` XML — fields used by native `AadhaarVerificationActivity`.
class FaceRdCaptureResult {
  const FaceRdCaptureResult({
    this.dataType = '',
    this.dataContent = '',
    this.deviceInfoDc = '',
    this.deviceInfoDpId = '',
    this.deviceInfoMc = '',
    this.deviceInfoRdsId = '',
    this.deviceInfoRdsVer = '',
    this.deviceInfoMi = '',
    this.hmac = '',
    this.respErrCode = '',
    this.fType = '',
    this.iCount = '',
    this.iType = '',
    this.nmPoints = '',
    this.pCount = '',
    this.fCount = '',
    this.qScore = '',
    this.skeyCi = '',
    this.skeyContent = '',
  });

  final String dataType;
  final String dataContent;
  final String deviceInfoDc;
  final String deviceInfoDpId;
  final String deviceInfoMc;
  final String deviceInfoRdsId;
  final String deviceInfoRdsVer;
  final String deviceInfoMi;
  final String hmac;
  final String respErrCode;
  final String fType;
  final String iCount;
  final String iType;
  final String nmPoints;
  final String pCount;
  final String fCount;
  final String qScore;
  final String skeyCi;
  final String skeyContent;

  /// Lightweight attribute/text extraction (no XML dependency).
  factory FaceRdCaptureResult.parse(String xml) {
    String attr(String tag, String name) {
      final tagRe = RegExp('<$tag\\b([^>]*)>', caseSensitive: false);
      final m = tagRe.firstMatch(xml);
      if (m == null) return '';
      final attrs = m.group(1) ?? '';
      final am = RegExp(
        '$name\\s*=\\s*"([^"]*)"',
        caseSensitive: false,
      ).firstMatch(attrs);
      return am?.group(1)?.trim() ?? '';
    }

    String text(String tag) {
      final m = RegExp(
        '<$tag\\b[^>]*>([\\s\\S]*?)</$tag>',
        caseSensitive: false,
      ).firstMatch(xml);
      return m?.group(1)?.trim() ?? '';
    }

    return FaceRdCaptureResult(
      dataType: attr('Data', 'type'),
      dataContent: text('Data'),
      deviceInfoDc: attr('DeviceInfo', 'dc'),
      deviceInfoDpId: attr('DeviceInfo', 'dpId'),
      deviceInfoMc: attr('DeviceInfo', 'mc'),
      deviceInfoRdsId: attr('DeviceInfo', 'rdsId'),
      deviceInfoRdsVer: attr('DeviceInfo', 'rdsVer'),
      deviceInfoMi: attr('DeviceInfo', 'mi'),
      hmac: text('Hmac'),
      respErrCode: attr('Resp', 'errCode'),
      fType: attr('Resp', 'fType'),
      iCount: attr('Resp', 'iCount'),
      iType: attr('Resp', 'iType'),
      nmPoints: attr('Resp', 'nmPoints'),
      pCount: attr('Resp', 'pCount'),
      fCount: attr('Resp', 'fCount'),
      qScore: attr('Resp', 'qScore'),
      skeyCi: attr('Skey', 'ci'),
      skeyContent: text('Skey'),
    );
  }
}

class AadhaarAuthResponse {
  const AadhaarAuthResponse({
    this.message = '',
    this.error = '',
    this.uuid = '',
  });

  final String message;
  final String error;
  final String uuid;

  factory AadhaarAuthResponse.parse(String xml) {
    String text(String tag) {
      final m = RegExp(
        '<$tag\\b[^>]*>([\\s\\S]*?)</$tag>',
        caseSensitive: false,
      ).firstMatch(xml);
      return m?.group(1)?.trim() ?? '';
    }

    return AadhaarAuthResponse(
      message: text('message'),
      error: text('error'),
      uuid: text('UUID'),
    );
  }
}
