import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/confetti_widget.dart';

class WorkoutCompletedScreen extends StatefulWidget {
  const WorkoutCompletedScreen({super.key});
  @override
  State<WorkoutCompletedScreen> createState() => _WorkoutCompletedScreenState();
}

class _WorkoutCompletedScreenState extends State<WorkoutCompletedScreen>
    with TickerProviderStateMixin {
  late AnimationController _heroCtrl;
  late AnimationController _statsCtrl;
  late Animation<double> _heroScale;
  late Animation<double> _heroFade;
  late Animation<double> _statsFade;
  late Animation<Offset> _statsSlide;

  @override
  void initState() {
    super.initState();
    _heroCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _statsCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _heroScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _heroCtrl, curve: Curves.elasticOut));
    _heroFade = CurvedAnimation(parent: _heroCtrl, curve: Curves.easeOut);
    _statsFade = CurvedAnimation(parent: _statsCtrl, curve: Curves.easeOut);
    _statsSlide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _statsCtrl, curve: Curves.easeOutCubic));
    _heroCtrl.forward();
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) _statsCtrl.forward();
    });
  }

  @override
  void dispose() { _heroCtrl.dispose(); _statsCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStats>();

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const ConfettiOverlay(primaryColor: AppColors.blue, accentColor: AppColors.lime),

          // Background glows
          Positioned(top: -80, right: -80,
            child: Container(width: 300, height: 300,
              decoration: BoxDecoration(shape: BoxShape.circle,
                gradient: RadialGradient(colors: [AppColors.lime.withValues(alpha: 0.18), Colors.transparent])))),
          Positioned(bottom: -60, left: -60,
            child: Container(width: 260, height: 260,
              decoration: BoxDecoration(shape: BoxShape.circle,
                gradient: RadialGradient(colors: [AppColors.blue.withValues(alpha: 0.15), Colors.transparent])))),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 32),

                  // Medal icon
                  FadeTransition(
                    opacity: _heroFade,
                    child: ScaleTransition(
                      scale: _heroScale,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Glow ring
                          Container(
                            width: 130, height: 130,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(colors: [
                                AppColors.lime.withValues(alpha: 0.25),
                                Colors.transparent,
                              ]),
                            ),
                          ),
                          // Outer ring
                          Container(
                            width: 108, height: 108,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.lime.withValues(alpha: 0.4), width: 1.5),
                              color: AppColors.lime.withValues(alpha: 0.06),
                            ),
                          ),
                          // Inner icon container
                          Container(
                            width: 88, height: 88,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.lime.withValues(alpha: 0.12),
                              border: Border.all(color: AppColors.lime, width: 2),
                              boxShadow: [BoxShadow(color: AppColors.lime.withValues(alpha: 0.35), blurRadius: 30)],
                            ),
                            child: const Icon(Icons.military_tech, size: 46, color: AppColors.lime),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  FadeTransition(
                    opacity: _heroFade,
                    child: Column(
                      children: [
                        Text('WORKOUT', style: GoogleFonts.anton(fontSize: 44, color: AppColors.fg1, letterSpacing: 1, height: 0.9)),
                        ShaderMask(
                          shaderCallback: (r) => const LinearGradient(
                            colors: [AppColors.blue, AppColors.lime],
                          ).createShader(r),
                          child: Text('COMPLETE', style: GoogleFonts.anton(fontSize: 44, color: Colors.white, letterSpacing: 1, height: 0.9)),
                        ),
                        const SizedBox(height: 10),
                        Text('You crushed it. Keep the momentum going.', textAlign: TextAlign.center,
                          style: GoogleFonts.inter(fontSize: 14, color: AppColors.fg3)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Stats card
                  SlideTransition(
                    position: _statsSlide,
                    child: FadeTransition(
                      opacity: _statsFade,
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                            decoration: BoxDecoration(
                              color: AppColors.bg2,
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(color: AppColors.hairline2),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _Stat('45', 'MIN', Icons.timer_outlined, AppColors.blue),
                                Container(width: 1, height: 44, color: AppColors.hairline),
                                _Stat('6', 'EXERCISES', Icons.fitness_center_outlined, AppColors.lime),
                                Container(width: 1, height: 44, color: AppColors.hairline),
                                _Stat('382', 'KCAL', Icons.local_fire_department_outlined, AppColors.warning),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),

                          // Coins earned
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFE07B00), Color(0xFFF59E0B)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFF59E0B).withValues(alpha: 0.40),
                                  blurRadius: 20,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 34, height: 34,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.22),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(Icons.monetization_on, size: 19, color: Colors.white),
                                ),
                                const SizedBox(width: 12),
                                Text('+75 PUMP COINS EARNED', style: GoogleFonts.inter(
                                    fontSize: 15, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 0.4)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  SlideTransition(
                    position: _statsSlide,
                    child: FadeTransition(
                      opacity: _statsFade,
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () => stats.navigateTo('home'),
                            child: Container(
                              width: double.infinity, height: 54,
                              decoration: BoxDecoration(
                                color: AppColors.lime,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [BoxShadow(color: AppColors.lime.withValues(alpha: 0.35), blurRadius: 20, offset: const Offset(0, 8))],
                              ),
                              child: Center(child: Text('BACK TO HOME', style: GoogleFonts.inter(
                                  fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF05070D), letterSpacing: 0.6))),
                            ),
                          ),
                          const SizedBox(height: 14),
                          GestureDetector(
                            onTap: () => stats.navigateTo('progress'),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.show_chart, size: 14, color: AppColors.fg4),
                                const SizedBox(width: 6),
                                Text('View Progress', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.fg3)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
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

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;
  const _Stat(this.value, this.label, this.icon, this.color);

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Icon(icon, color: color, size: 18),
      const SizedBox(height: 5),
      Text(value, style: GoogleFonts.spaceGrotesk(fontSize: 24, fontWeight: FontWeight.w700, color: color)),
      Text(label, style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.fg4, letterSpacing: 0.8)),
    ],
  );
}
