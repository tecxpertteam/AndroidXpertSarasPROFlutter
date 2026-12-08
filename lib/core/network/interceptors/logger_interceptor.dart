import 'package:dio/dio.dart';

import '../../config/env_config.dart';
import '../../utils/app_logger.dart';

class LoggerInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (EnvConfig.enableLogging) {
      AppLogger.d(
        '→ ${options.method} ${options.uri}\n'
        'Headers: ${options.headers}\n'
        'Query: ${options.queryParameters}\n'
        'Body: ${options.data}',
      );
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (EnvConfig.enableLogging) {
      AppLogger.d(
        '← ${response.statusCode} ${response.requestOptions.uri}\n'
        'Data: ${response.data}',
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (EnvConfig.enableLogging) {
      AppLogger.e(
        '✖ ${err.type} ${err.requestOptions.uri}\n'
        'Status: ${err.response?.statusCode}\n'
        'Message: ${err.message}\n'
        'Data: ${err.response?.data}',
        err,
      );
    }
    handler.next(err);
  }
}
