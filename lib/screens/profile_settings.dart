import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final config = context.watch<AppConfig>();
    final stats = context.watch<UserStats>();

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),

                // ── Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Your account', style: GoogleFonts.inter(fontSize: 12, color: AppColors.fg3)),
                            Text('PROFILE', style: GoogleFonts.anton(fontSize: 30, color: AppColors.fg1, letterSpacing: 1)),
                          ],
                        ),
                      ),
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(color: AppColors.bg2, shape: BoxShape.circle, border: Border.all(color: AppColors.hairline)),
                        child: const Icon(Icons.settings_outlined, color: AppColors.fg2, size: 18),
                      ),
                    ],
                  ),
                ),

                // ── Profile hero card
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.bg2, AppColors.bg1],
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.hairline2),
                    boxShadow: const [BoxShadow(color: Color(0x59000000), blurRadius: 16, offset: Offset(0, 4))],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 68, height: 68,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(colors: [AppColors.blueDeep, AppColors.blue], begin: Alignment.topLeft, end: Alignment.bottomRight),
                          border: Border.all(color: AppColors.hairline2, width: 2),
                        ),
                        child: const Icon(Icons.person, color: Colors.white, size: 34),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Alex Johnson', style: GoogleFonts.anton(fontSize: 20, color: AppColors.fg1, letterSpacing: 0.3)),
                            Text('alex@pumpfitness.com', style: GoogleFonts.inter(fontSize: 12, color: AppColors.fg3)),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.blue.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: AppColors.blue.withValues(alpha: 0.3)),
                                  ),
                                  child: Text('MEMBER PRO', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.blueBright, letterSpacing: 0.8)),
                                ),
                                const SizedBox(width: 8),
                                const Icon(Icons.monetization_on_outlined, size: 12, color: AppColors.warning),
                                const SizedBox(width: 4),
                                Text('${stats.coins}', style: GoogleFonts.spaceGrotesk(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.warning)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.edit_outlined, color: AppColors.fg4, size: 18),
                    ],
                  ),
                ),

                // ── Goal card
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.bg2,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.hairline),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(color: AppColors.blue.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.flag_outlined, color: AppColors.blueBright, size: 18),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('CURRENT GOAL', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.fg4, letterSpacing: 1.2)),
                            const SizedBox(height: 2),
                            Text(stats.goal, style: GoogleFonts.inter(fontSize: 13, color: AppColors.fg1), maxLines: 2, overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                      const Icon(Icons.edit_outlined, color: AppColors.fg4, size: 16),
                    ],
                  ),
                ),

                // ── Stats row
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  child: Row(
                    children: [
                      _StatCard(value: '${stats.completedWorkouts}', label: 'Workouts', color: AppColors.blue),
                      const SizedBox(width: 10),
                      _StatCard(value: '${stats.streak}', label: 'Day Streak', color: AppColors.warning),
                      const SizedBox(width: 10),
                      _StatCard(value: '${stats.coins}', label: 'Coins', color: AppColors.lime),
                    ],
                  ),
                ),

                // ── Menu sections
                _MenuSection(title: 'Account', items: [
                  _MenuItem(Icons.person_outline, 'Personal Info', AppColors.blue, () {}),
                  _MenuItem(Icons.notifications_outlined, 'Notifications', AppColors.purple, () {}),
                  _MenuItem(Icons.lock_outline, 'Privacy & Security', AppColors.success, () {}),
                ]),
                const SizedBox(height: 12),

                _MenuSection(title: 'Fitness', items: [
                  _MenuItem(Icons.fitness_center, 'My Workouts', AppColors.blue, () => stats.navigateTo('workout-overview')),
                  _MenuItem(Icons.restaurant_menu_outlined, 'Nutrition Goals', AppColors.lime, () => stats.navigateTo('nutrition')),
                  _MenuItem(Icons.show_chart, 'Progress', AppColors.purple, () => stats.navigateTo('progress')),
                ]),
                const SizedBox(height: 12),

                _MenuSection(title: 'Community', items: [
                  _MenuItem(Icons.emoji_events_outlined, 'Challenges', AppColors.warning, () => stats.navigateTo('challenges')),
                  _MenuItem(Icons.people_outline, 'Trainers', AppColors.blue, () => stats.navigateTo('trainer-profile')),
                  _MenuItem(Icons.shopping_bag_outlined, 'Store', AppColors.lime, () => stats.navigateTo('store')),
                ]),
                const SizedBox(height: 12),

                _MenuSection(title: 'Support', items: [
                  _MenuItem(Icons.help_outline, 'Help & FAQ', AppColors.fg3, () {}),
                  _MenuItem(Icons.feedback_outlined, 'Send Feedback', AppColors.fg3, () {}),
                  _MenuItem(Icons.info_outline, 'About ${config.appName}', AppColors.fg3, () {}),
                ]),
                const SizedBox(height: 16),

                // ── Danger zone
                GestureDetector(
                  onTap: () => stats.reset(),
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.danger.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.danger.withValues(alpha: 0.25)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.restart_alt, color: AppColors.danger, size: 18),
                        const SizedBox(width: 12),
                        Text('Reset App Data', style: GoogleFonts.inter(fontSize: 14, color: AppColors.danger)),
                        const Spacer(),
                        const Icon(Icons.chevron_right, color: AppColors.danger, size: 18),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 120),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _StatCard({required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: AppColors.bg2,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.hairline),
        ),
        child: Column(
          children: [
            Text(value, style: GoogleFonts.spaceGrotesk(fontSize: 22, fontWeight: FontWeight.w700, color: color)),
            const SizedBox(height: 2),
            Text(label, style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w600, color: AppColors.fg4, letterSpacing: 0.6)),
          ],
        ),
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final Color iconColor;
  final VoidCallback onTap;
  const _MenuItem(this.icon, this.label, this.iconColor, this.onTap);
}

class _MenuSection extends StatelessWidget {
  final String title;
  final List<_MenuItem> items;
  const _MenuSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Text(title.toUpperCase(), style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.fg4, letterSpacing: 1.2)),
          ),
          ...items.asMap().entries.map((entry) {
            final i = entry.key;
            final item = entry.value;
            return Column(
              children: [
                if (i > 0) Divider(height: 1, indent: 16, endIndent: 16, color: AppColors.hairline),
                InkWell(
                  onTap: item.onTap,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      children: [
                        Container(
                          width: 32, height: 32,
                          decoration: BoxDecoration(
                            color: item.iconColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Icon(item.icon, color: item.iconColor, size: 16),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Text(item.label, style: GoogleFonts.inter(fontSize: 14, color: AppColors.fg1))),
                        const Icon(Icons.chevron_right, color: AppColors.fg4, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
