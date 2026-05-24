import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';

class NutritionDashboard extends StatefulWidget {
  const NutritionDashboard({super.key});
  @override
  State<NutritionDashboard> createState() => _NutritionDashboardState();
}

class _NutritionDashboardState extends State<NutritionDashboard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ringCtrl;
  late final Animation<double> _ringAnim;

  @override
  void initState() {
    super.initState();
    _ringCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1800));
    _ringAnim = CurvedAnimation(parent: _ringCtrl, curve: Curves.easeOutCubic);
    _ringCtrl.forward();
  }

  @override
  void dispose() {
    _ringCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStats>();
    const calGoal = 2400;
    const calBurned = 315;
    final calConsumed = stats.foodItems.fold<int>(0, (s, f) => s + f.calories);
    final calRemaining = (calGoal - calConsumed).clamp(0, calGoal);
    final calNet = calConsumed - calBurned;
    final protein = stats.foodItems.fold<double>(0, (s, f) => s + f.protein);
    final carbs = stats.foodItems.fold<double>(0, (s, f) => s + f.carbs);
    final fats = stats.foodItems.fold<double>(0, (s, f) => s + f.fats);
    final progress = (calConsumed / calGoal).clamp(0.0, 1.0);
    final top = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: top + 10),

                // ── Header ─────────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Today · ${_todayLabel()}',
                                style: GoogleFonts.inter(
                                    fontSize: 12, color: AppColors.fg3)),
                            Text('NUTRITION',
                                style: GoogleFonts.anton(
                                    fontSize: 32,
                                    color: AppColors.fg1,
                                    letterSpacing: 1)),
                          ],
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.bg2,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.hairline),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withValues(alpha: 0.06),
                                blurRadius: 8,
                                offset: const Offset(0, 2)),
                          ],
                        ),
                        child: const Icon(Icons.calendar_today_outlined,
                            color: AppColors.fg2, size: 17),
                      ),
                    ],
                  ),
                ),

                // ── Daily Goal card ────────────────────────────────────────
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  decoration: BoxDecoration(
                    // Subtle diagonal gradient: pale lime-white → white → pale blue-white
                    gradient: const LinearGradient(
                      begin: Alignment(-1, -1),
                      end: Alignment(1, 1),
                      colors: [
                        Color(0xFFF3FFE8), // barely-there lime tint (top-left)
                        Color(0xFFFFFFFF), // pure white (center)
                        Color(0xFFEEF5FF), // barely-there blue tint (bottom-right)
                      ],
                      stops: [0.0, 0.48, 1.0],
                    ),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: const Color(0xFFE0EAF8), width: 1),
                    boxShadow: const [
                      BoxShadow(
                          color: Color(0x0C1F7BFF),
                          blurRadius: 32,
                          offset: Offset(0, 8)),
                      BoxShadow(
                          color: Color(0x08000000),
                          blurRadius: 8,
                          offset: Offset(0, 2)),
                    ],
                  ),
                  child: Column(
                    children: [
                      // ── Top labels — plain text, no boxes ─────────────────
                      Padding(
                        padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Daily Goal',
                                style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF4D8200),
                                    letterSpacing: 0.2)),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.arrow_upward_rounded,
                                    size: 13, color: AppColors.success),
                                const SizedBox(width: 3),
                                Text('On Track',
                                    style: GoogleFonts.inter(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.success,
                                        letterSpacing: 0.2)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // ── Calorie ring ────────────────────────────────────
                      SizedBox(
                        width: 240,
                        height: 240,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedBuilder(
                              animation: _ringAnim,
                              builder: (_, __) => CustomPaint(
                                size: const Size(240, 240),
                                painter: _NutritionRingPainter(
                                  progress: progress * _ringAnim.value,
                                ),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('REMAINING',
                                    style: GoogleFonts.inter(
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.fg4,
                                        letterSpacing: 2.4)),
                                const SizedBox(height: 4),
                                _GlowNumber(value: calRemaining),
                                const SizedBox(height: 2),
                                Text('CALORIES',
                                    style: GoogleFonts.inter(
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.fg4,
                                        letterSpacing: 2.4)),
                                const SizedBox(height: 10),
                                // Subtle consumed/goal pill
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEEF4FF),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                        color: const Color(0xFFCCDDFF)),
                                  ),
                                  child: Text(
                                    '${_fmtN(calConsumed)} / ${_fmtN(calGoal)}',
                                    style: GoogleFonts.spaceGrotesk(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blue,
                                        letterSpacing: 0.3),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // ── Stats row ─────────────────────────────────────────
                      Padding(
                        padding: const EdgeInsets.fromLTRB(22, 0, 22, 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _CalStat(
                                label: 'EATEN',
                                value: calConsumed,
                                color: AppColors.blue),
                            Container(
                                width: 1,
                                height: 34,
                                color: const Color(0xFFE4EAF2)),
                            _CalStat(
                                label: 'BURNED',
                                value: calBurned,
                                color: AppColors.warning),
                            Container(
                                width: 1,
                                height: 34,
                                color: const Color(0xFFE4EAF2)),
                            _CalStat(
                                label: 'NET',
                                value: calNet,
                                color: const Color(0xFF6CAF00)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // ── MACROS header ──────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                  child: Text('MACROS',
                      style: GoogleFonts.anton(
                          fontSize: 24,
                          color: AppColors.fg1,
                          letterSpacing: 0.8)),
                ),

                // ── Macro cards — full-width, stacked vertically ───────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                  child: _MacroCard(
                    icon: Icons.fitness_center,
                    label: 'Protein',
                    value: protein.toInt(),
                    max: 180,
                    unit: 'g',
                    color: AppColors.blue,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                  child: _MacroCard(
                    icon: Icons.bolt,
                    label: 'Carbs',
                    value: carbs.toInt(),
                    max: 250,
                    unit: 'g',
                    color: const Color(0xFF6CAF00),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 22),
                  child: _MacroCard(
                    icon: Icons.water_drop_outlined,
                    label: 'Fat',
                    value: fats.toInt(),
                    max: 80,
                    unit: 'g',
                    color: AppColors.purple,
                  ),
                ),

                // ── Add food button ────────────────────────────────────────
                GestureDetector(
                  onTap: () => stats.openBottomSheet(),
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(20, 0, 20, 22),
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.lime,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.lime.withValues(alpha: 0.35),
                          blurRadius: 16,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.add,
                            color: Color(0xFF1A2000), size: 19),
                        const SizedBox(width: 7),
                        Text('ADD FOOD',
                            style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF1A2000),
                                letterSpacing: 0.6)),
                      ],
                    ),
                  ),
                ),

                // ── Today's Meals header ───────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                  child: Text("TODAY'S MEALS",
                      style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.fg3,
                          letterSpacing: 1.4)),
                ),

                ..._buildMealCards(stats),
                const SizedBox(height: 120),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildMealCards(UserStats stats) {
    final meals = [
      _MealData('Breakfast', '7:30 AM', 420, Icons.wb_sunny_outlined, [
        ('Overnight Oats + Whey', 320, 32),
        ('Black Coffee', 5, 0),
      ]),
      _MealData('Lunch', '12:45 PM', 580, Icons.lunch_dining_outlined, [
        ('Grilled Chicken Bowl', 540, 48),
        ('Apple', 80, 0),
      ]),
      _MealData('Snacks', '4:00 PM', 230, Icons.local_cafe_outlined, [
        ('Whey Iso Shake', 130, 24),
        ('Almonds 30g', 180, 6),
      ]),
      _MealData('Dinner', 'Plan: 7:30 PM', 0, Icons.dinner_dining_outlined, []),
    ];
    return meals.map((m) => _MealCard(meal: m, stats: stats)).toList();
  }

  String _todayLabel() {
    final now = DateTime.now();
    const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${days[now.weekday % 7]} ${months[now.month - 1]} ${now.day}';
  }
}

// ── Helpers ───────────────────────────────────────────────────────────────────

String _fmtN(int n) {
  if (n < 0) return '-${_fmtN(-n)}';
  final s = '$n';
  if (s.length <= 3) return s;
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return buf.toString();
}

// ── Nutrition ring (180 segments, smooth, no banding) ────────────────────────

class _NutritionRingPainter extends CustomPainter {
  final double progress;
  const _NutritionRingPainter({required this.progress});

  static const _colors = [
    Color(0xFFF4FF6A), // lime-yellow at 12 o'clock
    Color(0xFFD4FF3A), // vivid lime
    Color(0xFF8AEF50), // lime-green
    Color(0xFF38E890), // teal-green
    Color(0xFF18D8D0), // teal-cyan
    Color(0xFF58C8FF), // light blue
    Color(0xFFAADEFF), // pale blue
    Color(0xFFF4FF6A), // wrap back
  ];
  static const _stops = [0.00, 0.12, 0.26, 0.42, 0.57, 0.70, 0.84, 1.00];

  Color _sample(double t) {
    final c = t.clamp(0.0, 1.0);
    for (int i = 0; i < _stops.length - 1; i++) {
      if (c <= _stops[i + 1]) {
        final local = (c - _stops[i]) / (_stops[i + 1] - _stops[i]);
        return Color.lerp(_colors[i], _colors[i + 1], local.clamp(0.0, 1.0))!;
      }
    }
    return _colors.last;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const strokeW = 20.0;
    final r = (size.width - strokeW) / 2;

    canvas.drawCircle(center, r, Paint()
      ..color = Colors.black.withValues(alpha: 0.06)
      ..strokeWidth = strokeW
      ..style = PaintingStyle.stroke);

    if (progress <= 0) return;

    final rect = Rect.fromCircle(center: center, radius: r);
    final sweep = progress * 2 * math.pi;

    const segs = 180;
    for (int i = 0; i < segs; i++) {
      final t = ((i + 0.5) / segs) * progress;
      canvas.drawArc(
        rect,
        -math.pi / 2 + (i / segs) * sweep,
        sweep / segs + 0.004,
        false,
        Paint()
          ..color = _sample(t)
          ..strokeWidth = strokeW
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.butt,
      );
    }

    // Round start cap
    canvas.drawCircle(
      Offset(center.dx, center.dy - r),
      strokeW / 2,
      Paint()..color = _sample(0.0),
    );

    // Tip glow + cap
    if (progress > 0.02) {
      final tipAngle = -math.pi / 2 + sweep;
      final tip = Offset(
          center.dx + r * math.cos(tipAngle),
          center.dy + r * math.sin(tipAngle));
      final tipColor = _sample(progress);
      canvas.drawCircle(tip, strokeW / 2 + 6, Paint()
        ..color = tipColor.withValues(alpha: 0.28)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10));
      canvas.drawCircle(tip, strokeW / 2, Paint()..color = tipColor);
      canvas.drawCircle(tip, strokeW / 2, Paint()
        ..color = Colors.black.withValues(alpha: 0.18)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5);
    }
  }

  @override
  bool shouldRepaint(_NutritionRingPainter old) => old.progress != progress;
}

// ── Calorie stat (count-up) ───────────────────────────────────────────────────

class _CalStat extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  const _CalStat({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label,
              style: GoogleFonts.inter(
                  fontSize: 9,
                  color: AppColors.fg3,
                  letterSpacing: 1.6,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          TweenAnimationBuilder<int>(
            tween: IntTween(begin: 0, end: value),
            duration: const Duration(milliseconds: 1200),
            curve: Curves.easeOutCubic,
            builder: (_, v, __) => Text(
              _fmtN(v),
              style: GoogleFonts.spaceGrotesk(
                  fontSize: 22, fontWeight: FontWeight.w700, color: color),
            ),
          ),
        ],
      );
}

// ── Macro card — horizontal full-width ────────────────────────────────────────

class _MacroCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final int max;
  final String unit;
  final Color color;

  const _MacroCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.max,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (value / max).clamp(0.0, 1.0);
    final pctInt = (pct * 100).round();

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: pct),
      duration: const Duration(milliseconds: 1300),
      curve: Curves.easeOutCubic,
      builder: (_, animPct, __) => Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withValues(alpha: 0.18)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon container
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 14),
            // Label + value + bar
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.fg3,
                          letterSpacing: 0.2)),
                  const SizedBox(height: 2),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text('$value$unit',
                          style: GoogleFonts.spaceGrotesk(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: AppColors.fg1)),
                      const SizedBox(width: 5),
                      Text('/ $max$unit',
                          style: GoogleFonts.inter(
                              fontSize: 11, color: AppColors.fg4)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Progress bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: SizedBox(
                      height: 5,
                      child: Stack(fit: StackFit.expand, children: [
                        Container(color: color.withValues(alpha: 0.10)),
                        FractionallySizedBox(
                          widthFactor: animPct,
                          alignment: Alignment.centerLeft,
                          child: Container(
                            decoration: BoxDecoration(
                              color: color,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Percentage
            Text('$pctInt%',
                style: GoogleFonts.spaceGrotesk(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: color)),
          ],
        ),
      ),
    );
  }
}

// ── Meal card ─────────────────────────────────────────────────────────────────

class _MealData {
  final String name;
  final String time;
  final int kcal;
  final IconData icon;
  final List<(String, int, int)> items;
  const _MealData(this.name, this.time, this.kcal, this.icon, this.items);
}

class _MealCard extends StatelessWidget {
  final _MealData meal;
  final UserStats stats;
  const _MealCard({required this.meal, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.hairline),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                      color: AppColors.bg3,
                      borderRadius: BorderRadius.circular(8)),
                  child: Icon(meal.icon, color: AppColors.fg3, size: 15),
                ),
                const SizedBox(width: 10),
                Text(meal.name,
                    style: GoogleFonts.anton(
                        fontSize: 15,
                        color: AppColors.fg1,
                        letterSpacing: 0.3)),
                const SizedBox(width: 8),
                Text(meal.time,
                    style: GoogleFonts.inter(
                        fontSize: 11, color: AppColors.fg4)),
                const Spacer(),
                if (meal.kcal > 0)
                  Text('${meal.kcal} kcal',
                      style: GoogleFonts.spaceGrotesk(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.fg2)),
                const SizedBox(width: 8),
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                      color: AppColors.blue.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(7)),
                  child: const Icon(Icons.add,
                      color: AppColors.blue, size: 15),
                ),
              ],
            ),
          ),
          if (meal.items.isEmpty)
            Padding(
              padding: const EdgeInsets.all(14),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: AppColors.bg3,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.hairline),
                ),
                child: Column(
                  children: [
                    Icon(Icons.add_circle_outline,
                        color: AppColors.fg4, size: 24),
                    const SizedBox(height: 5),
                    Text('No food logged yet',
                        style: GoogleFonts.inter(
                            fontSize: 11, color: AppColors.fg4)),
                  ],
                ),
              ),
            )
          else
            ...meal.items.map((item) => Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                  child: Row(
                    children: [
                      Expanded(
                          child: Text(item.$1,
                              style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: AppColors.fg1,
                                  fontWeight: FontWeight.w500))),
                      Text('${item.$2} kcal',
                          style: GoogleFonts.spaceGrotesk(
                              fontSize: 12, color: AppColors.fg3)),
                      if (item.$3 > 0) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                              color: AppColors.blue.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(5)),
                          child: Text('${item.$3}g P',
                              style: GoogleFonts.inter(
                                  fontSize: 10,
                                  color: AppColors.blue,
                                  fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ],
                  ),
                )),
          const SizedBox(height: 14),
        ],
      ),
    );
  }
}

// ── Glowing count-up number ───────────────────────────────────────────────────

class _GlowNumber extends StatefulWidget {
  final int value;
  const _GlowNumber({required this.value});
  @override
  State<_GlowNumber> createState() => _GlowNumberState();
}

class _GlowNumberState extends State<_GlowNumber>
    with TickerProviderStateMixin {
  late AnimationController _countCtrl;
  late Animation<int> _countAnim;
  late AnimationController _pulseCtrl;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _countCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1400));
    _countAnim = IntTween(begin: 0, end: widget.value)
        .animate(CurvedAnimation(parent: _countCtrl, curve: Curves.easeOutCubic));
    _countCtrl.forward();

    _pulseCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2800))
      ..repeat(reverse: true);
    _pulse = CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _countCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_countAnim, _pulse]),
      builder: (_, __) => Text(
        _fmtN(_countAnim.value),
        style: GoogleFonts.spaceGrotesk(
          fontSize: 62,
          fontWeight: FontWeight.w800,
          color: AppColors.fg1,
          height: 0.95,
          shadows: [
            Shadow(
              color: AppColors.blue.withValues(alpha: 0.08 + 0.07 * _pulse.value),
              blurRadius: 20,
            ),
          ],
        ),
      ),
    );
  }
}
