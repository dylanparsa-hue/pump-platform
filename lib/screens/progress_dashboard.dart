import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/weight_chart.dart';

class ProgressDashboard extends StatefulWidget {
  const ProgressDashboard({super.key});
  @override
  State<ProgressDashboard> createState() => _ProgressDashboardState();
}

class _ProgressDashboardState extends State<ProgressDashboard>
    with SingleTickerProviderStateMixin {
  String _period = '3m';
  late AnimationController _entranceCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  static const _weights = [85.4, 85.1, 84.9, 84.4, 84.0, 83.7, 83.2, 82.8, 82.4];
  static const _completionData = [4.0, 5.0, 3.0, 5.0, 6.0, 4.0, 5.0, 6.0, 7.0];
  static const _nutritionData = [2150.0, 2380.0, 2210.0, 2450.0, 2320.0, 2180.0, 2297.0];

  @override
  void initState() {
    super.initState();
    _entranceCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fade = CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero)
        .animate(CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOutCubic));
    _entranceCtrl.forward();
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStats>();
    final top = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: top + 16),

                    // ── Header
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Your journey', style: GoogleFonts.inter(fontSize: 12, color: AppColors.fg3)),
                                Text('PROGRESS', style: GoogleFonts.anton(fontSize: 30, color: AppColors.fg1, letterSpacing: 1)),
                              ],
                            ),
                          ),
                          Container(
                            width: 40, height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.bg2,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.hairline),
                            ),
                            child: const Icon(Icons.share_outlined, color: AppColors.fg2, size: 16),
                          ),
                        ],
                      ),
                    ),

                    // ── Privacy banner
                    Container(
                      margin: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: AppColors.blue.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.blue.withValues(alpha: 0.25)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.lock_outline, color: AppColors.blueBright, size: 16),
                          const SizedBox(width: 10),
                          Expanded(child: Text('Your progress is private by default.',
                              style: GoogleFonts.inter(fontSize: 11.5, color: AppColors.fg2))),
                          GestureDetector(
                            onTap: () => stats.navigateTo('trainer-profile'),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(color: AppColors.blue, borderRadius: BorderRadius.circular(999)),
                              child: Text('Share', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 0.6)),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ── Period picker
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                      child: Row(
                        children: ['1w', '1m', '3m', '6m', '1y'].map((p) {
                          final active = _period == p;
                          return Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _period = p),
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 3),
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                decoration: BoxDecoration(
                                  color: active ? AppColors.bg3 : Colors.transparent,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: active ? AppColors.hairline2 : Colors.transparent),
                                ),
                                child: Text(p.toUpperCase(), textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700,
                                    color: active ? AppColors.fg1 : AppColors.fg3, letterSpacing: 0.8)),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    // ── Weight chart card
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: _Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text('BODY WEIGHT', style: GoogleFonts.inter(fontSize: 10, color: AppColors.fg3, fontWeight: FontWeight.w600, letterSpacing: 1.4)),
                                  const SizedBox(height: 4),
                                  Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
                                    TweenAnimationBuilder<double>(
                                      tween: Tween(begin: 79.0, end: 82.4),
                                      duration: const Duration(milliseconds: 1200),
                                      curve: Curves.easeOutCubic,
                                      builder: (_, v, __) => Text(v.toStringAsFixed(1),
                                        style: GoogleFonts.spaceGrotesk(fontSize: 36, fontWeight: FontWeight.w700, color: AppColors.fg1, height: 1)),
                                    ),
                                    const SizedBox(width: 6),
                                    Text('kg', style: GoogleFonts.inter(fontSize: 14, color: AppColors.fg3)),
                                  ]),
                                ]),
                                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                  _Chip(label: '↓ 3.0 kg lost', color: AppColors.success),
                                  const SizedBox(height: 4),
                                  Text('Since Feb', style: GoogleFonts.inter(fontSize: 11, color: AppColors.fg3)),
                                ]),
                              ],
                            ),
                            const SizedBox(height: 16),
                            AnimatedWeightChart(weights: _weights, primaryColor: AppColors.blueBright, accentColor: AppColors.lime),
                          ],
                        ),
                      ),
                    ),

                    // ── Personal bests
                    _SectionHeader(title: 'PERSONAL BESTS', action: 'All', onAction: () {}),
                    SizedBox(
                      height: 132,
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                        scrollDirection: Axis.horizontal,
                        children: const [
                          _PRCard(name: 'Bench Press', value: '92.5', unit: 'kg × 5', delta: '+2.5kg', color: AppColors.blue),
                          SizedBox(width: 10),
                          _PRCard(name: 'Back Squat', value: '140', unit: 'kg × 3', delta: '+5kg', color: AppColors.lime),
                          SizedBox(width: 10),
                          _PRCard(name: 'Deadlift', value: '170', unit: 'kg × 1', delta: '+10kg', color: AppColors.purple),
                          SizedBox(width: 10),
                          _PRCard(name: 'OHP', value: '55', unit: 'kg × 5', delta: '+2.5kg', color: AppColors.warning),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ── Workout consistency
                    const _SectionHeader(title: 'WORKOUT CONSISTENCY'),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      child: _Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text('SESSIONS / WEEK', style: GoogleFonts.inter(fontSize: 10, color: AppColors.fg3, fontWeight: FontWeight.w600, letterSpacing: 1.4)),
                                  const SizedBox(height: 4),
                                  Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
                                    TweenAnimationBuilder<int>(
                                      tween: IntTween(begin: 0, end: 7),
                                      duration: const Duration(milliseconds: 900),
                                      curve: Curves.easeOutCubic,
                                      builder: (_, v, __) => Text('$v', style: GoogleFonts.spaceGrotesk(fontSize: 36, fontWeight: FontWeight.w700, color: AppColors.fg1, height: 1)),
                                    ),
                                    const SizedBox(width: 6),
                                    Text('/ week', style: GoogleFonts.inter(fontSize: 14, color: AppColors.fg3)),
                                  ]),
                                ]),
                                _Chip(label: 'Streak Best', color: AppColors.lime),
                              ],
                            ),
                            const SizedBox(height: 16),
                            _AnimatedBarChart(data: _completionData, max: 7, color: AppColors.blue),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: ['Wk1','Wk2','Wk3','Wk4','Wk5','Wk6','Wk7','Wk8','Wk9']
                                  .map((l) => Text(l, style: GoogleFonts.inter(fontSize: 9, color: AppColors.fg3))).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ── Transformation before/after
                    const _SectionHeader(title: 'TRANSFORMATION'),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(child: _TransformPhoto(
                                imageUrl: 'https://images.unsplash.com/photo-1517838277536-f5f99be501cd?q=80&w=300',
                                label: 'BEFORE',
                                date: 'FEB 28',
                                weight: '85.4 kg',
                                isAfter: false,
                              )),
                              const SizedBox(width: 10),
                              Expanded(child: _TransformPhoto(
                                imageUrl: 'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?q=80&w=300',
                                label: 'AFTER',
                                date: 'NOW · MAY 23',
                                weight: '82.4 kg',
                                isAfter: true,
                              )),
                            ],
                          ),
                          const SizedBox(height: 12),
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              decoration: BoxDecoration(
                                color: AppColors.bg2,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.hairline),
                              ),
                              child: Text('VIEW ALL TRANSFORMATION PHOTOS', textAlign: TextAlign.center,
                                style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.fg2, letterSpacing: 0.6)),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ── Nutrition trend
                    const _SectionHeader(title: 'NUTRITION TREND'),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      child: _Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text('AVG DAILY CALORIES', style: GoogleFonts.inter(fontSize: 10, color: AppColors.fg3, fontWeight: FontWeight.w600, letterSpacing: 1.4)),
                                  const SizedBox(height: 4),
                                  Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
                                    TweenAnimationBuilder<int>(
                                      tween: IntTween(begin: 0, end: 2297),
                                      duration: const Duration(milliseconds: 1200),
                                      curve: Curves.easeOutCubic,
                                      builder: (_, v, __) {
                                        final s = v.toString();
                                        final fmt = v >= 1000 ? '${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}' : s;
                                        return Text(fmt, style: GoogleFonts.spaceGrotesk(fontSize: 30, fontWeight: FontWeight.w700, color: AppColors.fg1, height: 1));
                                      },
                                    ),
                                    const SizedBox(width: 6),
                                    Text('cal', style: GoogleFonts.inter(fontSize: 13, color: AppColors.fg3)),
                                  ]),
                                ]),
                                _Chip(label: '↑ +127 cal', color: AppColors.warning),
                              ],
                            ),
                            const SizedBox(height: 16),
                            _NutritionChart(data: _nutritionData),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                                  .map((l) => SizedBox(width: 28, child: Text(l, textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(fontSize: 9, color: AppColors.fg3)))).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ── Milestones
                    const _SectionHeader(title: 'MILESTONES'),
                    SizedBox(
                      height: 130,
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                        scrollDirection: Axis.horizontal,
                        children: const [
                          _MilestoneCard(icon: Icons.military_tech, label: 'First 100 Workouts', date: 'Apr 12', color: AppColors.lime),
                          SizedBox(width: 10),
                          _MilestoneCard(icon: Icons.local_fire_department, label: '30 Day Streak', date: 'May 4', color: AppColors.warning),
                          SizedBox(width: 10),
                          _MilestoneCard(icon: Icons.military_tech, label: 'Bench × Bodyweight', date: 'May 18', color: AppColors.blueBright),
                          SizedBox(width: 10),
                          _MilestoneCard(icon: Icons.trending_up, label: '5 kg Lean Gain', date: 'May 22', color: AppColors.purple),
                        ],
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
          Expanded(child: Text(title, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.fg3, letterSpacing: 1.4))),
          if (action != null)
            GestureDetector(onTap: onAction,
              child: Text(action!, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.blueBright))),
        ],
      ),
    );
  }
}

// ── Card container ────────────────────────────────────────────────────────────

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [AppColors.bg2, AppColors.bg1]),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.hairline),
        boxShadow: const [BoxShadow(color: Color(0x59000000), blurRadius: 16, offset: Offset(0, 4))],
      ),
      child: child,
    );
  }
}

// ── Chip ──────────────────────────────────────────────────────────────────────

class _Chip extends StatelessWidget {
  final String label;
  final Color color;
  const _Chip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: color, letterSpacing: 0.4)),
    );
  }
}

// ── Personal best card ────────────────────────────────────────────────────────

class _PRCard extends StatelessWidget {
  final String name;
  final String value;
  final String unit;
  final String delta;
  final Color color;
  const _PRCard({required this.name, required this.value, required this.unit, required this.delta, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 148,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(width: 28, height: 28, decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.fitness_center, size: 14, color: color)),
            const SizedBox(width: 8),
            _Chip(label: delta, color: color),
          ]),
          const SizedBox(height: 8),
          Text(name, style: GoogleFonts.inter(fontSize: 11, color: AppColors.fg3, letterSpacing: 0.6)),
          const SizedBox(height: 4),
          Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
            Text(value, style: GoogleFonts.spaceGrotesk(fontSize: 26, fontWeight: FontWeight.w700, color: color, height: 1)),
            const SizedBox(width: 4),
            Text(unit, style: GoogleFonts.inter(fontSize: 10, color: AppColors.fg3)),
          ]),
        ],
      ),
    );
  }
}

// ── Milestone card ────────────────────────────────────────────────────────────

class _MilestoneCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String date;
  final Color color;
  const _MilestoneCard({required this.icon, required this.label, required this.date, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: color.withValues(alpha: 0.2), blurRadius: 16)],
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.fg1), maxLines: 2),
          const SizedBox(height: 4),
          Text(date, style: GoogleFonts.spaceGrotesk(fontSize: 10, color: AppColors.fg3)),
        ],
      ),
    );
  }
}

// ── Animated bar chart ────────────────────────────────────────────────────────

class _AnimatedBarChart extends StatefulWidget {
  final List<double> data;
  final double max;
  final Color color;
  const _AnimatedBarChart({required this.data, required this.max, required this.color});

  @override
  State<_AnimatedBarChart> createState() => _AnimatedBarChartState();
}

class _AnimatedBarChartState extends State<_AnimatedBarChart> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _ctrl.forward();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => SizedBox(
        height: 100,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: widget.data.map((v) {
            final pct = (v / widget.max).clamp(0.0, 1.0) * _anim.value;
            final isLast = v == widget.data.last;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Flexible(
                      child: FractionallySizedBox(
                        heightFactor: pct.clamp(0.0, 1.0),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: isLast
                                ? [AppColors.lime, AppColors.limeDeep]
                                : [widget.color.withValues(alpha: 0.6), widget.color.withValues(alpha: 0.4)],
                            ),
                            borderRadius: BorderRadius.circular(4),
                            boxShadow: isLast ? [BoxShadow(color: AppColors.lime.withValues(alpha: 0.4), blurRadius: 8)] : null,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// ── Transformation before/after photo ────────────────────────────────────────

class _TransformPhoto extends StatelessWidget {
  final String imageUrl;
  final String label;
  final String date;
  final String weight;
  final bool isAfter;
  const _TransformPhoto({
    required this.imageUrl, required this.label,
    required this.date, required this.weight, required this.isAfter,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isAfter ? AppColors.lime.withValues(alpha: 0.45) : AppColors.hairline),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          NetImage(imageUrl, fit: BoxFit.cover),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x33000000), Color(0xCC000000)],
              ),
            ),
          ),
          Positioned(
            top: 10, left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isAfter ? AppColors.lime : AppColors.bg2.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(label, style: GoogleFonts.inter(
                fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 0.8,
                color: isAfter ? const Color(0xFF05070D) : AppColors.fg2)),
            ),
          ),
          Positioned(
            bottom: 10, left: 10, right: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(date, style: GoogleFonts.inter(fontSize: 9, color: Colors.white.withValues(alpha: 0.65), letterSpacing: 0.4)),
                const SizedBox(height: 2),
                Text(weight, style: GoogleFonts.spaceGrotesk(
                  fontSize: 18, fontWeight: FontWeight.w700,
                  color: isAfter ? AppColors.lime : Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Nutrition trend chart ─────────────────────────────────────────────────────

class _NutritionChart extends StatefulWidget {
  final List<double> data;
  const _NutritionChart({required this.data});

  @override
  State<_NutritionChart> createState() => _NutritionChartState();
}

class _NutritionChartState extends State<_NutritionChart> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _ctrl.forward();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: AnimatedBuilder(
        animation: _anim,
        builder: (_, __) => CustomPaint(
          painter: _NutritionChartPainter(data: widget.data, animProgress: _anim.value),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class _NutritionChartPainter extends CustomPainter {
  final List<double> data;
  final double animProgress;

  _NutritionChartPainter({required this.data, required this.animProgress});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.length < 2) return;
    final minV = data.reduce(min) - 300;
    final maxV = data.reduce(max) + 300;
    final range = maxV - minV;
    final step = size.width / (data.length - 1);

    final pts = <Offset>[];
    for (int i = 0; i < data.length; i++) {
      final x = i * step;
      final y = size.height - ((data[i] - minV) / range) * size.height * 0.85 - size.height * 0.05;
      pts.add(Offset(x, y));
    }

    final visibleCount = (pts.length * animProgress).ceil().clamp(1, pts.length);
    final visible = pts.sublist(0, visibleCount);

    final path = Path()..moveTo(visible.first.dx, visible.first.dy);
    for (int i = 1; i < visible.length; i++) {
      final prev = visible[i - 1];
      final curr = visible[i];
      final cpx = (prev.dx + curr.dx) / 2;
      path.cubicTo(cpx, prev.dy, cpx, curr.dy, curr.dx, curr.dy);
    }

    // Area fill
    final areaPath = Path.from(path)
      ..lineTo(visible.last.dx, size.height)
      ..lineTo(visible.first.dx, size.height)
      ..close();
    canvas.drawPath(areaPath, Paint()
      ..shader = LinearGradient(
        colors: [AppColors.lime.withValues(alpha: 0.20), AppColors.lime.withValues(alpha: 0.0)],
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill);

    // Crisp lime line — no blur for performance
    canvas.drawPath(path, Paint()
      ..color = AppColors.lime
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round);

    // Last point highlight — single blur call
    if (visible.length >= pts.length) {
      final pt = visible.last;
      canvas.drawCircle(pt, 5, Paint()
        ..color = AppColors.lime.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5));
      canvas.drawCircle(pt, 4, Paint()..color = AppColors.lime..style = PaintingStyle.fill);
      canvas.drawCircle(pt, 4, Paint()
        ..color = Colors.black.withValues(alpha: 0.18)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2);
    }
  }

  @override
  bool shouldRepaint(_NutritionChartPainter old) => old.animProgress != animProgress;
}
