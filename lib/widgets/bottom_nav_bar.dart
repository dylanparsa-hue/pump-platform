import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStats>();
    final bottom = MediaQuery.of(context).padding.bottom;
    // Total height: pill (62) + bottom padding + 14 gap below pill + 20 above
    final totalH = 96.0 + bottom;
    // Pill bottom offset from widget bottom
    const pillBottom = 14.0;
    // Center button sits centered vertically in the pill, lifted 10px above pill center
    final btnBottom = pillBottom + bottom + 5;

    return Positioned(
      left: 0, right: 0, bottom: 0,
      child: SizedBox(
        height: totalH,
        child: Stack(
          clipBehavior: Clip.none, // allow lime button to overflow upward
          children: [
            // ── Gradient fog behind nav ──────────────────────────────
            Positioned.fill(
              child: IgnorePointer(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0, 0.55],
                      colors: [Colors.transparent, AppColors.bg0],
                    ),
                  ),
                ),
              ),
            ),

            // ── Glass pill (4 tabs + empty center slot) ──────────────
            Positioned(
              left: 12, right: 12,
              bottom: pillBottom + bottom,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                  child: Container(
                    height: 62,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: Row(
                      children: [
                        _NavTab(id: 'home',     icon: Icons.home_outlined,           activeIcon: Icons.home,            label: 'Home',     stats: stats),
                        _NavTab(id: 'store',    icon: Icons.shopping_bag_outlined,    activeIcon: Icons.shopping_bag,    label: 'Store',    stats: stats),
                        // Empty slot for center button
                        const Expanded(child: SizedBox()),
                        _NavTab(id: 'meals',    icon: Icons.restaurant_menu_outlined, activeIcon: Icons.restaurant_menu, label: 'Meals',    stats: stats),
                        _NavTab(id: 'progress', icon: Icons.show_chart_outlined,      activeIcon: Icons.show_chart,      label: 'Progress', stats: stats),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // ── Lime center button (outside ClipRRect — never clipped) ──
            Positioned(
              bottom: btnBottom,
              left: 0, right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () => stats.openBottomSheet(),
                  child: Container(
                    width: 54, height: 54,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.limeBright, AppColors.lime],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.lime.withValues(alpha: 0.42),
                          blurRadius: 22,
                          offset: const Offset(0, 6),
                        ),
                        BoxShadow(
                          color: AppColors.lime.withValues(alpha: 0.12),
                          blurRadius: 0,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.add,
                        color: Color(0xFF05070D), size: 26),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavTab extends StatelessWidget {
  final String id;
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final UserStats stats;

  const _NavTab({
    required this.id,
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = stats.activeTab == id;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => stats.navigateTo('home', tab: id),
        child: SizedBox(
          height: 62,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Active indicator bar
              AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOutCubic,
                height: 3,
                width: isActive ? 20 : 0,
                margin: const EdgeInsets.only(bottom: 5),
                decoration: BoxDecoration(
                  color: AppColors.blueBright,
                  borderRadius: BorderRadius.circular(2),
                  boxShadow: isActive
                      ? [BoxShadow(
                          color: AppColors.blue.withValues(alpha: 0.6),
                          blurRadius: 6)]
                      : null,
                ),
              ),
              Icon(
                isActive ? activeIcon : icon,
                color: isActive ? AppColors.blueBright : AppColors.fg3,
                size: 20,
              ),
              const SizedBox(height: 3),
              Text(
                label.toUpperCase(),
                style: GoogleFonts.inter(
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.7,
                  color: isActive ? AppColors.blueBright : AppColors.fg3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
