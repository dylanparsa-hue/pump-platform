import 'api_client.dart';

class TrainerService {
  static Future<List<dynamic>> getTrainers() async {
    final res = await api.get('/trainers');
    return res.data as List<dynamic>;
  }

  static Future<List<dynamic>> getAvailability(String trainerId) async {
    final res = await api.get('/trainers/$trainerId/availability');
    return res.data as List<dynamic>;
  }

  static Future<Map<String, dynamic>> bookTrainer({
    required String trainerId,
    required String sessionDate,
    required String startTime,
    required String endTime,
    String? notes,
  }) async {
    final res = await api.post('/trainers/bookings', data: {
      'trainer_id': trainerId,
      'session_date': sessionDate,
      'start_time': startTime,
      'end_time': endTime,
      if (notes != null) 'notes': notes,
    });
    return res.data as Map<String, dynamic>;
  }

  static Future<List<dynamic>> getMyBookings() async {
    final res = await api.get('/trainers/bookings/mine');
    return res.data as List<dynamic>;
  }

  static Future<Map<String, dynamic>> setPermissions({
    required String trainerId,
    bool canViewWorkouts = false,
    bool canViewProgress = false,
    bool canViewNutrition = false,
    bool canViewPhotos = false,
    bool canCreatePlans = false,
  }) async {
    final res = await api.put('/trainers/permissions', data: {
      'trainer_id': trainerId,
      'can_view_workouts': canViewWorkouts,
      'can_view_progress': canViewProgress,
      'can_view_nutrition': canViewNutrition,
      'can_view_photos': canViewPhotos,
      'can_create_plans': canCreatePlans,
    });
    return res.data as Map<String, dynamic>;
  }
}
