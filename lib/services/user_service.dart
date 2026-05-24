import 'api_client.dart';

class UserService {
  static Future<Map<String, dynamic>> getMe() async {
    final res = await api.get('/users/me');
    return res.data as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> data) async {
    final res = await api.patch('/users/me', data: data);
    return res.data as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> submitOnboarding(Map<String, dynamic> data) async {
    final res = await api.post('/users/me/onboarding', data: data);
    return res.data as Map<String, dynamic>;
  }
}
