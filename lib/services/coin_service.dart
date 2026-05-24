import 'api_client.dart';

class CoinService {
  static Future<Map<String, dynamic>> getWallet() async {
    final res = await api.get('/coins/wallet');
    return res.data as Map<String, dynamic>;
  }

  static Future<List<dynamic>> getTransactions() async {
    final res = await api.get('/coins/transactions');
    return res.data as List<dynamic>;
  }
}
