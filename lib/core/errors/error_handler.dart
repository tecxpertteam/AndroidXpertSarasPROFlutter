import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../l10n/app_localizations.dart';
import '../network/json_response.dart';
import 'exceptions.dart';
import 'failures.dart';

/// Maps low-level exceptions / Dio errors into domain [Failure]s.
class ErrorHandler {
  ErrorHandler._();

  static Failure mapExceptionToFailure(Object error) {
    if (error is Failure) return error;

    if (error is NetworkException) {
      return NetworkFailure(error.message);
    }
    if (error is UnauthorizedException) {
      return UnauthorizedFailure(error.message);
    }
    if (error is TimeoutException) {
      return TimeoutFailure(error.message);
    }
    if (error is ParsingException) {
      return ParsingFailure(error.message);
    }
    if (error is CacheException) {
      return CacheFailure(error.message);
    }
    if (error is ServerException) {
      return ServerFailure.withCode(error.message, error.statusCode);
    }
    if (error is PlatformException) {
      final msg = (error.message ?? '').trim();
      return ServerFailure(msg.isNotEmpty ? msg : error.code);
    }
    if (error is DioException) {
      return _mapDioException(error);
    }

    return UnexpectedFailure(error.toString());
  }

  static Failure _mapDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const TimeoutFailure();
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.badResponse:
        final status = error.response?.statusCode;
        if (status == 401) {
          return const UnauthorizedFailure();
        }
        final message = _extractMessage(error.response?.data) ??
            'Server error (${status ?? 'unknown'})';
        return ServerFailure.withCode(message, status);
      case DioExceptionType.cancel:
        return const UnexpectedFailure('Request cancelled');
      case DioExceptionType.badCertificate:
        return const ServerFailure('Invalid SSL certificate');
      case DioExceptionType.unknown:
        final serverMessage = _extractMessage(error.response?.data);
        if (serverMessage != null) {
          return ServerFailure(serverMessage);
        }
        final nested = error.error?.toString() ?? '';
        if (nested.contains('is not a subtype')) {
          return const ParsingFailure('Unable to read server response');
        }
        if (error.message != null && error.message!.trim().isNotEmpty) {
          return NetworkFailure(error.message!);
        }
        return const NetworkFailure('Unknown network error');
    }
  }

  static String? _extractMessage(dynamic data) => JsonResponse.errorMessage(data);

  static String userMessage(Failure failure) => failure.message;

  /// Prefer localized copy for known failure types.
  static String localizedMessage(Failure failure, AppLocalizations l10n) {
    if (failure is NetworkFailure) return l10n.noInternet;
    return failure.message;
  }
}
