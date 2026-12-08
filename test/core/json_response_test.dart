import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/core/errors/error_handler.dart';
import 'package:saras_pro/core/errors/failures.dart';
import 'package:saras_pro/core/network/json_response.dart';
import 'package:saras_pro/features/auth/data/models/login_response.dart';

void main() {
  group('JsonResponse coercion (native Gson parity)', () {
    test('stringOrNull accepts int/bool', () {
      expect(JsonResponse.stringOrNull(0), '0');
      expect(JsonResponse.stringOrNull(true), 'true');
      expect(JsonResponse.stringOrNull('KATHUVASS'), 'KATHUVASS');
    });

    test('boolOrNull accepts string/int/bool', () {
      expect(JsonResponse.boolOrNull(true), isTrue);
      expect(JsonResponse.boolOrNull('true'), isTrue);
      expect(JsonResponse.boolOrNull(1), isTrue);
      expect(JsonResponse.boolOrNull(0), isFalse);
      expect(JsonResponse.boolOrNull('false'), isFalse);
    });

    test('intOrNull accepts string/num', () {
      expect(JsonResponse.intOrNull(1128), 1128);
      expect(JsonResponse.intOrNull('1128'), 1128);
      expect(JsonResponse.intOrNull(1128.0), 1128);
    });
  });

  group('JsonResponse', () {
    test('decodes ASMX Error JSON string used by CheckLoginDetails', () {
      const body = '{"Error":"Invalid User ID [GN5228]"}';
      expect(
        JsonResponse.asMap(body),
        {'Error': 'Invalid User ID [GN5228]'},
      );
      expect(
        JsonResponse.errorMessage(body),
        'Invalid User ID [GN5228]',
      );
    });

    test('reads Error from an already-decoded map', () {
      expect(
        JsonResponse.errorMessage({'Error': 'Invalid User ID [GN5228]'}),
        'Invalid User ID [GN5228]',
      );
    });

    test('unwraps double-encoded JSON strings', () {
      const body = '"{\\"Error\\":\\"Invalid User ID [GN5228]\\"}"';
      expect(
        JsonResponse.errorMessage(body),
        'Invalid User ID [GN5228]',
      );
    });
  });

  group('LoginResponse', () {
    test('parses Error-only login payload', () {
      final response = LoginResponse.fromJson(
        JsonResponse.asMap('{"Error":"Invalid User ID [GN5228]"}')!,
      );
      expect(response.loginData, isNull);
      expect(response.error, 'Invalid User ID [GN5228]');
    });

    test('parses login payload when numeric fields are ints', () {
      final response = LoginResponse.fromJson({
        'LoginData': [
          {
            'MCC_Code': 'B19000338',
            'MCC_NAME': 'KATHUVASS',
            'Mcc_Code_VLC_Uploader': 1128,
            'User_APP_Type': 'V',
            'Vendor_Code': 'd18000478',
            'VLC_Code_VLC_Uploader': 1128,
            'Vendor_Name': 'KATHUVASS',
            'Current_UserCode': 'AW1128',
            'Current_UserName': 'KATHUVASS',
            'MP_Code': '',
            'MP_Code_VLC_Uploader': '',
            'MP_Name': '',
            'Integrate_Milk_Collection': 0,
            'Manual_Farmer_Collection': 0,
            'Comp_Name': 'Alwar Zila Dugdh Utpadak Sahakari Sangh Ltd.',
            'Result': true,
          },
        ],
      });
      final data = response.loginData!.single;
      expect(data.currentUserCode, 'AW1128');
      expect(data.userAppType, 'V');
      expect(data.manualFarmerCollection, '0');
      expect(data.mccCodeVlcUploader, '1128');
      expect(data.vlcCodeVlcUploader, '1128');
      expect(data.result, 'true');
    });
  });

  group('ErrorHandler', () {
    test('shows ASMX Error instead of Unknown network error', () {
      final failure = ErrorHandler.mapExceptionToFailure(
        DioException(
          requestOptions: RequestOptions(path: '/CheckLoginDetails'),
          type: DioExceptionType.unknown,
          response: Response(
            requestOptions: RequestOptions(path: '/CheckLoginDetails'),
            statusCode: 200,
            data: '{"Error":"Invalid User ID [GN5228]"}',
          ),
          error: "type 'String' is not a subtype of type 'Map<String, dynamic>?'",
        ),
      );
      expect(failure, isA<ServerFailure>());
      expect(failure.message, 'Invalid User ID [GN5228]');
    });
  });
}
