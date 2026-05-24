import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({super.key});
  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _fade = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero)
        .animate(CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOutCubic));
    _fadeCtrl.forward();
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStats>();
    final workout = initialWorkout;
    const calGoal = 2400;
    final calConsumed =
        stats.foodItems.fold<int>(0, (s, f) => s + f.calories);

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: MediaQuery.of(context).padding.top + 10),

                    // ── Top bar ──────────────────────────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                      child: Row(
                        children: [
                          // Logo
                          Container(
                            width: 30, height: 30,
                            decoration: BoxDecoration(
                              color: AppColors.blue,
                              borderRadius: BorderRadius.circular(9),
                            ),
                            child: const Center(
                              child: Text('P',
                                style: TextStyle(
                                  color: AppColors.lime,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  height: 1,
                                )),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text('PUMP',
                                style: GoogleFonts.anton(
                                    fontSize: 18, letterSpacing: 2, color: AppColors.fg1)),
                          ),
                          // Coins chip
                          GestureDetector(
                            onTap: () => stats.navigateTo('coins-wallet'),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                              decoration: BoxDecoration(
                                color: AppColors.blue.withValues(alpha: 0.09),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: AppColors.blue.withValues(alpha: 0.18)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.monetization_on_outlined,
                                      color: AppColors.blue, size: 13),
                                  const SizedBox(width: 4),
                                  Text(_fmtNumber(stats.coins),
                                      style: GoogleFonts.spaceGrotesk(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.blue)),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          // Streak chip
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                            decoration: BoxDecoration(
                              color: AppColors.warning.withValues(alpha: 0.09),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.warning.withValues(alpha: 0.18)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.local_fire_department,
                                    color: AppColors.warning, size: 13),
                                const SizedBox(width: 4),
                                Text('${stats.streak}',
                                    style: GoogleFonts.spaceGrotesk(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.warning)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Notification bell
                          Container(
                            width: 36, height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.bg2,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.hairline),
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                const Icon(Icons.notifications_outlined,
                                    color: AppColors.fg2, size: 17),
                                Positioned(
                                  top: 7, right: 8,
                                  child: Container(
                                    width: 7, height: 7,
                                    decoration: BoxDecoration(
                                      color: AppColors.lime,
                                      shape: BoxShape.circle,
                                      boxShadow: [BoxShadow(
                                        color: AppColors.lime.withValues(alpha: 0.8),
                                        blurRadius: 5)],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Profile
                          Container(
                            width: 36, height: 36,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.blue, width: 2),
                              color: AppColors.bg3,
                            ),
                            child: const Icon(Icons.person,
                                color: AppColors.fg2, size: 18),
                          ),
                        ],
                      ),
                    ),

                    // ── Greeting ─────────────────────────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Morning,',
                              style: GoogleFonts.inter(
                                  fontSize: 12, color: AppColors.fg3)),
                          Text('JORDAN.',
                              style: GoogleFonts.anton(
                                  fontSize: 28,
                                  color: AppColors.fg1,
                                  letterSpacing: 1,
                                  height: 1.05)),
                        ],
                      ),
                    ),

                    // ── Today's workout hero ──────────────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: GestureDetector(
                        onTap: () => stats.navigateTo('workout-overview'),
                        child: Container(
                          height: 270,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: AppColors.hairline2),
                            boxShadow: const [
                              BoxShadow(
                                  color: Color(0x44000000),
                                  blurRadius: 30,
                                  offset: Offset(0, 10))
                            ],
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Stack(
                            children: [
                              Positioned.fill(
                                  child: NetImage(workout.gymImage, fit: BoxFit.cover)),
                              Positioned.fill(
                                child: Container(
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      stops: [0, 0.35, 1],
                                      colors: [
                                        Color(0x55050D0D),
                                        Color(0x22050D0D),
                                        Color(0xEE05070D),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Positioned.fill(
                                child: Padding(
                                  padding: const EdgeInsets.all(18),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          _PumpChip(label: 'Today', color: AppColors.lime),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 11, vertical: 5),
                                            decoration: BoxDecoration(
                                              color: Colors.black54,
                                              borderRadius: BorderRadius.circular(999),
                                              border: Border.all(color: Colors.white24),
                                            ),
                                            child: Text('WEEK 1 · DAY 3',
                                                style: GoogleFonts.inter(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.white,
                                                    letterSpacing: 0.5)),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Text('// TODAY\'S WORKOUT',
                                          style: GoogleFonts.inter(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.lime,
                                              letterSpacing: 1.8)),
                                      const SizedBox(height: 4),
                                      Text('LEGS\n& CORE',
                                          style: GoogleFonts.anton(
                                              fontSize: 34,
                                              color: Colors.white,
                                              height: 0.9,
                                              letterSpacing: 1)),
                                      const SizedBox(height: 10),
                                      Row(
                                        children: [
                                          _WorkoutStat(
                                              icon: Icons.fitness_center,
                                              label: '${workout.exercisesCount} exercises'),
                                          const SizedBox(width: 12),
                                          _WorkoutStat(
                                              icon: Icons.timer_outlined,
                                              label: '${workout.durationMinutes} min'),
                                          const SizedBox(width: 12),
                                          _WorkoutStat(
                                              icon: Icons.local_fire_department_outlined,
                                              label: '~${workout.caloriesBurned} cal'),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () =>
                                                  stats.navigateTo('active-workout'),
                                              child: Container(
                                                height: 40,
                                                decoration: BoxDecoration(
                                                  color: AppColors.lime,
                                                  borderRadius:
                                                      BorderRadius.circular(999),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: AppColors.lime
                                                          .withValues(alpha: 0.35),
                                                      blurRadius: 18,
                                                      offset: const Offset(0, 6),
                                                    )
                                                  ],
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    const Icon(Icons.play_arrow,
                                                        color: Color(0xFF05070D),
                                                        size: 18),
                                                    const SizedBox(width: 6),
                                                    Text('START WORKOUT',
                                                        style: GoogleFonts.inter(
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.w700,
                                                            color:
                                                                const Color(0xFF05070D),
                                                            letterSpacing: 0.4)),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          GestureDetector(
                                            onTap: () =>
                                                stats.navigateTo('workout-overview'),
                                            child: Container(
                                              height: 40,
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 16),
                                              decoration: BoxDecoration(
                                                color: Colors.black.withValues(alpha: 0.4),
                                                borderRadius:
                                                    BorderRadius.circular(999),
                                                border: Border.all(
                                                    color: Colors.white
                                                        .withValues(alpha: 0.18)),
                                              ),
                                              child: Center(
                                                  child: Text('DETAILS',
                                                      style: GoogleFonts.inter(
                                                          fontSize: 12,
                                                          fontWeight: FontWeight.w700,
                                                          color: Colors.white,
                                                          letterSpacing: 0.4))),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // ── TODAY'S NUTRITION ─────────────────────────────────
                    _SectionHeader(
                        title: "TODAY'S NUTRITION",
                        action: 'VIEW',
                        onAction: () => stats.navigateTo('meals')),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                        decoration: BoxDecoration(
                          color: AppColors.bg2,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.hairline),
                        ),
                        child: Row(
                          children: [
                            _CalRing(consumed: calConsumed, goal: calGoal),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                children: [
                                  _MacroBar(
                                      label: 'P',
                                      value: 146,
                                      max: 180,
                                      color: AppColors.blue),
                                  const SizedBox(height: 9),
                                  _MacroBar(
                                      label: 'C',
                                      value: 168,
                                      max: 250,
                                      color: AppColors.lime),
                                  const SizedBox(height: 9),
                                  _MacroBar(
                                      label: 'F',
                                      value: 58,
                                      max: 80,
                                      color: AppColors.purple),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ── QUICK ACTIONS ─────────────────────────────────────
                    const _SectionHeader(title: 'QUICK ACTIONS'),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: Row(
                        children: [
                          _QuickAction(
                              icon: Icons.camera_alt_outlined,
                              label: 'Scan Food',
                              color: AppColors.blue,
                              onTap: () => stats.openBottomSheet()),
                          const SizedBox(width: 10),
                          _QuickAction(
                              icon: Icons.restaurant_menu_outlined,
                              label: 'Log Meal',
                              color: AppColors.lime,
                              onTap: () => stats.navigateTo('meals')),
                          const SizedBox(width: 10),
                          _QuickAction(
                              icon: Icons.show_chart,
                              label: 'Progress',
                              color: AppColors.purple,
                              onTap: () => stats.navigateTo('progress')),
                          const SizedBox(width: 10),
                          _QuickAction(
                              icon: Icons.qr_code,
                              label: 'QR Entry',
                              color: AppColors.warning,
                              onTap: () => stats.navigateTo('gym-qr')),
                        ],
                      ),
                    ),

                    // ── GYM EVENTS ────────────────────────────────────────
                    _SectionHeader(
                        title: 'GYM EVENTS',
                        action: 'ALL',
                        onAction: () {}),
                    SizedBox(
                      height: 146,
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                        scrollDirection: Axis.horizontal,
                        children: const [
                          _GymEventCard(
                            image: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=700',
                            category: 'OPEN GYM',
                            title: 'SATURDAY POWERLIFTING',
                            time: 'Sat · 10:00 AM',
                          ),
                          SizedBox(width: 10),
                          _GymEventCard(
                            image: 'https://images.unsplash.com/photo-1526506118085-60ce8714f8c5?q=80&w=700',
                            category: 'CLASS',
                            title: 'HIIT WITH COACH',
                            time: 'Tue · 6:30 PM',
                          ),
                          SizedBox(width: 10),
                          _GymEventCard(
                            image: 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?q=80&w=700',
                            category: 'CHALLENGE',
                            title: 'IRON ENDURANCE CIRCUIT',
                            time: 'Thu · 7:00 AM',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    // ── GEAR UP / Store preview ───────────────────────────
                    _SectionHeader(
                        title: 'GEAR UP',
                        action: 'SHOP',
                        onAction: () => stats.navigateTo('store')),
                    SizedBox(
                      height: 178,
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                        scrollDirection: Axis.horizontal,
                        itemCount: min(4, initialProducts.length),
                        itemBuilder: (_, i) {
                          final p = initialProducts[i];
                          return GestureDetector(
                            onTap: () {
                              stats.selectedProduct = p;
                              stats.navigateTo('product-detail');
                            },
                            child: Container(
                              width: 148,
                              margin: EdgeInsets.only(right: i < 3 ? 12 : 0),
                              decoration: BoxDecoration(
                                color: AppColors.bg2,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: AppColors.hairline),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        NetImage(p.image, fit: BoxFit.cover),
                                        if (p.discountBadge != null)
                                          Positioned(
                                            top: 8, left: 8,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 7, vertical: 3),
                                              decoration: BoxDecoration(
                                                color: AppColors.lime,
                                                borderRadius:
                                                    BorderRadius.circular(999),
                                              ),
                                              child: Text(p.discountBadge!,
                                                  style: GoogleFonts.inter(
                                                      fontSize: 8,
                                                      fontWeight: FontWeight.w700,
                                                      color:
                                                          const Color(0xFF05070D))),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(p.name,
                                            style: GoogleFonts.inter(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.fg1),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis),
                                        const SizedBox(height: 4),
                                        Row(children: [
                                          Text(
                                              '\$${p.priceUSD.toStringAsFixed(0)}',
                                              style: GoogleFonts.spaceGrotesk(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.fg1)),
                                          if (p.oldPriceUSD != null) ...[
                                            const SizedBox(width: 5),
                                            Text(
                                                '\$${p.oldPriceUSD!.toStringAsFixed(0)}',
                                                style: GoogleFonts.inter(
                                                    fontSize: 9,
                                                    color: AppColors.fg4,
                                                    decoration:
                                                        TextDecoration.lineThrough)),
                                          ],
                                        ]),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _fmtNumber(int n) {
    if (n >= 10000) return '${(n / 1000).toStringAsFixed(0)}K';
    if (n >= 1000) {
      final s = '$n';
      return '${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}';
    }
    return '$n';
  }
}

// ── Section header ────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  const _SectionHeader({required this.title, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: Row(
        children: [
          Expanded(
              child: Text(title,
                  style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColors.fg1,
                      letterSpacing: 1.1))),
          if (action != null)
            GestureDetector(
              onTap: onAction,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(action!,
                      style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blueBright,
                          letterSpacing: 0.4)),
                  const SizedBox(width: 2),
                  const Icon(Icons.chevron_right,
                      color: AppColors.blueBright, size: 14),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ── Pill chip ─────────────────────────────────────────────────────────────────

class _PumpChip extends StatelessWidget {
  final String label;
  final Color color;
  const _PumpChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(label,
          style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: color,
              letterSpacing: 0.3)),
    );
  }
}

// ── Workout stat item ─────────────────────────────────────────────────────────

class _WorkoutStat extends StatelessWidget {
  final IconData icon;
  final String label;
  const _WorkoutStat({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.lime),
        const SizedBox(width: 4),
        Text(label,
            style: GoogleFonts.inter(
                fontSize: 11,
                color: Colors.white.withValues(alpha: 0.85),
                fontWeight: FontWeight.w500)),
      ],
    );
  }
}

// ── Calorie ring (animated gradient arc) ─────────────────────────────────────

class _CalRing extends StatelessWidget {
  final int consumed;
  final int goal;
  const _CalRing({required this.consumed, required this.goal});

  @override
  Widget build(BuildContext context) {
    final target = (consumed / goal).clamp(0.0, 1.0);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: target),
      duration: const Duration(milliseconds: 1500),
      curve: Curves.easeOutCubic,
      builder: (_, progress, __) => SizedBox(
        width: 100, height: 100,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: const Size(100, 100),
              painter: _CalRingPainter(progress: progress),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TweenAnimationBuilder<int>(
                  tween: IntTween(begin: 0, end: consumed),
                  duration: const Duration(milliseconds: 1200),
                  curve: Curves.easeOutCubic,
                  builder: (_, v, __) => Text('$v',
                      style: GoogleFonts.spaceGrotesk(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.fg1,
                          height: 1)),
                ),
                Text('CAL',
                    style: GoogleFonts.inter(
                        fontSize: 7,
                        color: AppColors.fg3,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CalRingPainter extends CustomPainter {
  final double progress;
  _CalRingPainter({required this.progress});

  // Dramatic color ramp — large lightness swing in the blue region so the
  // gradient is visually obvious. Colors are placed at fixed angular positions
  // on the full 360° circle; the drawn arc reveals them incrementally.
  static const _colors = [
    Color(0xFFE8F5FF), // 0.00 — ice-white (12 o'clock start)
    Color(0xFF88C4FF), // 0.08 — sky blue
    Color(0xFF4E91FF), // 0.16 — vivid blue
    Color(0xFF1A5CE8), // 0.24 — deep blue
    Color(0xFF0840C0), // 0.32 — very dark blue (darkest point)
    Color(0xFF0090E0), // 0.40 — electric blue→cyan
    Color(0xFF00C8F8), // 0.47 — bright cyan
    Color(0xFF00DDB8), // 0.54 — teal
    Color(0xFF60F080), // 0.61 — mint bridge
    Color(0xFFCCFF3A), // 0.68 — lime
    Color(0xFFF2FF60), // 0.75 — bright lime
    Color(0xFFBB6AFF), // 0.87 — purple
    Color(0xFFE8F5FF), // 1.00 — wrap back to ice-white
  ];
  static const _stops = [
    0.00, 0.08, 0.16, 0.24, 0.32, 0.40, 0.47, 0.54, 0.61, 0.68, 0.75, 0.87, 1.00,
  ];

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
    const strokeW = 9.0;
    const r = 40.0;

    canvas.drawCircle(center, r, Paint()
      ..color = Colors.black.withValues(alpha: 0.07)
      ..strokeWidth = strokeW
      ..style = PaintingStyle.stroke);

    if (progress <= 0) return;

    final rect = Rect.fromCircle(center: center, radius: r);
    final sweep = progress * 2 * pi;

    // 180 tiny arc segments with interpolated solid colors — avoids web-canvas
    // SweepGradient banding and gives us full control over color transitions.
    const segs = 180;
    for (int i = 0; i < segs; i++) {
      // Map segment midpoint to its angular position in the full circle (0..1).
      final t = ((i + 0.5) / segs) * progress;
      canvas.drawArc(
        rect,
        -pi / 2 + (i / segs) * sweep,
        sweep / segs + 0.004, // slight overlap prevents hairline gaps
        false,
        Paint()
          ..color = _sample(t)
          ..strokeWidth = strokeW
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.butt,
      );
    }

    // Round start cap at 12 o'clock
    canvas.drawCircle(
      Offset(center.dx, center.dy - r),
      strokeW / 2,
      Paint()..color = _sample(0.0),
    );

    // Tip dot at arc end
    if (progress > 0.04) {
      final tipAngle = -pi / 2 + sweep;
      final tip = Offset(center.dx + r * cos(tipAngle), center.dy + r * sin(tipAngle));
      canvas.drawCircle(tip, 6, Paint()
        ..color = Colors.white.withValues(alpha: 0.25)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5));
      canvas.drawCircle(tip, 3.5, Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill);
    }
  }

  @override
  bool shouldRepaint(_CalRingPainter old) => old.progress != progress;
}

// ── Macro bar (animated fill) ─────────────────────────────────────────────────

class _MacroBar extends StatelessWidget {
  final String label;
  final int value;
  final int max;
  final Color color;
  const _MacroBar(
      {required this.label,
      required this.value,
      required this.max,
      required this.color});

  @override
  Widget build(BuildContext context) {
    final pct = (value / max).clamp(0.0, 1.0);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: pct),
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeOutCubic,
      builder: (_, animPct, __) => Row(
        children: [
          // Letter badge
          Container(
            width: 19, height: 19,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.13),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(label,
                  style: GoogleFonts.inter(
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      color: color)),
            ),
          ),
          const SizedBox(width: 7),
          // Animated bar
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: SizedBox(
                height: 5,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(color: Colors.white.withValues(alpha: 0.06)),
                    FractionallySizedBox(
                      widthFactor: animPct,
                      alignment: Alignment.centerLeft,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              color.withValues(alpha: 0.7),
                              color,
                              color.withValues(alpha: 0.88),
                            ],
                            stops: const [0.0, 0.55, 1.0],
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Values
          Text('$value/${max}g',
              style: GoogleFonts.spaceGrotesk(
                  fontSize: 9,
                  color: AppColors.fg3,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// ── Quick action card ─────────────────────────────────────────────────────────

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _QuickAction(
      {required this.icon,
      required this.label,
      required this.color,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
          decoration: BoxDecoration(
            color: AppColors.bg2,
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: AppColors.hairline),
          ),
          child: Column(
            children: [
              Container(
                width: 34, height: 34,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.11),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 17),
              ),
              const SizedBox(height: 6),
              Text(label.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                      fontSize: 7.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.fg2,
                      letterSpacing: 0.3)),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Gym event card ────────────────────────────────────────────────────────────

class _GymEventCard extends StatelessWidget {
  final String image;
  final String category;
  final String title;
  final String time;
  const _GymEventCard({
    super.key,
    required this.image,
    required this.category,
    required this.title,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          NetImage(image, fit: BoxFit.cover),
          // Gradient overlay
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x33000000), Color(0xDD05070D)],
                stops: [0.0, 1.0],
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category chip
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(category,
                      style: GoogleFonts.inter(
                          fontSize: 8,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF05070D),
                          letterSpacing: 0.6)),
                ),
                const Spacer(),
                Text(title,
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 0.1,
                        height: 1.15)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.access_time,
                        color: Colors.white54, size: 11),
                    const SizedBox(width: 4),
                    Text(time,
                        style: GoogleFonts.inter(
                            fontSize: 11,
                            color: Colors.white.withValues(alpha: 0.65))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
