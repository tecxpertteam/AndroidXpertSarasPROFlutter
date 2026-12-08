import 'package:dio/dio.dart';

/// Placeholder for APIs that later use bearer tokens.
/// Saras native APIs authenticate via form fields (Key / UserID / Pwd).
class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    handler.next(options);
  }
}
