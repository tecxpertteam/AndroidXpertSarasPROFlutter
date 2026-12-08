import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Android Face RD intent bridge — native `in.gov.uidai.rdservice.face.CAPTURE`.
class FaceRdService {
  FaceRdService({MethodChannel? channel})
    : _channel =
          channel ?? const MethodChannel('com.tecxpert.saras_pro/face_rd');

  final MethodChannel _channel;

  String buildPidOptions() {
    final txn = 100000 + Random().nextInt(900000);
    return '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<PidOptions ver="1.0" env="P">\n'
        '   <Opts format="" pidVer="2.0" otp="" wadh="" />\n'
        '   <CustOpts>\n'
        '      <Param name="txnId" value="$txn"/>\n'
        '      <Param name="purpose" value="auth"/>\n'
        '      <Param name="language" value="en"/>\n'
        '   </CustOpts>\n'
        '</PidOptions>';
  }

  Future<String> captureFace({String? pidOptions}) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      throw PlatformException(
        code: 'UNSUPPORTED',
        message: 'Face RD capture is only available on Android',
      );
    }
    final xml = await _channel.invokeMethod<String>('captureFace', {
      'pidOptions': pidOptions ?? buildPidOptions(),
    });
    if (xml == null || xml.trim().isEmpty) {
      throw PlatformException(
        code: 'EMPTY',
        message: 'No response from Face RD',
      );
    }
    return xml;
  }
}
