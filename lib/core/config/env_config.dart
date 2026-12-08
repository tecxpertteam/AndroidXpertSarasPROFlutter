import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Environment values matching native BuildConfig / WebUtils.
class EnvConfig {
  EnvConfig._();

  static String get appName =>
      dotenv.env['APP_NAME'] ?? 'Saras Procurement';

  static String get appEnv => dotenv.env['APP_ENV'] ?? 'production';

  static String get appPackage =>
      dotenv.env['APP_PACKAGE'] ?? 'com.tecxpert.saras_pro';

  /// Same as native WebUtils.APP_KEY
  static String get appKey =>
      dotenv.env['APP_KEY'] ?? 'Tecxpert@MP#123\$456%789^';

  /// Native BuildConfig.BASE_URL (AppCallServer / GetAPPLocation).
  static String get apiBaseUrl =>
      dotenv.env['API_BASE_URL'] ??
      'http://saras.rajasthan.gov.in:8093/MilkProcurement.asmx/';

  /// Native BuildConfig.BASE_URL_NEW — prefix + location port + END_URL.
  static String get apiBaseUrlNew =>
      dotenv.env['API_BASE_URL_NEW'] ?? 'http://saras.rajasthan.gov.in:';

  /// Native WebUtils.END_URL
  static String get apiEndUrl =>
      dotenv.env['API_END_URL'] ?? '/MilkProcurement.asmx/';

  /// Native WebUtils.END_URL_POINT
  static String get apiEndUrlPoint =>
      dotenv.env['API_END_URL_POINT'] ?? '/PointOfSaleWebServices.asmx/';

  /// Native BuildConfig.BASE_URL_IMAGE (multipart FileUpload).
  static String get apiBaseUrlImage =>
      dotenv.env['API_BASE_URL_IMAGE'] ??
      'http://saras.rajasthan.gov.in:7888/api/';

  /// Native BuildConfig.BASE_URL_JANV2 (Jan Aadhaar proxy).
  static String get apiBaseUrlJanV2 =>
      dotenv.env['API_BASE_URL_JANV2'] ??
      'http://saras.rajasthan.gov.in:7888/api/JanAadhar/';

  /// Native WebUtils.BASE_URL_AADHAAR (Sewadwaar bio auth).
  static String get apiBaseUrlAadhaar =>
      dotenv.env['API_BASE_URL_AADHAAR'] ??
      'https://apitest.sewadwaar.rajasthan.gov.in/';

  /// Native WebUtils.VERIFY_AADHAAR path.
  static String get aadhaarVerifyPath =>
      dotenv.env['AADHAAR_VERIFY_PATH'] ?? 'app/live/was/bio/auth/preprod';

  /// Native WebUtils.AADHAAR_CLIENT_ID.
  static String get aadhaarClientId =>
      dotenv.env['AADHAAR_CLIENT_ID'] ??
      '5a33291f-14d3-459a-90cd-bd13382371ce';

  /// Native hardcoded subaua on AuthRequest.
  static String get aadhaarSubaua =>
      dotenv.env['AADHAAR_SUBAUA'] ?? 'PRCDF43447';

  /// Native hardcoded lk on AuthRequest.
  static String get aadhaarLicenseKey =>
      dotenv.env['AADHAAR_LICENSE_KEY'] ??
      'eKEYJKniewImo0t1c3W734MXeIkEKNHshgf5El4Fyn15vS4ZFMo_8jp';

  static String get playStoreUrl =>
      dotenv.env['PLAY_STORE_URL'] ??
      'https://play.google.com/store/apps/details?id=com.tecxpert.saras_pro';

  static Duration get connectTimeout {
    final ms = int.tryParse(dotenv.env['API_CONNECT_TIMEOUT'] ?? '') ?? 60000;
    return Duration(milliseconds: ms);
  }

  static Duration get receiveTimeout {
    final ms = int.tryParse(dotenv.env['API_RECEIVE_TIMEOUT'] ?? '') ?? 60000;
    return Duration(milliseconds: ms);
  }

  static bool get enableLogging =>
      (dotenv.env['ENABLE_LOGGING'] ?? 'true').toLowerCase() == 'true';

  static String buildMilkProcurementUrl(String locationCode) =>
      '$apiBaseUrlNew$locationCode$apiEndUrl';

  static String buildPointOfSalesUrl(String locationCode) =>
      '$apiBaseUrlNew$locationCode$apiEndUrlPoint';
}
