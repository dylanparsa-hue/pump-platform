import 'api_client.dart';

class StoreService {
  static Future<List<dynamic>> getProducts({String? category}) async {
    final res = await api.get('/store/products',
        queryParameters: category != null ? {'category': category} : null);
    return res.data as List<dynamic>;
  }

  static Future<Map<String, dynamic>> createOrder({
    required List<Map<String, dynamic>> items,
    String paymentMethod = 'pay_at_gym',
    int coinsUsed = 0,
    String? notes,
  }) async {
    final res = await api.post('/store/orders', data: {
      'items': items,
      'payment_method': paymentMethod,
      'coins_used': coinsUsed,
      if (notes != null) 'notes': notes,
    });
    return res.data as Map<String, dynamic>;
  }

  static Future<List<dynamic>> getOrders() async {
    final res = await api.get('/store/orders');
    return res.data as List<dynamic>;
  }
}
