import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../errors/exceptions.dart';
import '../utils/app_logger.dart';

/// Optional secure storage for sensitive values (native uses SharedPrefs for session).
class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
            );

  final FlutterSecureStorage _storage;

  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (e, st) {
      AppLogger.e('SecureStorage write failed', e, st);
      throw const CacheException('Failed to save data');
    }
  }

  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (e, st) {
      AppLogger.e('SecureStorage read failed', e, st);
      throw const CacheException('Failed to read data');
    }
  }

  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
    } catch (e, st) {
      AppLogger.e('SecureStorage delete failed', e, st);
      throw const CacheException('Failed to delete data');
    }
  }

  Future<void> clear() async {
    try {
      await _storage.deleteAll();
    } catch (e, st) {
      AppLogger.e('SecureStorage clear failed', e, st);
      throw const CacheException('Failed to clear storage');
    }
  }
}
