import 'package:dio/dio.dart';

import '../config/env_config.dart';
import '../errors/exceptions.dart';
import 'interceptors/error_interceptor.dart';
import 'interceptors/logger_interceptor.dart';
import 'json_response.dart';
import 'network_info.dart';

/// Dual Dio clients matching native AppCallServer + LoginCallServer.
class DioClient {
  DioClient({required NetworkInfo networkInfo, Dio? staticDio, Dio? sessionDio})
    : _networkInfo = networkInfo,
      _staticDio = staticDio ?? Dio(),
      _sessionDio = sessionDio ?? Dio() {
    _configure(_staticDio, EnvConfig.apiBaseUrl);
    _configure(_sessionDio, EnvConfig.apiBaseUrl);
  }

  final NetworkInfo _networkInfo;
  final Dio _staticDio;
  final Dio _sessionDio;

  Dio get staticDio => _staticDio;

  Dio get sessionDio => _sessionDio;

  void _configure(Dio dio, String baseUrl) {
    dio
      ..transformer = JsonResponseTransformer()
      ..options = BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: EnvConfig.connectTimeout,
        receiveTimeout: EnvConfig.receiveTimeout,
        sendTimeout: EnvConfig.connectTimeout,
        headers: {Headers.acceptHeader: Headers.jsonContentType},
      )
      ..interceptors.clear()
      ..interceptors.addAll([LoggerInterceptor(), ErrorInterceptor()]);
  }

  /// Same as LoginCallServer.updateBaseUrl(locationCode).
  void updateSessionBaseUrl(String locationCode) {
    final url = EnvConfig.buildMilkProcurementUrl(locationCode);
    _sessionDio.options.baseUrl = url;
  }

  void setSessionBaseUrl(String absoluteUrl) {
    if (absoluteUrl.isEmpty) return;
    _sessionDio.options.baseUrl = absoluteUrl;
  }

  Future<void> _ensureConnected() async {
    if (!await _networkInfo.isConnected) {
      throw const NetworkException();
    }
  }

  /// Form-urlencoded POST used by native Retrofit @FormUrlEncoded APIs.
  Future<Response<T>> postForm<T>(
    Dio dio,
    String path, {
    required Map<String, dynamic> fields,
  }) async {
    await _ensureConnected();
    // Decode as dynamic first so ASMX JSON strings (often sent as text/html)
    // are not cast to Map inside Dio.fetch, which becomes "Unknown network error".
    final response = await dio.post<dynamic>(
      path,
      data: fields,
      options: Options(contentType: Headers.formUrlEncodedContentType),
    );
    return _typedJsonResponse<T>(response);
  }

  Response<T> _typedJsonResponse<T>(Response<dynamic> response) {
    return Response<T>(
      data: JsonResponse.as<T>(response.data),
      headers: response.headers,
      requestOptions: response.requestOptions,
      statusCode: response.statusCode,
      statusMessage: response.statusMessage,
      extra: response.extra,
      isRedirect: response.isRedirect,
      redirects: response.redirects,
    );
  }

  Future<Response<T>> postFormStatic<T>(
    String path, {
    required Map<String, dynamic> fields,
  }) => postForm<T>(_staticDio, path, fields: fields);

  Future<Response<T>> postFormSession<T>(
    String path, {
    required Map<String, dynamic> fields,
  }) => postForm<T>(_sessionDio, path, fields: fields);

  /// Multipart POST to native BASE_URL_IMAGE (FileUploads/FileUpload).
  Future<Response<T>> postMultipartImage<T>(
    String path, {
    required FormData formData,
    required String apiKey,
  }) async {
    await _ensureConnected();
    final dio = Dio(
      BaseOptions(
        baseUrl: EnvConfig.apiBaseUrlImage,
        connectTimeout: EnvConfig.connectTimeout,
        receiveTimeout: EnvConfig.receiveTimeout,
        sendTimeout: EnvConfig.connectTimeout,
      ),
    );
    dio.transformer = JsonResponseTransformer();
    if (EnvConfig.enableLogging) {
      dio.interceptors.add(LoggerInterceptor());
    }
    final response = await dio.post<dynamic>(
      path,
      data: formData,
      options: Options(
        headers: {'key': apiKey},
        contentType: 'multipart/form-data',
      ),
    );
    return _typedJsonResponse<T>(response);
  }

  /// GET bytes from native BASE_URL_IMAGE (FileUploads/FileDownload).
  Future<List<int>> downloadImageBytes({
    required String path,
    required String filename,
    required String apiKey,
  }) async {
    await _ensureConnected();
    final dio = Dio(
      BaseOptions(
        baseUrl: EnvConfig.apiBaseUrlImage,
        connectTimeout: EnvConfig.connectTimeout,
        receiveTimeout: EnvConfig.receiveTimeout,
        responseType: ResponseType.bytes,
      ),
    );
    if (EnvConfig.enableLogging) {
      dio.interceptors.add(LoggerInterceptor());
    }
    final response = await dio.get<List<int>>(
      path,
      queryParameters: {'filename': filename},
      options: Options(headers: {'key': apiKey}),
    );
    final bytes = response.data;
    if (bytes == null || bytes.isEmpty) {
      throw const NetworkException('Empty download response');
    }
    return bytes;
  }

  /// Form POST to native PointOfSales.asmx (PREF_POINT_OF_SALES_BASE_URL).
  Future<Response<T>> postFormPointOfSales<T>(
    String path, {
    required String baseUrl,
    required Map<String, dynamic> fields,
  }) async {
    await _ensureConnected();
    if (baseUrl.trim().isEmpty) {
      throw const ServerException(message: 'Point of sales URL not set');
    }
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: EnvConfig.connectTimeout,
        receiveTimeout: EnvConfig.receiveTimeout,
        sendTimeout: EnvConfig.connectTimeout,
        headers: {Headers.acceptHeader: Headers.jsonContentType},
      ),
    );
    dio.transformer = JsonResponseTransformer();
    if (EnvConfig.enableLogging) {
      dio.interceptors.add(LoggerInterceptor());
    }
    final response = await dio.post<dynamic>(
      path,
      data: fields,
      options: Options(contentType: Headers.formUrlEncodedContentType),
    );
    return _typedJsonResponse<T>(response);
  }

  /// Form POST to native BASE_URL_JANV2 (Jan Aadhaar member/OTP APIs).
  Future<Response<T>> postFormJanV2<T>(
    String path, {
    required Map<String, dynamic> fields,
  }) async {
    await _ensureConnected();
    final dio = Dio(
      BaseOptions(
        baseUrl: EnvConfig.apiBaseUrlJanV2,
        connectTimeout: EnvConfig.connectTimeout,
        receiveTimeout: EnvConfig.receiveTimeout,
        sendTimeout: EnvConfig.connectTimeout,
        headers: {Headers.acceptHeader: Headers.jsonContentType},
      ),
    );
    dio.transformer = JsonResponseTransformer();
    if (EnvConfig.enableLogging) {
      dio.interceptors.add(LoggerInterceptor());
    }
    final response = await dio.post<dynamic>(
      path,
      data: fields,
      options: Options(contentType: Headers.formUrlEncodedContentType),
    );
    return _typedJsonResponse<T>(response);
  }

  /// XML POST to native BASE_URL_AADHAAR (Sewadwaar Face RD auth).
  Future<Response<String>> postXmlAadhaar({
    required String path,
    required String xmlBody,
    required Map<String, dynamic> query,
  }) async {
    await _ensureConnected();
    final dio = Dio(
      BaseOptions(
        baseUrl: EnvConfig.apiBaseUrlAadhaar,
        connectTimeout: const Duration(seconds: 120),
        receiveTimeout: const Duration(seconds: 120),
        sendTimeout: const Duration(seconds: 120),
        responseType: ResponseType.plain,
      ),
    );
    if (EnvConfig.enableLogging) {
      dio.interceptors.add(LoggerInterceptor());
    }
    return dio.post<String>(
      path,
      data: xmlBody,
      queryParameters: query,
      options: Options(
        contentType: 'application/xml; charset=UTF-8',
        headers: {Headers.acceptHeader: '*/*'},
      ),
    );
  }
}

/// Decodes JSON-looking bodies even when ASMX omits an application/json
/// Content-Type, so callers can use `Map<String, dynamic>` safely.
class JsonResponseTransformer extends BackgroundTransformer {
  @override
  Future<dynamic> transformResponse(
    RequestOptions options,
    ResponseBody responseBody,
  ) async {
    final data = await super.transformResponse(options, responseBody);
    if (options.responseType == ResponseType.bytes ||
        options.responseType == ResponseType.stream ||
        options.responseType == ResponseType.plain) {
      return data;
    }
    return JsonResponse.decode(data);
  }
}
