import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'api_client.dart';

const _storage = FlutterSecureStorage();

class AuthService {
  static Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await api.post('/auth/login', data: {'email': email, 'password': password});
    await _saveTokens(res.data);
    return res.data as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String fullName,
    String? gymId,
  }) async {
    final res = await api.post('/auth/register', data: {
      'email': email,
      'password': password,
      'full_name': fullName,
      if (gymId != null) 'gym_id': gymId,
    });
    await _saveTokens(res.data);
    return res.data as Map<String, dynamic>;
  }

  static Future<void> logout() async {
    try {
      final refresh = await _storage.read(key: 'refresh_token');
      if (refresh != null) {
        await api.post('/auth/logout', data: {'refresh_token': refresh});
      }
    } catch (_) {}
    await _storage.deleteAll();
  }

  static Future<String?> getAccessToken() => _storage.read(key: 'access_token');
  static Future<String?> getRefreshToken() => _storage.read(key: 'refresh_token');

  static Future<bool> isLoggedIn() async {
    final token = await _storage.read(key: 'access_token');
    return token != null;
  }

  static Future<void> _saveTokens(dynamic data) async {
    await _storage.write(key: 'access_token', value: data['access_token'] as String);
    await _storage.write(key: 'refresh_token', value: data['refresh_token'] as String);
  }
}
