import 'package:dio/dio.dart';

import '../../errors/exceptions.dart';
import '../json_response.dart';

/// Converts Dio errors into typed app exceptions.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final Exception? mapped = switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.transformTimeout => TimeoutException(
        err.message ?? 'Request timed out',
      ),
      DioExceptionType.connectionError => NetworkException(
        err.message ?? 'No internet connection',
      ),
      DioExceptionType.badResponse => _mapBadResponse(err),
      DioExceptionType.badCertificate => const ServerException(
        message: 'Invalid SSL certificate',
      ),
      DioExceptionType.unknown => _mapUnknown(err),
      DioExceptionType.cancel => null,
    };

    if (mapped != null) {
      handler.reject(
        DioException(
          requestOptions: err.requestOptions,
          response: err.response,
          type: err.type,
          error: mapped,
          message: mapped.toString(),
        ),
      );
      return;
    }

    handler.next(err);
  }

  Exception _mapBadResponse(DioException err) {
    final status = err.response?.statusCode;
    final data = err.response?.data;
    final message = _extractMessage(data) ?? 'Server error';

    if (status == 401) {
      return UnauthorizedException(message);
    }
    return ServerException(message: message, statusCode: status);
  }

  Exception _mapUnknown(DioException err) {
    final message = _extractMessage(err.response?.data);
    if (message != null) {
      return ServerException(message: message);
    }
    final nested = err.error?.toString() ?? '';
    if (nested.contains('is not a subtype')) {
      return const ParsingException('Unable to read server response');
    }
    return NetworkException(err.message ?? 'Unknown network error');
  }

  String? _extractMessage(dynamic data) => JsonResponse.errorMessage(data);
}
