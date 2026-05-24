import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback onContinue;
  const SplashScreen({super.key, required this.onContinue});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _fadeCtrl;
  late AnimationController _slideCtrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _slideCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero)
        .animate(CurvedAnimation(parent: _slideCtrl, curve: Curves.easeOutCubic));
    _fadeCtrl.forward();
    _slideCtrl.forward();
  }

  @override
  void dispose() { _fadeCtrl.dispose(); _slideCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final config = context.watch<AppConfig>();
    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Blue glow orb — top right
          Positioned(
            top: -100, right: -100,
            child: Container(
              width: 400, height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [AppColors.blue.withValues(alpha: 0.30), Colors.transparent]),
              ),
            ),
          ),
          // Lime glow orb — bottom left
          Positioned(
            bottom: -80, left: -80,
            child: Container(
              width: 320, height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [AppColors.lime.withValues(alpha: 0.12), Colors.transparent]),
              ),
            ),
          ),
          // Purple glow orb — center
          Positioned(
            top: MediaQuery.of(context).size.height * 0.3, left: -60,
            child: Container(
              width: 200, height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [AppColors.purple.withValues(alpha: 0.08), Colors.transparent]),
              ),
            ),
          ),

          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 48),

                    // Platform badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.auto_awesome, size: 11, color: AppColors.lime),
                          const SizedBox(width: 6),
                          Text('FITNESS PLATFORM', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700,
                            color: Colors.white70, letterSpacing: 1.6)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Logo mark
                    Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        color: AppColors.bg2,
                        border: Border.all(color: AppColors.lime.withValues(alpha: 0.5), width: 1.5),
                        boxShadow: [BoxShadow(color: AppColors.lime.withValues(alpha: 0.20), blurRadius: 32, spreadRadius: 0)],
                      ),
                      child: const Icon(Icons.bolt, size: 42, color: AppColors.lime),
                    ),
                    const SizedBox(height: 16),

                    Text(config.appName.toUpperCase(), style: GoogleFonts.anton(fontSize: 42, color: AppColors.fg1, letterSpacing: 2, height: 1)),
                    Text('PLATFORM ACTIVE', style: GoogleFonts.inter(fontSize: 11, color: AppColors.fg4, letterSpacing: 2, fontWeight: FontWeight.w600)),

                    const Spacer(),

                    SlideTransition(
                      position: _slideAnim,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ShaderMask(
                            shaderCallback: (r) => const LinearGradient(
                              colors: [AppColors.fg1, AppColors.fg2],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ).createShader(r),
                            child: Text(
                              'BUILT FOR\nTHE STRONG.',
                              style: GoogleFonts.anton(fontSize: 36, color: Colors.white, height: 0.95, letterSpacing: 1),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Premium coaching, nutrition tracking, and Pump Coin incentives — personalized for ${config.gymName}.',
                            style: GoogleFonts.inter(fontSize: 13, color: AppColors.fg3, height: 1.5),
                          ),
                          const SizedBox(height: 36),

                          GestureDetector(
                            onTap: widget.onContinue,
                            child: Container(
                              width: double.infinity, height: 56,
                              decoration: BoxDecoration(
                                color: AppColors.lime,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [BoxShadow(color: AppColors.lime.withValues(alpha: 0.40), blurRadius: 24, offset: const Offset(0, 10))],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('INITIALIZE PLATFORM', style: GoogleFonts.inter(
                                    fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF05070D), letterSpacing: 0.6)),
                                  const SizedBox(width: 10),
                                  const Icon(Icons.arrow_forward, size: 16, color: Color(0xFF05070D)),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
