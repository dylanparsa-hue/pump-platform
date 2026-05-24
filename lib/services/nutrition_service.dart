import 'api_client.dart';

class NutritionService {
  static Future<List<dynamic>> getFoodLogs(String date) async {
    final res = await api.get('/nutrition/logs', queryParameters: {'log_date': date});
    return res.data as List<dynamic>;
  }

  static Future<Map<String, dynamic>> addFoodItem(Map<String, dynamic> data) async {
    final res = await api.post('/nutrition/logs/items', data: data);
    return res.data as Map<String, dynamic>;
  }

  static Future<void> deleteFoodItem(String itemId) async {
    await api.delete('/nutrition/logs/items/$itemId');
  }

  static Future<Map<String, dynamic>> getDailySummary(String date) async {
    final res = await api.get('/nutrition/summary', queryParameters: {'log_date': date});
    return res.data as Map<String, dynamic>;
  }

  static Future<List<dynamic>> searchFoods(String query) async {
    final res = await api.get('/nutrition/foods/search', queryParameters: {'q': query});
    return res.data as List<dynamic>;
  }

  static Future<Map<String, dynamic>> getWater(String date) async {
    final res = await api.get('/nutrition/water', queryParameters: {'log_date': date});
    return res.data as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> logWater(String date, int ml) async {
    final res = await api.post('/nutrition/water', data: {'log_date': date, 'ml': ml});
    return res.data as Map<String, dynamic>;
  }

  static Future<List<dynamic>> getRecipes() async {
    final res = await api.get('/nutrition/recipes');
    return res.data as List<dynamic>;
  }
}
