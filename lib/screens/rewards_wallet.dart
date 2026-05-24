import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class RewardsWalletScreen extends StatelessWidget {
  const RewardsWalletScreen({super.key});

  IconData _rewardIcon(String badge) {
    final b = badge.toLowerCase();
    if (b.contains('shake') || b.contains('drink') || b.contains('bar') ||
        b.contains('🍺') || b.contains('🥤') || b.contains('smoothie')) {
      return Icons.local_bar_outlined;
    } else if (b.contains('pass') || b.contains('ticket') || b.contains('member') ||
        b.contains('🎫') || b.contains('🎟')) {
      return Icons.card_membership_outlined;
    } else if (b.contains('%') || b.contains('off') || b.contains('discount') ||
        b.contains('🏷') || b.contains('💰') || b.contains('deal')) {
      return Icons.local_offer_outlined;
    } else if (b.contains('session') || b.contains('train') || b.contains('coach') ||
        b.contains('💪') || b.contains('pt')) {
      return Icons.fitness_center_outlined;
    }
    return Icons.card_giftcard_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStats>();

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: Column(
        children: [
          // ── Header
          Container(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 8,
              left: 20, right: 20, bottom: 14,
            ),
            decoration: const BoxDecoration(
              color: AppColors.bg0,
              border: Border(bottom: BorderSide(color: AppColors.hairline)),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => stats.navigateTo('home'),
                  child: Container(
                    width: 38, height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: const Icon(Icons.arrow_back, color: AppColors.fg2, size: 18),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text('PUMP WALLET', style: GoogleFonts.anton(
                    fontSize: 18, color: AppColors.fg1, letterSpacing: 0.5)),
                ),
                GestureDetector(
                  onTap: () => stats.navigateTo('qr-code'),
                  child: Container(
                    width: 38, height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: const Icon(Icons.qr_code, color: AppColors.fg2, size: 18),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Premium balance card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0A1428), Color(0xFF0F1F48), Color(0xFF1A3870)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(color: AppColors.blue.withValues(alpha: 0.3)),
                      boxShadow: [BoxShadow(
                        color: AppColors.blue.withValues(alpha: 0.2),
                        blurRadius: 40, offset: const Offset(0, 12))],
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: -30, right: -30,
                          child: Container(
                            width: 160, height: 160,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(colors: [
                                AppColors.lime.withValues(alpha: 0.18), Colors.transparent]),
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('PUMP COINS', style: GoogleFonts.inter(
                                  fontSize: 10, color: Colors.white60,
                                  fontWeight: FontWeight.w700, letterSpacing: 1.6)),
                                Container(
                                  width: 48, height: 48,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.08),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: AppColors.lime.withValues(alpha: 0.35)),
                                  ),
                                  child: const Icon(Icons.monetization_on, color: AppColors.lime, size: 24),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text('${stats.coins}', style: GoogleFonts.spaceGrotesk(
                              fontSize: 56, fontWeight: FontWeight.w700,
                              color: Colors.white, height: 1, letterSpacing: -2)),
                            const SizedBox(height: 4),
                            Text('Available Balance', style: GoogleFonts.inter(
                              fontSize: 12, color: Colors.white54)),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                _BalancePill('+75', 'Last Earned', AppColors.success),
                                const SizedBox(width: 12),
                                _BalancePill('-200', 'Last Spent', AppColors.danger),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ── Earn more
                  Text('EARN MORE COINS', style: GoogleFonts.inter(
                    fontSize: 11, fontWeight: FontWeight.w700,
                    color: AppColors.fg3, letterSpacing: 1.4)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: Column(
                      children: [
                        _EarnRow(Icons.fitness_center_outlined, 'Complete a workout', '+75', AppColors.blue),
                        _EarnRow(Icons.restaurant_outlined, 'Log your nutrition', '+20', AppColors.lime),
                        _EarnRow(Icons.local_fire_department_outlined, '7-day streak', '+150', AppColors.warning),
                        _EarnRow(Icons.people_outline, 'Refer a friend', '+200', AppColors.purple, isLast: true),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ── Rewards
                  Text('AVAILABLE REWARDS', style: GoogleFonts.inter(
                    fontSize: 11, fontWeight: FontWeight.w700,
                    color: AppColors.fg3, letterSpacing: 1.4)),
                  const SizedBox(height: 10),
                  ...initialRewards.map((reward) {
                    final canAfford = stats.coins >= reward.coinCost;
                    return GestureDetector(
                      onTap: () {
                        stats.selectedReward = reward;
                        stats.navigateTo('qr-code');
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.bg2,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: canAfford ? AppColors.hairline2 : AppColors.hairline,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48, height: 48,
                              decoration: BoxDecoration(
                                color: (canAfford ? AppColors.warning : AppColors.fg4)
                                    .withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: (canAfford ? AppColors.warning : AppColors.fg4)
                                      .withValues(alpha: 0.2)),
                              ),
                              child: Icon(
                                _rewardIcon(reward.badge),
                                color: canAfford ? AppColors.warning : AppColors.fg4,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(reward.title, style: GoogleFonts.inter(
                                    fontSize: 14, fontWeight: FontWeight.w700,
                                    color: canAfford ? AppColors.fg1 : AppColors.fg3)),
                                  const SizedBox(height: 2),
                                  Text(reward.description, style: GoogleFonts.inter(
                                    fontSize: 11, color: AppColors.fg4),
                                    maxLines: 1, overflow: TextOverflow.ellipsis),
                                  const SizedBox(height: 4),
                                  Text('Expires in ${reward.expiryDays} days',
                                    style: GoogleFonts.inter(fontSize: 10, color: AppColors.fg4)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            GestureDetector(
                              onTap: canAfford ? () {
                                stats.spendCoins(reward.coinCost);
                                stats.selectedReward = reward;
                                stats.showToast('${reward.title} redeemed!');
                                stats.navigateTo('qr-code');
                              } : null,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: canAfford
                                    ? AppColors.warning.withValues(alpha: 0.1)
                                    : AppColors.bg3,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: canAfford
                                      ? AppColors.warning.withValues(alpha: 0.35)
                                      : AppColors.hairline,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text('${reward.coinCost}', style: GoogleFonts.spaceGrotesk(
                                      fontSize: 14, fontWeight: FontWeight.w700,
                                      color: canAfford ? AppColors.warning : AppColors.fg4)),
                                    Text('COINS', style: GoogleFonts.inter(
                                      fontSize: 8, fontWeight: FontWeight.w700,
                                      color: canAfford ? AppColors.fg3 : AppColors.fg4,
                                      letterSpacing: 0.8)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BalancePill extends StatelessWidget {
  final String amount;
  final String label;
  final Color color;
  const _BalancePill(this.amount, this.label, this.color);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(99),
      border: Border.all(color: color.withValues(alpha: 0.3)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(amount, style: GoogleFonts.spaceGrotesk(
          fontSize: 13, fontWeight: FontWeight.w700, color: color)),
        const SizedBox(width: 6),
        Text(label, style: GoogleFonts.inter(fontSize: 10, color: Colors.white54)),
      ],
    ),
  );
}

class _EarnRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String amount;
  final Color color;
  final bool isLast;
  const _EarnRow(this.icon, this.label, this.amount, this.color, {this.isLast = false});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(icon, color: color, size: 16),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: GoogleFonts.inter(
              fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.fg1))),
            Text(amount, style: GoogleFonts.spaceGrotesk(
              fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.warning)),
            Text(' coins', style: GoogleFonts.inter(fontSize: 11, color: AppColors.fg4)),
          ],
        ),
      ),
      if (!isLast) const Divider(color: AppColors.hairline, height: 1),
    ],
  );
}
