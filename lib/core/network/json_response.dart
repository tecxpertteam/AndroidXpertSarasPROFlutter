import 'dart:convert';

/// ASMX endpoints often return JSON with a non-JSON Content-Type
/// (`text/html`, `text/plain`) or a JSON-encoded string. Dio then leaves
/// [response.data] as a [String], and `post<Map<String, dynamic>>` throws
/// a type-cast error that surfaces as "Unknown network error".
class JsonResponse {
  JsonResponse._();

  static dynamic decode(dynamic data) {
    if (data is! String) {
      if (data is Map && data is! Map<String, dynamic>) {
        return Map<String, dynamic>.from(data);
      }
      return data;
    }

    var text = data.trim();
    if (text.isEmpty) return data;
    if (text.codeUnitAt(0) == 0xFEFF) {
      text = text.substring(1).trim();
    }
    if (text.isEmpty) return data;

    final first = text.codeUnitAt(0);
    final looksLikeJson =
        first == 0x7B || first == 0x5B || first == 0x22; // { [ "
    if (!looksLikeJson) return data;

    try {
      return decode(jsonDecode(text));
    } catch (_) {
      return data;
    }
  }

  static Map<String, dynamic>? asMap(dynamic data) {
    final decoded = decode(data);
    if (decoded == null) return null;
    if (decoded is Map<String, dynamic>) return decoded;
    if (decoded is Map) return Map<String, dynamic>.from(decoded);
    return null;
  }

  static T? as<T>(dynamic data) {
    final decoded = decode(data);
    if (decoded == null) return null;
    if (decoded is T) return decoded;
    if (decoded is Map) {
      final map = Map<String, dynamic>.from(decoded);
      if (map is T) return map as T;
    }
    return decoded as T?;
  }

  /// Gson-style coercion used by native Saras Pro (Retrofit + Gson).
  /// ASMX sends the same keys as `"0"`, `0`, `true`, or `"true"`.
  static String? stringOrNull(Object? value) {
    if (value == null) return null;
    return value.toString();
  }

  static bool? boolOrNull(Object? value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is num) return value != 0;
    final text = value.toString().trim().toLowerCase();
    if (text.isEmpty) return null;
    if (text == 'true' || text == '1' || text == 'y' || text == 'yes') {
      return true;
    }
    if (text == 'false' || text == '0' || text == 'n' || text == 'no') {
      return false;
    }
    return null;
  }

  static int? intOrNull(Object? value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString().trim());
  }

  static double? doubleOrNull(Object? value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString().trim());
  }

  /// Reads the ASMX `Error` field (and common variants) from a decoded body.
  static String? errorMessage(dynamic data) {
    final decoded = decode(data);
    if (decoded is Map) {
      for (final key in const [
        'Error',
        'error',
        'Message',
        'message',
        'msg',
        'Msg',
      ]) {
        final text = stringOrNull(decoded[key])?.trim();
        if (text != null && text.isNotEmpty) {
          return text;
        }
      }
    }
    if (decoded is String && decoded.trim().isNotEmpty) {
      return decoded.trim();
    }
    return null;
  }
}
