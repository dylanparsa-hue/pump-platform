import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class WorkoutOverviewScreen extends StatefulWidget {
  const WorkoutOverviewScreen({super.key});
  @override
  State<WorkoutOverviewScreen> createState() => _WorkoutOverviewScreenState();
}

class _WorkoutOverviewScreenState extends State<WorkoutOverviewScreen> {
  int _selectedWeek = 1;

  @override
  Widget build(BuildContext context) {
    final stats = context.read<UserStats>();
    final workout = initialWorkout;
    final top = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: Stack(
        children: [
          // Scrollable content
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Full-bleed cinematic hero ────────────────────────
                SizedBox(
                  height: 340,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      NetImage(workout.gymImage, fit: BoxFit.cover),
                      // Dark gradient fade
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: [0, 0.35, 0.65, 1],
                            colors: [
                              Color(0x8C05070D), Colors.transparent,
                              Color(0x66050D0D), Color(0xFF05070D),
                            ],
                          ),
                        ),
                      ),
                      // Top controls
                      Positioned(
                        top: top + 12, left: 20, right: 20,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () => stats.navigateTo('home'),
                              child: Container(
                                width: 42, height: 42,
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.45),
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                                ),
                                child: const Icon(Icons.chevron_left, color: Colors.white, size: 22),
                              ),
                            ),
                            Row(children: [
                              Container(
                                width: 42, height: 42,
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.45),
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                                ),
                                child: const Icon(Icons.ios_share_outlined, color: Colors.white, size: 18),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                width: 42, height: 42,
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.45),
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                                ),
                                child: const Icon(Icons.more_horiz, color: Colors.white, size: 18),
                              ),
                            ]),
                          ],
                        ),
                      ),
                      // Bottom hero text
                      Positioned(
                        left: 20, right: 20, bottom: 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: AppColors.lime.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(color: AppColors.lime.withValues(alpha: 0.4)),
                              ),
                              child: Text(workout.weekDay, style: GoogleFonts.inter(
                                fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.lime, letterSpacing: 1)),
                            ),
                            const SizedBox(height: 10),
                            Text('LEGS\n& CORE', style: GoogleFonts.anton(
                              fontSize: 44, color: Colors.white, height: 0.9, letterSpacing: 1)),
                            const SizedBox(height: 12),
                            // Trainer chip
                            GestureDetector(
                              onTap: () => stats.navigateTo('trainer-profile'),
                              child: Container(
                                padding: const EdgeInsets.fromLTRB(6, 6, 12, 6),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.45),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 26, height: 26,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(colors: [AppColors.blueDeep, AppColors.blue]),
                                      ),
                                      child: const Icon(Icons.person, color: Colors.white, size: 14),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(workout.trainerName, style: GoogleFonts.inter(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w600)),
                                    const SizedBox(width: 4),
                                    const Icon(Icons.chevron_right, color: Colors.white54, size: 14),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Stats row ─────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                  child: Row(children: [
                    _StatCard(Icons.fitness_center_outlined, '6', 'Exercises', AppColors.blueBright),
                    const SizedBox(width: 8),
                    _StatCard(Icons.repeat_outlined, '18', 'Sets', AppColors.lime),
                    const SizedBox(width: 8),
                    _StatCard(Icons.timer_outlined, '45', 'Min', AppColors.purple),
                  ]),
                ),

                // ── Week selector ─────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                  child: Row(children: List.generate(4, (i) {
                    final w = i + 1;
                    final active = _selectedWeek == w;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedWeek = w),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          margin: EdgeInsets.only(right: i < 3 ? 8 : 0),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: active ? AppColors.blue : AppColors.bg2,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: active ? AppColors.blue : AppColors.hairline),
                            boxShadow: active ? [BoxShadow(color: AppColors.blue.withValues(alpha: 0.4), blurRadius: 16, offset: const Offset(0, 4))] : null,
                          ),
                          child: Text('Week $w', textAlign: TextAlign.center,
                            style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700,
                              color: active ? Colors.white : AppColors.fg2, letterSpacing: 0.8)),
                        ),
                      ),
                    );
                  })),
                ),

                // ── Exercise lineup ───────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                  child: Text('CIRCUIT · 3 ROUNDS', style: GoogleFonts.inter(
                    fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.fg3, letterSpacing: 1.4)),
                ),

                ...workout.exercises.asMap().entries.map((entry) {
                  final i = entry.key;
                  final ex = entry.value;
                  return Container(
                    margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: Row(
                      children: [
                        // Number badge
                        Container(
                          width: 28, height: 28,
                          decoration: BoxDecoration(
                            color: AppColors.blue.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(child: Text('${(i + 1).toString().padLeft(2, '0')}',
                            style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.blueBright))),
                        ),
                        const SizedBox(width: 10),
                        // Thumbnail with play overlay
                        Container(
                          width: 60, height: 60,
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                          clipBehavior: Clip.antiAlias,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              NetImage(ex.imageUrl),
                              Container(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Colors.transparent, Color(0x8C000000)],
                                    begin: Alignment.topCenter, end: Alignment.bottomCenter,
                                  ),
                                ),
                              ),
                              Center(
                                child: Container(
                                  width: 26, height: 26,
                                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.95), shape: BoxShape.circle),
                                  child: const Icon(Icons.play_arrow, size: 13, color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Text
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(ex.muscleGroup.toUpperCase(), style: GoogleFonts.inter(
                                fontSize: 9, fontWeight: FontWeight.w600, color: AppColors.lime, letterSpacing: 1)),
                              const SizedBox(height: 3),
                              Text(ex.name, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.fg1),
                                maxLines: 1, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 2),
                              Text('${ex.setsCount} × ${ex.repsCount} reps · ${ex.weight > 0 ? '${ex.weight.toInt()}kg rest' : 'bodyweight'}',
                                style: GoogleFonts.spaceGrotesk(fontSize: 10, color: AppColors.fg3)),
                            ],
                          ),
                        ),
                        const Icon(Icons.more_vert, color: AppColors.fg4, size: 16),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 100),
              ],
            ),
          ),

          // ── Sticky start button ───────────────────────────────────
          Positioned(
            left: 0, right: 0, bottom: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(20, 40, 20, 28 + MediaQuery.of(context).padding.bottom),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter, end: Alignment.bottomCenter,
                  stops: [0, 0.5], colors: [Colors.transparent, AppColors.bg0],
                ),
              ),
              child: GestureDetector(
                onTap: () => stats.navigateTo('active-workout'),
                child: Container(
                  height: 58,
                  decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: [BoxShadow(color: AppColors.lime.withValues(alpha: 0.35), blurRadius: 24, offset: const Offset(0, 8))],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.play_arrow_rounded, color: Color(0xFF05070D), size: 22),
                      const SizedBox(width: 8),
                      Text('Start Workout', style: GoogleFonts.inter(
                        fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF05070D), letterSpacing: 0.3)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;
  const _StatCard(this.icon, this.value, this.label, this.color);

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(height: 6),
        Text(value, style: GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.fg1)),
        Text(label, style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.fg4, letterSpacing: 1)),
      ]),
    ),
  );
}
