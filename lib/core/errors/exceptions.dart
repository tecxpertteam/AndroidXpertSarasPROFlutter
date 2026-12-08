/// Thrown when the device has no network connectivity.
class NetworkException implements Exception {
  const NetworkException([this.message = 'No internet connection']);

  final String message;

  @override
  String toString() => message;
}

/// Thrown for non-2xx HTTP responses.
class ServerException implements Exception {
  const ServerException({
    required this.message,
    this.statusCode,
  });

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

/// Thrown when the access token is missing or rejected (401).
class UnauthorizedException implements Exception {
  const UnauthorizedException([this.message = 'Unauthorized']);

  final String message;

  @override
  String toString() => message;
}

/// Thrown when JSON parsing fails.
class ParsingException implements Exception {
  const ParsingException([this.message = 'Failed to parse response']);

  final String message;

  @override
  String toString() => message;
}

/// Thrown when a request times out.
class TimeoutException implements Exception {
  const TimeoutException([this.message = 'Request timed out']);

  final String message;

  @override
  String toString() => message;
}

/// Thrown for unexpected cache / storage failures.
class CacheException implements Exception {
  const CacheException([this.message = 'Cache error']);

  final String message;

  @override
  String toString() => message;
}
