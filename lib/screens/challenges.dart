import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../theme/app_theme.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final config = context.watch<AppConfig>();

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),

                // ── Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Compete & win', style: GoogleFonts.inter(fontSize: 12, color: AppColors.fg3)),
                      Text('CHALLENGES', style: GoogleFonts.anton(fontSize: 30, color: AppColors.fg1, letterSpacing: 1)),
                    ],
                  ),
                ),

                // ── Promo banner
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0A1428), Color(0xFF1B3160), AppColors.blue],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    border: Border.all(color: Colors.white10),
                    boxShadow: [BoxShadow(color: AppColors.blue.withValues(alpha: 0.20), blurRadius: 32, offset: const Offset(0, 10))],
                  ),
                  child: Stack(
                    children: [
                      Positioned(top: -20, right: -20,
                        child: Container(width: 120, height: 120,
                          decoration: BoxDecoration(shape: BoxShape.circle,
                            gradient: RadialGradient(colors: [AppColors.lime.withValues(alpha: 0.3), Colors.transparent])))),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('WIN BIG', style: GoogleFonts.anton(fontSize: 28, color: Colors.white, letterSpacing: 0.5)),
                                const SizedBox(height: 4),
                                Text('Complete challenges to earn bonus ${config.coinName}',
                                  style: GoogleFonts.inter(fontSize: 12, color: Colors.white70)),
                              ],
                            ),
                          ),
                          Container(
                            width: 52, height: 52,
                            decoration: BoxDecoration(
                              color: AppColors.warning.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
                            ),
                            child: const Icon(Icons.emoji_events, color: AppColors.warning, size: 26),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // ── Active challenges header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                  child: Text('ACTIVE CHALLENGES', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.fg3, letterSpacing: 1.4)),
                ),

                // ── Challenge cards
                ...initialChallenges.map((ch) => _ChallengeCard(challenge: ch)),

                const SizedBox(height: 120),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final Challenge challenge;
  const _ChallengeCard({required this.challenge});

  Color get _typeColor {
    switch (challenge.type.toLowerCase()) {
      case 'streak': return AppColors.warning;
      case 'strength': return AppColors.blue;
      case 'nutrition': return AppColors.lime;
      default: return AppColors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _typeColor;
    final pct = challenge.progressPercent.clamp(0.0, 1.0);

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Type badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: color.withValues(alpha: 0.3)),
                ),
                child: Text(challenge.type.toUpperCase(), style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: color, letterSpacing: 0.8)),
              ),
              const SizedBox(width: 8),
              Text(challenge.timeLeft, style: GoogleFonts.inter(fontSize: 10, color: AppColors.fg4)),
              const Spacer(),
              // Coin reward
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.warning.withValues(alpha: 0.25)),
                ),
                child: Column(
                  children: [
                    Text('+${challenge.coinReward}', style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.warning)),
                    Text('coins', style: GoogleFonts.inter(fontSize: 8, color: AppColors.fg4)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(challenge.title, style: GoogleFonts.anton(fontSize: 17, color: AppColors.fg1, letterSpacing: 0.3)),
          const SizedBox(height: 4),
          Text(challenge.description, style: GoogleFonts.inter(fontSize: 12, color: AppColors.fg3)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: pct.clamp(0.0, 1.0),
                    minHeight: 6,
                    backgroundColor: Colors.white.withValues(alpha: 0.06),
                    valueColor: AlwaysStoppedAnimation(color),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text('${challenge.progressPercent.toStringAsFixed(0)}%',
                style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: color)),
            ],
          ),
        ],
      ),
    );
  }
}
