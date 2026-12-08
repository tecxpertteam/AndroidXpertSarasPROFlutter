import 'package:intl/intl.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/network/dio_client.dart';
import '../models/face_rd_models.dart';

abstract class VerifyAadhaarRemoteDataSource {
  Future<AadhaarAuthResponse> verifyAadhaar({
    required String uid,
    required FaceRdCaptureResult capture,
  });
}

class VerifyAadhaarRemoteDataSourceImpl
    implements VerifyAadhaarRemoteDataSource {
  VerifyAadhaarRemoteDataSourceImpl({required DioClient client})
    : _client = client;

  final DioClient _client;

  @override
  Future<AadhaarAuthResponse> verifyAadhaar({
    required String uid,
    required FaceRdCaptureResult capture,
  }) async {
    final ts = DateFormat('yyyy-MM-dd HH:mm:ss.SSS').format(DateTime.now());
    final xml =
        '''
<?xml version="1.0" encoding="utf-8" standalone="yes"?>
<authrequest uid="$uid" subaua="${EnvConfig.aadhaarSubaua}" tid="registered"
    ip="saras.rajasthan.gov.in" fdc="NC" mec="Y" rc="Y"
    ts="$ts" idc="NA" bt="FID" macadd="saras.rajasthan.gov.in"
    lot="P" lov="206" rdsID="${_esc(capture.deviceInfoRdsId)}"
    rdsVer="${_esc(capture.deviceInfoRdsVer)}" dpID="${_esc(capture.deviceInfoDpId)}"
    dc="${_esc(capture.deviceInfoDc)}" mi="${_esc(capture.deviceInfoMi)}"
    mc="${_esc(capture.deviceInfoMc)}" ver="2.5" lk="${EnvConfig.aadhaarLicenseKey}">
    <deviceInfo fType="${_esc(capture.fType)}" iCount="${_esc(capture.iCount)}"
        pCount="${_esc(capture.pCount)}" errCode="${_esc(capture.respErrCode)}"
        errInfo="${_esc(capture.respErrCode)}" fCount="${_esc(capture.fCount)}"
        nmPoints="${_esc(capture.nmPoints)}" qScore="${_esc(capture.qScore)}"
        srno="1" error="${_esc(capture.respErrCode)}"/>
    <Skey ci="${_esc(capture.skeyCi)}">${capture.skeyContent}</Skey>
    <Hmac>${capture.hmac}</Hmac>
    <Data type="${_esc(capture.dataType)}">${capture.dataContent}</Data>
</authrequest>
'''
            .trim();

    final response = await _client.postXmlAadhaar(
      path: EnvConfig.aadhaarVerifyPath,
      xmlBody: xml,
      query: {'client_id': EnvConfig.aadhaarClientId},
    );
    final body = response.data ?? '';
    if (body.trim().isEmpty) {
      throw Exception('Empty Aadhaar auth response');
    }
    return AadhaarAuthResponse.parse(body);
  }

  String _esc(String value) => value
      .replaceAll('&', '&amp;')
      .replaceAll('"', '&quot;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;');
}
