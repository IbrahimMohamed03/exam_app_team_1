import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class TokenStorage {
  static const String _tokenKey = 'auth_token';
  static const String _userIdKey = 'user_id';

  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  String? _memoryToken;
  String? _memoryUserId;

  Future<void> saveToken(String token, {required bool persist}) async {
    _memoryToken = token;
    print('DEBUG saveToken persist=$persist');
    if (persist) {
      await _storage.write(key: _tokenKey, value: token);
    } else {
      await _storage.delete(key: _tokenKey);
    }
  }

  Future<String?> getToken() async {
    final value = _memoryToken ?? await _storage.read(key: _tokenKey);
    print('DEBUG getToken -> ${value != null ? "found" : "null"}');
    return value;
  }

  Future<void> saveUserId(String userId, {required bool persist}) async {
    _memoryUserId = userId;
    print('DEBUG saveUserId persist=$persist');
    if (persist) {
      await _storage.write(key: _userIdKey, value: userId);
    } else {
      await _storage.delete(key: _userIdKey);
    }
  }

  Future<String?> getUserId() async {
    final value = _memoryUserId ?? await _storage.read(key: _userIdKey);
    print('DEBUG getUserId -> ${value != null ? "found" : "null"}');
    return value;
  }

  Future<void> clearToken() async {
    _memoryToken = null;
    _memoryUserId = null;
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _userIdKey);
  }
}
