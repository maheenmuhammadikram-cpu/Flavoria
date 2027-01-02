
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureTokenService {
  static const FlutterSecureStorage _storage =
      FlutterSecureStorage();

  static const String _tokenKey = 'flavoria_demo_token';

  // Save token securely
  Future<void> saveToken(String token) async {
    await _storage.write(
      key: _tokenKey,
      value: token,
    );
  }

  // Read saved token
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  // Delete saved token
  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }
}
