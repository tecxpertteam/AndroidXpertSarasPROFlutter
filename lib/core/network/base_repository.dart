import 'package:dio/dio.dart';

import '../errors/error_handler.dart';
import '../errors/exceptions.dart';
import '../errors/failures.dart';
import '../utils/app_logger.dart';

/// Shared helpers for repository implementations.
mixin BaseRepository {
  Future<T> safeApiCall<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e, st) {
      AppLogger.e('API call failed', e, st);
      final nested = e.error;
      if (nested is Exception) {
        throw ErrorHandler.mapExceptionToFailure(nested);
      }
      throw ErrorHandler.mapExceptionToFailure(e);
    } on Failure {
      rethrow;
    } on Exception catch (e, st) {
      AppLogger.e('Unexpected exception', e, st);
      throw ErrorHandler.mapExceptionToFailure(e);
    } catch (e, st) {
      AppLogger.e('Unexpected error', e, st);
      throw UnexpectedFailure(e.toString());
    }
  }

  T parseJson<T>(dynamic data, T Function(Map<String, dynamic> json) fromJson) {
    try {
      if (data is Map<String, dynamic>) {
        return fromJson(data);
      }
      throw const ParsingException('Response is not a JSON object');
    } on ParsingException {
      rethrow;
    } catch (e) {
      throw ParsingException(e.toString());
    }
  }
}
