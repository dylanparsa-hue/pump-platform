import 'api_client.dart';

class RewardService {
  static Future<List<dynamic>> getRewards() async {
    final res = await api.get('/rewards');
    return res.data as List<dynamic>;
  }

  static Future<Map<String, dynamic>> redeem(String rewardId) async {
    final res = await api.post('/rewards/redeem', data: {'reward_id': rewardId});
    return res.data as Map<String, dynamic>;
  }

  static Future<List<dynamic>> getMyRedemptions() async {
    final res = await api.get('/rewards/my-redemptions');
    return res.data as List<dynamic>;
  }
}
