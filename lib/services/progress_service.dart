import 'dart:io';
import 'package:dio/dio.dart';
import 'api_client.dart';

class ProgressService {
  static Future<Map<String, dynamic>> createLog({
    required String logDate,
    required double weightKg,
    double? bodyFatPct,
    String? notes,
  }) async {
    final res = await api.post('/progress/logs', data: {
      'log_date': logDate,
      'weight_kg': weightKg,
      if (bodyFatPct != null) 'body_fat_pct': bodyFatPct,
      if (notes != null) 'notes': notes,
    });
    return res.data as Map<String, dynamic>;
  }

  static Future<List<dynamic>> getLogs() async {
    final res = await api.get('/progress/logs');
    return res.data as List<dynamic>;
  }

  static Future<List<dynamic>> getWeightHistory() async {
    final res = await api.get('/progress/weight-history');
    return res.data as List<dynamic>;
  }

  static Future<List<dynamic>> getPhotos() async {
    final res = await api.get('/progress/photos');
    return res.data as List<dynamic>;
  }

  static Future<Map<String, dynamic>> uploadPhoto({
    required String logId,
    required String photoType,
    required File file,
  }) async {
    final formData = FormData.fromMap({
      'photo_type': photoType,
      'file': await MultipartFile.fromFile(file.path),
    });
    final res = await api.post('/progress/photos/$logId', data: formData);
    return res.data as Map<String, dynamic>;
  }
}
