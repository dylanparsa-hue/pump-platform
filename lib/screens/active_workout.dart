import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ActiveWorkoutScreen extends StatefulWidget {
  const ActiveWorkoutScreen({super.key});
  @override
  State<ActiveWorkoutScreen> createState() => _ActiveWorkoutScreenState();
}

class _ActiveWorkoutScreenState extends State<ActiveWorkoutScreen> {
  int _exerciseIndex = 0;
  late List<List<SetData>> _setsData;
  late Timer _timer;
  int _elapsed = 0;

  @override
  void initState() {
    super.initState();
    final workout = initialWorkout;
    _setsData = workout.exercises.map((e) =>
      List.generate(e.setsCount, (i) => SetData(reps: e.repsCount, weight: e.weight))
    ).toList();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _elapsed++);
    });
  }

  @override
  void dispose() { _timer.cancel(); super.dispose(); }

  String get _timeStr {
    final m = _elapsed ~/ 60;
    final s = _elapsed % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final stats = context.read<UserStats>();
    final workout = initialWorkout;
    final exercise = workout.exercises[_exerciseIndex];
    final sets = _setsData[_exerciseIndex];
    final completedSets = sets.where((s) => s.completed).length;
    final totalExercises = workout.exercises.length;

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: Column(
        children: [
          // ── Header
          Container(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 8,
              left: 16, right: 16, bottom: 14,
            ),
            decoration: const BoxDecoration(
              color: AppColors.bg1,
              border: Border(bottom: BorderSide(color: AppColors.hairline)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => stats.navigateTo('workout-overview'),
                      child: Container(
                        height: 36, width: 36,
                        decoration: BoxDecoration(
                          color: AppColors.bg3,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.hairline2),
                        ),
                        child: const Icon(Icons.arrow_back, color: AppColors.fg2, size: 16),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Column(
                          children: [
                            Text(_timeStr, style: GoogleFonts.spaceGrotesk(
                              fontSize: 24, fontWeight: FontWeight.w700,
                              color: AppColors.lime, letterSpacing: -0.5,
                            )),
                            Text('ACTIVE SESSION', style: GoogleFonts.inter(
                              fontSize: 8, fontWeight: FontWeight.w700,
                              color: AppColors.fg4, letterSpacing: 1.6,
                            )),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        PulsingDot(color: AppColors.success),
                        const SizedBox(width: 6),
                        Text('LIVE', style: GoogleFonts.inter(
                          fontSize: 9, fontWeight: FontWeight.w700,
                          color: AppColors.success, letterSpacing: 1,
                        )),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Progress bar
                Row(
                  children: workout.exercises.asMap().entries.map((e) => Expanded(
                    child: Container(
                      height: 3,
                      margin: EdgeInsets.only(right: e.key < totalExercises - 1 ? 3 : 0),
                      decoration: BoxDecoration(
                        color: e.key < _exerciseIndex
                            ? AppColors.lime
                            : e.key == _exerciseIndex
                              ? AppColors.lime.withValues(alpha: 0.4)
                              : AppColors.bg3,
                        borderRadius: BorderRadius.circular(99),
                      ),
                    ),
                  )).toList(),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Exercise header
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('EXERCISE ${_exerciseIndex + 1} OF $totalExercises',
                              style: GoogleFonts.inter(fontSize: 9, color: AppColors.lime,
                                fontWeight: FontWeight.w700, letterSpacing: 1.6)),
                            const SizedBox(height: 4),
                            Text(exercise.name, style: GoogleFonts.anton(
                              fontSize: 28, color: AppColors.fg1, letterSpacing: 0.5, height: 1)),
                            const SizedBox(height: 2),
                            Text(exercise.muscleGroup, style: GoogleFonts.inter(
                              fontSize: 12, color: AppColors.fg3)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColors.lime.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.lime.withValues(alpha: 0.25)),
                        ),
                        child: Column(
                          children: [
                            Text('$completedSets/${sets.length}', style: GoogleFonts.spaceGrotesk(
                              fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.lime)),
                            Text('SETS', style: GoogleFonts.inter(
                              fontSize: 8, fontWeight: FontWeight.w700,
                              color: AppColors.fg4, letterSpacing: 1)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // ── Exercise image
                  Container(
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.hairline2),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        NetImage(exercise.imageUrl, fit: BoxFit.cover),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.transparent, AppColors.bg0.withValues(alpha: 0.75)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 12, left: 14,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: AppColors.bg0.withValues(alpha: 0.8),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.hairline2),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.fitness_center_outlined, color: AppColors.blue, size: 12),
                                const SizedBox(width: 5),
                                Text('${sets.length} sets × ${sets.first.reps} reps',
                                  style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600,
                                    color: AppColors.fg1)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Sets table
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 36,
                                child: Text('SET', style: GoogleFonts.inter(
                                  fontSize: 9, fontWeight: FontWeight.w700,
                                  color: AppColors.fg4, letterSpacing: 1.2)),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text('REPS', textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700,
                                    color: AppColors.fg4, letterSpacing: 1.2)),
                              ),
                              Expanded(
                                child: Text('KG', textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700,
                                    color: AppColors.fg4, letterSpacing: 1.2)),
                              ),
                              const SizedBox(width: 48),
                            ],
                          ),
                        ),
                        const Divider(color: AppColors.hairline, height: 1),
                        ...sets.asMap().entries.map((entry) {
                          final i = entry.key;
                          final s = entry.value;
                          return Container(
                            decoration: BoxDecoration(
                              color: s.completed ? AppColors.lime.withValues(alpha: 0.04) : Colors.transparent,
                              border: i < sets.length - 1
                                ? const Border(bottom: BorderSide(color: AppColors.hairline))
                                : null,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 36,
                                    child: Text('${i + 1}', style: GoogleFonts.spaceGrotesk(
                                      fontSize: 15, fontWeight: FontWeight.w700,
                                      color: s.completed ? AppColors.lime : AppColors.fg3)),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text('${s.reps}', textAlign: TextAlign.center,
                                      style: GoogleFonts.spaceGrotesk(
                                        fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.fg1)),
                                  ),
                                  Expanded(
                                    child: Text(s.weight > 0 ? s.weight.toStringAsFixed(1) : '—',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.spaceGrotesk(
                                        fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.fg1)),
                                  ),
                                  GestureDetector(
                                    onTap: () => setState(() {
                                      _setsData[_exerciseIndex][i].completed = !s.completed;
                                    }),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 180),
                                      width: 40, height: 32,
                                      decoration: BoxDecoration(
                                        color: s.completed
                                          ? AppColors.lime.withValues(alpha: 0.15)
                                          : AppColors.bg3,
                                        borderRadius: BorderRadius.circular(9),
                                        border: Border.all(
                                          color: s.completed ? AppColors.lime : AppColors.hairline2,
                                        ),
                                      ),
                                      child: Icon(
                                        s.completed ? Icons.check_rounded : Icons.radio_button_unchecked,
                                        size: 16,
                                        color: s.completed ? AppColors.lime : AppColors.fg4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Navigation buttons
                  Row(
                    children: [
                      if (_exerciseIndex > 0) ...[
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _exerciseIndex--),
                            child: Container(
                              height: 52,
                              decoration: BoxDecoration(
                                color: AppColors.bg2,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: AppColors.hairline2),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.arrow_back, color: AppColors.fg3, size: 16),
                                  const SizedBox(width: 6),
                                  Text('Previous', style: GoogleFonts.inter(
                                    fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.fg2)),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],
                      Expanded(
                        child: _exerciseIndex < totalExercises - 1
                          ? GestureDetector(
                              onTap: () => setState(() => _exerciseIndex++),
                              child: Container(
                                height: 52,
                                decoration: BoxDecoration(
                                  color: AppColors.blue,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [BoxShadow(
                                    color: AppColors.blue.withValues(alpha: 0.35),
                                    blurRadius: 20, offset: const Offset(0, 6))],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text('NEXT EXERCISE', style: GoogleFonts.inter(
                                      fontSize: 14, fontWeight: FontWeight.w700,
                                      color: Colors.white, letterSpacing: 0.4)),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                                  ],
                                ),
                              ),
                            )
                          : GestureDetector(
                              onTap: () {
                                stats.addCoins(75);
                                stats.incrementStreak();
                                stats.completedWorkouts++;
                                stats.navigateTo('workout-completed');
                              },
                              child: Container(
                                height: 52,
                                decoration: BoxDecoration(
                                  color: AppColors.lime,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [BoxShadow(
                                    color: AppColors.lime.withValues(alpha: 0.35),
                                    blurRadius: 20, offset: const Offset(0, 6))],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.military_tech, color: Color(0xFF05070D), size: 18),
                                    const SizedBox(width: 8),
                                    Text('FINISH WORKOUT', style: GoogleFonts.inter(
                                      fontSize: 14, fontWeight: FontWeight.w700,
                                      color: const Color(0xFF05070D), letterSpacing: 0.4)),
                                  ],
                                ),
                              ),
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
