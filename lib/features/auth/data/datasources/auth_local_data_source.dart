import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/api_exception.dart';

abstract class AuthLocalDataSource {
  Future<void> saveSession({
    required String token,
    required String username,
  });

  Future<String?> readToken();

  Future<String?> readUsername();

  Future<void> clearSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage storage;

  AuthLocalDataSourceImpl({FlutterSecureStorage? storage})
      : storage = storage ?? const FlutterSecureStorage();

  @override
  Future<void> saveSession({
    required String token,
    required String username,
  }) async {
    try {
      await storage.write(key: StorageKeys.accessToken, value: token);
      await storage.write(key: StorageKeys.username, value: username);
    } catch (_) {
      throw const CacheException(message: 'Gagal menyimpan sesi');
    }
  }

  @override
  Future<String?> readToken() async {
    try {
      return await storage.read(key: StorageKeys.accessToken);
    } catch (_) {
      throw const CacheException(message: 'Gagal membaca token');
    }
  }

  @override
  Future<String?> readUsername() async {
    try {
      return await storage.read(key: StorageKeys.username);
    } catch (_) {
      throw const CacheException(message: 'Gagal membaca username');
    }
  }

  @override
  Future<void> clearSession() async {
    try {
      await storage.delete(key: StorageKeys.accessToken);
      await storage.delete(key: StorageKeys.username);
    } catch (_) {
      throw const CacheException(message: 'Gagal menghapus sesi');
    }
  }
}
