import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class TrainerProfileScreen extends StatefulWidget {
  const TrainerProfileScreen({super.key});
  @override
  State<TrainerProfileScreen> createState() => _TrainerProfileScreenState();
}

class _TrainerProfileScreenState extends State<TrainerProfileScreen> {
  String? _selectedTime;

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStats>();
    final trainer = stats.selectedTrainer;

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: Column(
        children: [
          // ── Cinematic photo hero
          SizedBox(
            height: 300,
            child: Stack(
              fit: StackFit.expand,
              children: [
                NetImage(trainer.avatar, fit: BoxFit.cover),
                // Dark gradient overlay
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0, 0.3, 0.7, 1],
                      colors: [
                        Color(0x8C05070D), Colors.transparent,
                        Color(0x66050D0D), Color(0xFF05070D),
                      ],
                    ),
                  ),
                ),
                // Back button
                Positioned(
                  top: MediaQuery.of(context).padding.top + 12,
                  left: 20,
                  child: GestureDetector(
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
                ),
                // Trainer identity
                Positioned(
                  bottom: 20, left: 20, right: 20,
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
                        child: Text('CERTIFIED TRAINER', style: GoogleFonts.inter(
                          fontSize: 9, fontWeight: FontWeight.w700,
                          color: AppColors.lime, letterSpacing: 1.2)),
                      ),
                      const SizedBox(height: 8),
                      Text(trainer.name, style: GoogleFonts.anton(
                        fontSize: 30, color: Colors.white, letterSpacing: 0.5, height: 1)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(trainer.specialty, style: GoogleFonts.inter(
                            fontSize: 13, color: Colors.white70)),
                          const SizedBox(width: 12),
                          const Icon(Icons.star_rounded, color: AppColors.warning, size: 13),
                          const SizedBox(width: 3),
                          Text('${trainer.rating}', style: GoogleFonts.spaceGrotesk(
                            fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                          const SizedBox(width: 4),
                          Text('(${trainer.reviewsCount})', style: GoogleFonts.inter(
                            fontSize: 11, color: Colors.white54)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Stats row
                  Row(
                    children: [
                      _StatCard('${trainer.experienceYears}+', 'YRS EXP', AppColors.blue),
                      const SizedBox(width: 10),
                      _StatCard('\$${trainer.pricePerSessionUSD.toStringAsFixed(0)}', 'PER SESSION', AppColors.lime),
                      const SizedBox(width: 10),
                      _StatCard('${trainer.reviewsCount}', 'REVIEWS', AppColors.warning),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // ── About
                  _Label('ABOUT'),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: Text(trainer.bio, style: GoogleFonts.inter(
                      fontSize: 13, color: AppColors.fg2, height: 1.6)),
                  ),
                  const SizedBox(height: 20),

                  // ── Certifications
                  _Label('CERTIFICATIONS'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: trainer.certificates.map((c) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: AppColors.blue.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.blue.withValues(alpha: 0.25)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.verified_outlined, color: AppColors.blueBright, size: 12),
                          const SizedBox(width: 5),
                          Text(c, style: GoogleFonts.inter(
                            fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.fg1)),
                        ],
                      ),
                    )).toList(),
                  ),
                  const SizedBox(height: 20),

                  // ── Transformation
                  _Label('CLIENT TRANSFORMATION'),
                  const SizedBox(height: 8),
                  Container(
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.hairline2),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        NetImage(trainer.transformationPhoto, fit: BoxFit.cover),
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.transparent, Color(0xCC05070D)],
                              begin: Alignment.topCenter, end: Alignment.bottomCenter,
                              stops: [0.4, 1.0],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 14, left: 14,
                          child: Text('BEFORE / AFTER', style: GoogleFonts.inter(
                            fontSize: 10, fontWeight: FontWeight.w700,
                            color: Colors.white70, letterSpacing: 1.4)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Available slots
                  _Label('AVAILABLE SLOTS'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: trainer.availableTimes.map((t) {
                      final selected = _selectedTime == t;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedTime = t),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                          decoration: BoxDecoration(
                            color: selected
                              ? AppColors.blue.withValues(alpha: 0.15)
                              : AppColors.bg2,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: selected ? AppColors.blue : AppColors.hairline),
                            boxShadow: selected ? [BoxShadow(
                              color: AppColors.blue.withValues(alpha: 0.2), blurRadius: 12)] : null,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.access_time_outlined,
                                size: 12,
                                color: selected ? AppColors.blueBright : AppColors.fg4),
                              const SizedBox(width: 5),
                              Text(t, style: GoogleFonts.inter(
                                fontSize: 12, fontWeight: FontWeight.w600,
                                color: selected ? AppColors.blueBright : AppColors.fg2)),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),

                  // ── Book button
                  GestureDetector(
                    onTap: _selectedTime != null ? () {
                      stats.showToast('Session booked with ${trainer.name}!');
                      stats.navigateTo('home');
                    } : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        color: _selectedTime != null ? AppColors.lime : AppColors.bg3,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: _selectedTime != null ? [BoxShadow(
                          color: AppColors.lime.withValues(alpha: 0.35),
                          blurRadius: 20, offset: const Offset(0, 8))] : null,
                        border: _selectedTime != null
                          ? null
                          : Border.all(color: AppColors.hairline2),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.calendar_month_outlined,
                            size: 18,
                            color: _selectedTime != null
                              ? const Color(0xFF05070D) : AppColors.fg4),
                          const SizedBox(width: 8),
                          Text(
                            _selectedTime != null
                              ? 'BOOK $_selectedTime'
                              : 'SELECT A TIME SLOT',
                            style: GoogleFonts.inter(
                              fontSize: 15, fontWeight: FontWeight.w700,
                              color: _selectedTime != null
                                ? const Color(0xFF05070D) : AppColors.fg4,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ],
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

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);
  @override
  Widget build(BuildContext context) => Text(text, style: GoogleFonts.inter(
    fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.fg3, letterSpacing: 1.4));
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _StatCard(this.value, this.label, this.color);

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
        Text(value, style: GoogleFonts.spaceGrotesk(
          fontSize: 18, fontWeight: FontWeight.w700, color: color)),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.inter(
          fontSize: 8, fontWeight: FontWeight.w700,
          color: AppColors.fg4, letterSpacing: 1)),
      ]),
    ),
  );
}
