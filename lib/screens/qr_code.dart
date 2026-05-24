import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class QrCodeScreen extends StatefulWidget {
  const QrCodeScreen({super.key});
  @override
  State<QrCodeScreen> createState() => _QrCodeScreenState();
}

class _QrCodeScreenState extends State<QrCodeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  IconData _rewardIcon(String badge) {
    final b = badge.toLowerCase();
    if (b.contains('shake') || b.contains('drink') || b.contains('smoothie')) {
      return Icons.local_bar_outlined;
    } else if (b.contains('pass') || b.contains('ticket') || b.contains('member')) {
      return Icons.card_membership_outlined;
    } else if (b.contains('%') || b.contains('off') || b.contains('discount') || b.contains('deal')) {
      return Icons.local_offer_outlined;
    } else if (b.contains('session') || b.contains('train') || b.contains('coach') || b.contains('pt')) {
      return Icons.fitness_center_outlined;
    }
    return Icons.card_giftcard_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStats>();
    final reward = stats.selectedReward;
    final top = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: Column(
        children: [
          // ── Header
          Container(
            padding: EdgeInsets.only(top: top + 8, left: 20, right: 20, bottom: 14),
            decoration: const BoxDecoration(
              color: AppColors.bg0,
              border: Border(bottom: BorderSide(color: AppColors.hairline)),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => stats.navigateTo('coins-wallet'),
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
                Expanded(child: Text('REDEEM REWARD', style: GoogleFonts.anton(
                  fontSize: 18, color: AppColors.fg1, letterSpacing: 0.5))),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  if (reward != null) ...[
                    Container(
                      width: 64, height: 64,
                      decoration: BoxDecoration(
                        color: AppColors.warning.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
                      ),
                      child: Icon(_rewardIcon(reward.badge), color: AppColors.warning, size: 30),
                    ),
                    const SizedBox(height: 12),
                    Text(reward.title, style: GoogleFonts.anton(fontSize: 22, color: AppColors.fg1, letterSpacing: 0.3)),
                    const SizedBox(height: 4),
                    Text(reward.description, style: GoogleFonts.inter(fontSize: 13, color: AppColors.fg3),
                      textAlign: TextAlign.center),
                    const SizedBox(height: 24),
                  ],

                  // QR Code display
                  AnimatedBuilder(
                    animation: _ctrl,
                    builder: (_, __) => Container(
                      width: 240, height: 240,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.lime.withValues(alpha: 0.1 + _ctrl.value * 0.2),
                            blurRadius: 20 + _ctrl.value * 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: CustomPaint(
                          painter: _QrPainter(seed: reward?.id.hashCode ?? 42),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Code + expiry card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('CODE', style: GoogleFonts.spaceGrotesk(
                              fontSize: 9, fontWeight: FontWeight.w700,
                              color: AppColors.fg4, letterSpacing: 1.2)),
                            Text('PUMP-${(reward?.id ?? 'RWD').toUpperCase()}-2025',
                              style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.fg1)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Divider(color: AppColors.hairline, height: 1),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('EXPIRES', style: GoogleFonts.spaceGrotesk(
                              fontSize: 9, fontWeight: FontWeight.w700,
                              color: AppColors.fg4, letterSpacing: 1.2)),
                            Text('${reward?.expiryDays ?? 30} DAYS',
                              style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.warning)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    'Show this QR code to gym staff to redeem your reward.',
                    style: GoogleFonts.inter(fontSize: 12, color: AppColors.fg3),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),

                  GestureDetector(
                    onTap: () => stats.navigateTo('coins-wallet'),
                    child: Container(
                      width: double.infinity, height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.lime,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(
                          color: AppColors.lime.withValues(alpha: 0.35),
                          blurRadius: 20, offset: const Offset(0, 8))],
                      ),
                      child: Center(child: Text('DONE', style: GoogleFonts.inter(
                        fontSize: 15, fontWeight: FontWeight.w700,
                        color: const Color(0xFF05070D), letterSpacing: 0.6))),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QrPainter extends CustomPainter {
  final int seed;
  _QrPainter({required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final rng = Random(seed);
    final cellSize = size.width / 21;
    final paint = Paint()..color = Colors.black;

    for (int row = 0; row < 21; row++) {
      for (int col = 0; col < 21; col++) {
        if (_isFinderPattern(row, col) || rng.nextBool()) {
          canvas.drawRect(
            Rect.fromLTWH(col * cellSize, row * cellSize, cellSize, cellSize),
            paint,
          );
        }
      }
    }
    _drawFinder(canvas, 0, 0, cellSize);
    _drawFinder(canvas, 14, 0, cellSize);
    _drawFinder(canvas, 0, 14, cellSize);
  }

  bool _isFinderPattern(int row, int col) {
    return (row < 8 && col < 8) || (row < 8 && col > 13) || (row > 13 && col < 8);
  }

  void _drawFinder(Canvas canvas, int startCol, int startRow, double cell) {
    final black = Paint()..color = Colors.black;
    final white = Paint()..color = Colors.white;
    canvas.drawRect(Rect.fromLTWH(startCol * cell, startRow * cell, 7 * cell, 7 * cell), black);
    canvas.drawRect(Rect.fromLTWH((startCol + 1) * cell, (startRow + 1) * cell, 5 * cell, 5 * cell), white);
    canvas.drawRect(Rect.fromLTWH((startCol + 2) * cell, (startRow + 2) * cell, 3 * cell, 3 * cell), black);
  }

  @override
  bool shouldRepaint(_QrPainter old) => old.seed != seed;
}
