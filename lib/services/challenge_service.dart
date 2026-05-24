import 'api_client.dart';

class ChallengeService {
  static Future<List<dynamic>> getChallenges() async {
    final res = await api.get('/challenges');
    return res.data as List<dynamic>;
  }

  static Future<void> joinChallenge(String challengeId) async {
    await api.post('/challenges/$challengeId/join');
  }

  static Future<List<dynamic>> getLeaderboard(String challengeId) async {
    final res = await api.get('/challenges/$challengeId/leaderboard');
    return res.data as List<dynamic>;
  }

  static Future<List<dynamic>> getMyChallenges() async {
    final res = await api.get('/challenges/my');
    return res.data as List<dynamic>;
  }
}
