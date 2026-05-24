import 'package:firebase_messaging/firebase_messaging.dart';
import 'api_client.dart';

class NotificationService {
  static Future<void> init() async {
    final messaging = FirebaseMessaging.instance;

    await messaging.requestPermission();

    final token = await messaging.getToken();
    if (token != null) {
      await registerToken(token);
    }

    messaging.onTokenRefresh.listen(registerToken);
  }

  static Future<void> registerToken(String token) async {
    try {
      await api.post('/notifications/tokens', data: {
        'fcm_token': token,
        'platform': 'android', // override in platform-specific code as needed
      });
    } catch (_) {}
  }

  static Future<List<dynamic>> getNotifications() async {
    final res = await api.get('/notifications');
    return res.data as List<dynamic>;
  }

  static Future<void> markRead(String notificationId) async {
    await api.patch('/notifications/$notificationId/read');
  }

  static Future<void> markAllRead() async {
    await api.post('/notifications/read-all');
  }
}
