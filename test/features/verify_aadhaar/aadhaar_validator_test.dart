import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/verify_aadhaar/data/models/face_rd_models.dart';
import 'package:saras_pro/features/verify_aadhaar/domain/aadhaar_validator.dart';

void main() {
  group('AadhaarValidator', () {
    test('rejects wrong length / non-digits', () {
      expect(AadhaarValidator.validate(null), isFalse);
      expect(AadhaarValidator.validate(''), isFalse);
      expect(AadhaarValidator.validate('12345'), isFalse);
      expect(AadhaarValidator.validate('12345678901a'), isFalse);
    });

    test('accepts a known valid Verhoeff number', () {
      // Classic Verhoeff-valid 12-digit sample used in Aadhaar check tests.
      expect(AadhaarValidator.validate('999999990019'), isTrue);
    });

    test('rejects invalid check digit', () {
      expect(AadhaarValidator.validate('999999990018'), isFalse);
    });
  });

  group('FaceRdCaptureResult.parse', () {
    test('extracts DeviceInfo / Data / Skey / Hmac / Resp', () {
      const xml = '''
<PidData>
  <Resp errCode="0" fType="0" iCount="0" iType="0" nmPoints="0" pCount="0" fCount="0" qScore="0"/>
  <DeviceInfo dc="DC1" dpId="DP1" mc="MC1" rdsId="RDS1" rdsVer="1.0.0" mi="MI1"/>
  <Skey ci="20250101">SKEYDATA</Skey>
  <Hmac>HMACDATA</Hmac>
  <Data type="X">PIDBLOCK</Data>
</PidData>
''';
      final parsed = FaceRdCaptureResult.parse(xml);
      expect(parsed.deviceInfoDc, 'DC1');
      expect(parsed.deviceInfoDpId, 'DP1');
      expect(parsed.deviceInfoRdsId, 'RDS1');
      expect(parsed.skeyCi, '20250101');
      expect(parsed.skeyContent, 'SKEYDATA');
      expect(parsed.hmac, 'HMACDATA');
      expect(parsed.dataType, 'X');
      expect(parsed.dataContent, 'PIDBLOCK');
      expect(parsed.respErrCode, '0');
    });
  });

  group('AadhaarAuthResponse.parse', () {
    test('reads message / error / UUID', () {
      const xml = '''
<authresponse>
  <message>Success</message>
  <error></error>
  <UUID>abc-123</UUID>
</authresponse>
''';
      final parsed = AadhaarAuthResponse.parse(xml);
      expect(parsed.message, 'Success');
      expect(parsed.uuid, 'abc-123');
    });
  });
}
