import 'api_client.dart';

class GymService {
  static Future<Map<String, dynamic>> getBranding(String gymId) async {
    final res = await api.get('/gyms/branding/$gymId');
    return res.data as Map<String, dynamic>;
  }
}
