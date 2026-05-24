import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _step = 0;
  String _selectedGoal = 'Build Lean Muscle';
  String _selectedLevel = 'Intermediate';
  double _targetWeight = 75;

  static const _goals = [
    ('Build Lean Muscle',     Icons.fitness_center,        'Strength & hypertrophy'),
    ('Lose Body Fat',         Icons.local_fire_department,  'Caloric deficit & cardio'),
    ('Improve Endurance',     Icons.directions_run,         'Cardio & stamina'),
    ('Athletic Performance',  Icons.sports,                 'Power, speed & agility'),
  ];

  static const _levels = ['Beginner', 'Intermediate', 'Advanced', 'Elite'];

  @override
  Widget build(BuildContext context) {
    final config = context.watch<AppConfig>();
    final stats = context.read<UserStats>();
    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress pills
              Row(
                children: List.generate(3, (i) => Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 4,
                    margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
                    decoration: BoxDecoration(
                      color: i <= _step ? AppColors.lime : AppColors.bg3,
                      borderRadius: BorderRadius.circular(99),
                      boxShadow: i <= _step ? [BoxShadow(color: AppColors.lime.withValues(alpha: 0.4), blurRadius: 6)] : null,
                    ),
                  ),
                )),
              ),
              const SizedBox(height: 36),

              Expanded(child: _buildStep(config)),
              const SizedBox(height: 24),

              GestureDetector(
                onTap: () {
                  if (_step < 2) {
                    setState(() => _step++);
                  } else {
                    final goalStr = '$_selectedGoal ($_selectedLevel, Target: ${_targetWeight.toStringAsFixed(0)}kg)';
                    stats.goal = goalStr;
                    stats.navigateTo('home');
                    stats.showToast('Welcome to ${config.gymName}!');
                  }
                },
                child: Container(
                  width: double.infinity, height: 54,
                  decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: AppColors.lime.withValues(alpha: 0.35), blurRadius: 20, offset: const Offset(0, 8))],
                  ),
                  child: Center(
                    child: Text(
                      _step < 2 ? 'CONTINUE' : 'START MY JOURNEY',
                      style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF05070D), letterSpacing: 0.6),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep(AppConfig config) {
    switch (_step) {
      case 0: return _buildGoalStep();
      case 1: return _buildLevelStep();
      default: return _buildWeightStep();
    }
  }

  Widget _buildGoalStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('01 / 03', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.lime, letterSpacing: 1.4)),
        const SizedBox(height: 10),
        Text("WHAT'S YOUR\nPRIMARY GOAL?", style: GoogleFonts.anton(fontSize: 32, color: AppColors.fg1, height: 0.95, letterSpacing: 0.5)),
        const SizedBox(height: 10),
        Text("We'll personalize your training plan accordingly.", style: GoogleFonts.inter(fontSize: 13, color: AppColors.fg3)),
        const SizedBox(height: 28),
        Expanded(
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.15,
            ),
            itemCount: _goals.length,
            itemBuilder: (_, i) {
              final (label, icon, sub) = _goals[i];
              final selected = _selectedGoal == label;
              return GestureDetector(
                onTap: () => setState(() => _selectedGoal = label),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.blue.withValues(alpha: 0.12) : AppColors.bg2,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: selected ? AppColors.blue : AppColors.hairline,
                      width: selected ? 1.5 : 1,
                    ),
                    boxShadow: selected ? [BoxShadow(color: AppColors.blue.withValues(alpha: 0.2), blurRadius: 16)] : null,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(
                          color: selected ? AppColors.blue.withValues(alpha: 0.2) : AppColors.bg3,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(icon, color: selected ? AppColors.blueBright : AppColors.fg4, size: 20),
                      ),
                      const Spacer(),
                      Text(label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700,
                        color: selected ? AppColors.fg1 : AppColors.fg2)),
                      const SizedBox(height: 2),
                      Text(sub, style: GoogleFonts.inter(fontSize: 10, color: AppColors.fg4)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLevelStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('02 / 03', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.lime, letterSpacing: 1.4)),
        const SizedBox(height: 10),
        Text('EXPERIENCE\nLEVEL?', style: GoogleFonts.anton(fontSize: 32, color: AppColors.fg1, height: 0.95, letterSpacing: 0.5)),
        const SizedBox(height: 10),
        Text('This helps calibrate workout intensity.', style: GoogleFonts.inter(fontSize: 13, color: AppColors.fg3)),
        const SizedBox(height: 28),
        Expanded(
          child: Column(
            children: _levels.map((level) {
              final selected = _selectedLevel == level;
              return GestureDetector(
                onTap: () => setState(() => _selectedLevel = level),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.blue.withValues(alpha: 0.10) : AppColors.bg2,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: selected ? AppColors.blue : AppColors.hairline, width: selected ? 1.5 : 1),
                  ),
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 22, height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selected ? AppColors.blue : Colors.transparent,
                          border: Border.all(color: selected ? AppColors.blue : AppColors.fg4, width: 2),
                        ),
                        child: selected ? const Icon(Icons.check, size: 13, color: Colors.white) : null,
                      ),
                      const SizedBox(width: 16),
                      Text(level, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600,
                        color: selected ? AppColors.fg1 : AppColors.fg3)),
                      const Spacer(),
                      if (selected)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.lime.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text('SELECTED', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.lime, letterSpacing: 0.8)),
                        ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildWeightStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('03 / 03', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.lime, letterSpacing: 1.4)),
        const SizedBox(height: 10),
        Text('TARGET\nWEIGHT?', style: GoogleFonts.anton(fontSize: 32, color: AppColors.fg1, height: 0.95, letterSpacing: 0.5)),
        const SizedBox(height: 10),
        Text('Set your goal weight for progress tracking.', style: GoogleFonts.inter(fontSize: 13, color: AppColors.fg3)),
        const SizedBox(height: 48),
        Center(
          child: Column(
            children: [
              Text('${_targetWeight.toStringAsFixed(0)}',
                style: GoogleFonts.spaceGrotesk(fontSize: 80, fontWeight: FontWeight.w700, color: AppColors.fg1, height: 1)),
              const SizedBox(height: 4),
              Text('KG', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.fg4, letterSpacing: 2)),
            ],
          ),
        ),
        const SizedBox(height: 36),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 6,
            thumbColor: AppColors.lime,
            activeTrackColor: AppColors.lime,
            inactiveTrackColor: AppColors.bg3,
            overlayColor: AppColors.lime.withValues(alpha: 0.15),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
          ),
          child: Slider(
            value: _targetWeight,
            min: 40, max: 150,
            divisions: 110,
            onChanged: (v) => setState(() => _targetWeight = v),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('40 kg', style: GoogleFonts.inter(fontSize: 11, color: AppColors.fg4)),
              Text('150 kg', style: GoogleFonts.inter(fontSize: 11, color: AppColors.fg4)),
            ],
          ),
        ),
      ],
    );
  }
}
