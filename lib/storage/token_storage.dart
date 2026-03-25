import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Обёртка над FlutterSecureStorage для работы с токеном.
class TokenStorage {
  static const _storage = FlutterSecureStorage();

  static const _tokenKey = 'auth_token';

  /// Сохраняет токен в защищённое хранилище
  static Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  /// Читает токен из защищённого хранилища.
  /// Возвращает null, если токен не найден.
  static Future<String?> readToken() async {
    return _storage.read(key: _tokenKey);
  }

  /// Удаляет токен
  static Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }

  /// Проверяет, есть ли сохранённый токен
  static Future<bool> hasToken() async {
    final token = await readToken();
    return token != null && token.isNotEmpty;
  }
}
