import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // ── Backgrounds (light)
  static const bg0      = Color(0xFFF5F7FC); // off-white app surface
  static const bg1      = Color(0xFFEBF0F8); // canvas / recessed
  static const bg2      = Color(0xFFFFFFFF); // white card
  static const bg3      = Color(0xFFEFF3FA); // segmented / hover
  static const bg4      = Color(0xFFE4EBF5); // border-ish / pressed
  static const bg       = bg0;
  static const bgCard   = bg2;
  static const bgCanvas = bg1;
  static const bgCardAlt = bg1;

  // ── Lines / borders (light — subtle dark)
  static const line      = Color(0xFFD1D9E8);
  static const hairline  = Color(0x14000000); // rgba(0,0,0,0.08)
  static const hairline2 = Color(0x1F000000); // rgba(0,0,0,0.12)
  static const border      = hairline;
  static const borderLight = hairline2;

  // ── Primary: electric blue (vivid on white)
  static const blue       = Color(0xFF1F7BFF);
  static const blueBright = Color(0xFF4E91FF);
  static const blueDeep   = Color(0xFF0F5ECC);
  static const primary    = blue;

  // ── Accent: neon lime (kept — used in rings, gradients, lime buttons)
  static const lime       = Color(0xFFD4FF3A);
  static const limeBright = Color(0xFFE5FF66);
  static const limeDeep   = Color(0xFFB8E020);
  static const accent     = lime;

  // ── Semantic
  static const success = Color(0xFF22C55E);
  static const warning = Color(0xFFF59E0B);
  static const danger  = Color(0xFFEF4444);
  static const purple  = Color(0xFFA855F7);
  static const magenta = Color(0xFFE879F9);
  static const cyan    = Color(0xFF06B6D4);
  static const violet  = Color(0xFF7C3AED);

  // ── Text (dark on light)
  static const fg1 = Color(0xFF0B1220); // near-black
  static const fg2 = Color(0xFF1E2D4A); // dark secondary
  static const fg3 = Color(0xFF667085); // medium gray
  static const fg4 = Color(0xFF94A3B8); // muted / hint
  static const textSecondary = fg3;
  static const white = Colors.white;

  // ── Glow helpers
  static const blueGlow = Color(0x401F7BFF);
  static const limeGlow = Color(0x40D4FF3A);

  // ── Legacy compat (zinc scale → light design tokens)
  static const electricBlue = blue;
  static const neonLime     = lime;
  static const zinc300      = fg2;
  static const zinc400      = fg3;
  static const zinc500      = fg4;
  static const zinc600      = Color(0xFF94A3B8);
  static const zinc700      = bg3;
  static const zinc800      = bg1;
  static const zinc900      = bg0;
  static const yellow       = warning;
  static const orange       = warning;
  static const green        = success;
  static const red          = danger;
}

class AppTypography {
  static TextStyle display(double size, {Color color = AppColors.fg1, FontWeight weight = FontWeight.w400}) {
    return GoogleFonts.anton(fontSize: size, color: color, letterSpacing: size * 0.02, height: 0.95);
  }

  static TextStyle body(double size, {Color color = AppColors.fg1, FontWeight weight = FontWeight.w400}) {
    return GoogleFonts.inter(fontSize: size, color: color, fontWeight: weight);
  }

  static TextStyle numbers(double size, {Color color = AppColors.fg1, FontWeight weight = FontWeight.w700}) {
    return GoogleFonts.spaceGrotesk(fontSize: size, color: color, fontWeight: weight, letterSpacing: -0.5);
  }

  static TextStyle mono(double size, {Color color = AppColors.fg2, FontWeight weight = FontWeight.w500}) {
    return GoogleFonts.spaceMono(fontSize: size, color: color, fontWeight: weight, letterSpacing: 0.5);
  }

  static TextStyle label(double size, {Color color = AppColors.fg3, FontWeight weight = FontWeight.w600}) {
    return GoogleFonts.inter(fontSize: size, color: color, fontWeight: weight, letterSpacing: size * 0.12);
  }
}

ThemeData buildAppTheme() {
  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.bg0,
    colorScheme: const ColorScheme.light(
      primary: AppColors.blue,
      secondary: AppColors.lime,
      surface: AppColors.bg2,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme).apply(
      bodyColor: AppColors.fg1,
      displayColor: AppColors.fg1,
    ),
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
  );
}
