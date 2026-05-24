import 'api_client.dart';

class WorkoutService {
  static Future<List<dynamic>> getPlans() async {
    final res = await api.get('/workouts/plans');
    return res.data as List<dynamic>;
  }

  static Future<List<dynamic>> getExercises() async {
    final res = await api.get('/workouts/exercises');
    return res.data as List<dynamic>;
  }

  static Future<Map<String, dynamic>> startSession({String? planId}) async {
    final res = await api.post('/workouts/sessions', data: {
      if (planId != null) 'workout_plan_id': planId,
    });
    return res.data as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> logSet(String sessionId, Map<String, dynamic> data) async {
    final res = await api.post('/workouts/sessions/$sessionId/sets', data: data);
    return res.data as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> completeSession(String sessionId) async {
    final res = await api.post('/workouts/sessions/$sessionId/complete');
    return res.data as Map<String, dynamic>;
  }

  static Future<List<dynamic>> getSessions() async {
    final res = await api.get('/workouts/sessions');
    return res.data as List<dynamic>;
  }
}
