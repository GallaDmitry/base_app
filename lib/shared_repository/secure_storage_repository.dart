import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'secure_storage_repository.g.dart';

class SecureStorageRepository {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  SecureStorageRepository();

  static const String rememberMeTokenKey = 'token';
  static const String emailKey = 'email';
  static const String passwordKey = 'password';

  saveData(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  Future<String?> getData(String key) async {
    return await _storage.read(key: key);
  }

  saveMap(Map<String, String> data) async {
    for (final entry in data.entries) {
      await _storage.write(key: entry.key, value: entry.value);
    }
  }

  Future<Map<String, String?>> getMap(List<String> keys) async {
    final data = <String, String?>{};
    for (final key in keys) {
      data[key] = await _storage.read(key: key);
    }
    return data;
  }
}

@riverpod
SecureStorageRepository secureStorageRepository(SecureStorageRepositoryRef ref) {
  return SecureStorageRepository();
}
