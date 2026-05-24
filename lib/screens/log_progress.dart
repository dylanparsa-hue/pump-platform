import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class LogProgressScreen extends StatefulWidget {
  const LogProgressScreen({super.key});
  @override
  State<LogProgressScreen> createState() => _LogProgressScreenState();
}

class _LogProgressScreenState extends State<LogProgressScreen> {
  double _weight = 75.4;
  double _bodyFat = 18.5;
  String _energyLevel = 'High';
  String _notes = '';

  static const _energyLevels = ['Low', 'Medium', 'High', 'Elite'];

  static const _energyColors = {
    'Low':    AppColors.danger,
    'Medium': AppColors.warning,
    'High':   AppColors.success,
    'Elite':  AppColors.lime,
  };

  @override
  Widget build(BuildContext context) {
    final stats = context.read<UserStats>();

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: Column(
        children: [
          // ── Back header
          Container(
            height: 60 + MediaQuery.of(context).padding.top,
            padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top, left: 20, right: 20),
            color: AppColors.bg0,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => stats.navigateTo('progress'),
                  child: Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: const Icon(Icons.arrow_back, color: AppColors.fg2, size: 18),
                  ),
                ),
                const SizedBox(width: 12),
                Text('LOG PROGRESS', style: GoogleFonts.anton(fontSize: 18, color: AppColors.fg1, letterSpacing: 0.5)),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── Body weight card
                  _SectionCard(
                    title: 'BODY WEIGHT',
                    icon: Icons.monitor_weight_outlined,
                    iconColor: AppColors.blue,
                    child: Column(
                      children: [
                        Center(
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(text: _weight.toStringAsFixed(1),
                                  style: GoogleFonts.spaceGrotesk(fontSize: 52, fontWeight: FontWeight.w700, color: AppColors.fg1, height: 1)),
                                TextSpan(text: ' kg',
                                  style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.fg3)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SliderTheme(
                          data: SliderThemeData(
                            trackHeight: 6,
                            thumbColor: AppColors.blue,
                            activeTrackColor: AppColors.blue,
                            inactiveTrackColor: AppColors.bg3,
                            overlayColor: AppColors.blue.withValues(alpha: 0.15),
                            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                          ),
                          child: Slider(
                            value: _weight, min: 40, max: 150, divisions: 1100,
                            onChanged: (v) => setState(() => _weight = v),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('40 kg', style: GoogleFonts.inter(fontSize: 11, color: AppColors.fg4)),
                            Text('150 kg', style: GoogleFonts.inter(fontSize: 11, color: AppColors.fg4)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // ── Body fat card
                  _SectionCard(
                    title: 'BODY FAT %',
                    icon: Icons.percent,
                    iconColor: AppColors.lime,
                    child: Column(
                      children: [
                        Center(
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(text: _bodyFat.toStringAsFixed(1),
                                  style: GoogleFonts.spaceGrotesk(fontSize: 40, fontWeight: FontWeight.w700, color: AppColors.fg1, height: 1)),
                                TextSpan(text: '%',
                                  style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.fg3)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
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
                            value: _bodyFat, min: 5, max: 45, divisions: 400,
                            onChanged: (v) => setState(() => _bodyFat = v),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('5%', style: GoogleFonts.inter(fontSize: 11, color: AppColors.fg4)),
                            Text('45%', style: GoogleFonts.inter(fontSize: 11, color: AppColors.fg4)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // ── Energy level card
                  _SectionCard(
                    title: 'ENERGY LEVEL',
                    icon: Icons.bolt,
                    iconColor: AppColors.warning,
                    child: Row(
                      children: _energyLevels.map((level) {
                        final selected = _energyLevel == level;
                        final color = _energyColors[level] ?? AppColors.fg3;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _energyLevel = level),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: selected ? color.withValues(alpha: 0.15) : AppColors.bg3,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: selected ? color : AppColors.hairline),
                              ),
                              child: Text(level, textAlign: TextAlign.center,
                                style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700,
                                  color: selected ? color : AppColors.fg4, letterSpacing: 0.4)),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // ── Notes card
                  _SectionCard(
                    title: 'NOTES (OPTIONAL)',
                    icon: Icons.edit_note_outlined,
                    iconColor: AppColors.fg3,
                    child: TextField(
                      style: GoogleFonts.inter(fontSize: 14, color: AppColors.fg1),
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'How are you feeling today?',
                        hintStyle: GoogleFonts.inter(fontSize: 14, color: AppColors.fg4),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                      onChanged: (v) => _notes = v,
                    ),
                  ),
                  const SizedBox(height: 28),

                  GestureDetector(
                    onTap: () {
                      stats.showToast('Progress logged!');
                      stats.navigateTo('progress');
                    },
                    child: Container(
                      width: double.infinity, height: 54,
                      decoration: BoxDecoration(
                        color: AppColors.lime,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: AppColors.lime.withValues(alpha: 0.35), blurRadius: 20, offset: const Offset(0, 8))],
                      ),
                      child: Center(
                        child: Text('SAVE PROGRESS', style: GoogleFonts.inter(
                          fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF05070D), letterSpacing: 0.6)),
                      ),
                    ),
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

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Widget child;
  const _SectionCard({required this.title, required this.icon, required this.iconColor, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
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
              Container(
                width: 28, height: 28,
                decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: iconColor, size: 15),
              ),
              const SizedBox(width: 10),
              Text(title, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.fg4, letterSpacing: 1.2)),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
