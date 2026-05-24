import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});
  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel> {
  final _gymNameCtrl = TextEditingController(text: 'Pump Fitness');
  final _coinNameCtrl = TextEditingController(text: 'Pump Coins');
  bool _disposed = false;

  final _presets = const [
    _Preset('Electric Blue (Default)', Color(0xFF0066FF), Color(0xFFD9FF00)),
    _Preset('Cyber Coral Glow', Color(0xFFFF3E3E), Color(0xFF00F0FF)),
    _Preset('Matrix Athletic Green', Color(0xFF22C55E), Color(0xFFBEF264)),
    _Preset('VIP Amber Sunset', Color(0xFFEAB308), Color(0xFFF43F5E)),
  ];

  final _screens = [
    _Section('Onboarding & Dashboard', [
      _Jump('1. Splash Welcome', 'splash'),
      _Jump('2. Onboarding Goal', 'onboarding'),
      _Jump('3. Home Feed', 'home', tab: 'home'),
    ]),
    _Section('Workout & Sessions', [
      _Jump('4. Overview Circuit', 'workout-overview'),
      _Jump('5. Active Squatting', 'active-workout'),
      _Jump('7. Rest Timer Module', 'rest-timer-sim'),
      _Jump('8. Completion Conf.', 'workout-completed'),
    ]),
    _Section('Diet & Nutrition Tracker', [
      _Jump('10. Macro Journal', 'home', tab: 'meals'),
      _Jump('11. Add Food Manually', 'add-food'),
      _Jump('12. Salmon Recipe', 'recipe-details'),
    ]),
    _Section('Perks Shop & Rewards', [
      _Jump('13. Store Shop Feed', 'home', tab: 'store'),
      _Jump('14. Product Isolates', 'product-details'),
      _Jump('15. Vault Wallet', 'coins-wallet'),
      _Jump('16. Redeemed QR', 'qr-code'),
    ]),
    _Section('Progress & Coach Profiles', [
      _Jump('18. Charts Analysis', 'home', tab: 'progress'),
      _Jump('9. Progress Snapshots', 'log-progress'),
      _Jump('17. Streak Challenges', 'home', tab: 'challenges'),
      _Jump('19. PT Booking', 'trainer-profile'),
      _Jump('20. Settings Menu', 'profile'),
    ]),
  ];

  @override
  void dispose() {
    _disposed = true;
    _gymNameCtrl.dispose();
    _coinNameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final config = context.watch<AppConfig>();
    final stats = context.watch<UserStats>();

    return Container(
      width: 340,
      decoration: const BoxDecoration(
        color: AppColors.bgCanvas,
        border: Border(right: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 16),
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: const LinearGradient(colors: [Color(0xFF1D4ED8), Color(0xFF4338CA)]),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                      ),
                      child: const Center(child: Icon(Icons.auto_awesome, color: Color(0xFFD9FF00), size: 18)),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('GYM EXECUTIVE PANEL', style: AppTypography.mono(8, color: config.accentColor, weight: FontWeight.w700)),
                        Text('PUMP WHITE-LABEL', style: AppTypography.display(15, color: Colors.white)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'Design a fully responsive custom fitness workspace in minutes. Toggle parameters to instantly alter colors, coin currencies, and metadata.',
                  style: AppTypography.body(11, color: AppColors.zinc400),
                ),
              ],
            ),
          ),

          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section 1: Brand Identity
                  Text('1. BRAND IDENTITY PARAMETERS', style: AppTypography.mono(9, color: AppColors.zinc400, weight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  _inputField('Gym Club Name', _gymNameCtrl, 'e.g. Iron Paradise'),
                  const SizedBox(height: 8),
                  _inputField('Token Reward Name', _coinNameCtrl, 'e.g. FitCoins'),
                  const SizedBox(height: 14),

                  // Section 2: Theme presets
                  Text('2. ONE-TOUCH THEME PROFILES', style: AppTypography.mono(9, color: AppColors.zinc400, weight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 2.2,
                    children: _presets.map((p) {
                      final active = config.primaryColor.value == p.primary.value;
                      return GestureDetector(
                        onTap: () {
                          config.update(primaryColor: p.primary, accentColor: p.accent);
                          _gymNameCtrl.text = config.gymName;
                          stats.showToast('Applied: ${p.label}');
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.bgCardAlt,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: active ? p.primary : const Color(0x0FFFFFFF), width: active ? 1.5 : 1),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(p.label, style: AppTypography.body(9, color: active ? Colors.white : AppColors.zinc400), maxLines: 1, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Container(width: 12, height: 12, decoration: BoxDecoration(color: p.primary, shape: BoxShape.circle)),
                                  const SizedBox(width: 4),
                                  Container(width: 12, height: 12, decoration: BoxDecoration(color: p.accent, shape: BoxShape.circle)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 8),
                  GradientButton(
                    label: 'Apply Brand Config',
                    height: 40,
                    onTap: () {
                      config.update(
                        gymName: _gymNameCtrl.text.trim().isEmpty ? config.gymName : _gymNameCtrl.text.trim(),
                        appName: _gymNameCtrl.text.trim().isEmpty ? config.gymName : _gymNameCtrl.text.trim(),
                        coinName: _coinNameCtrl.text.trim().isEmpty ? config.coinName : _coinNameCtrl.text.trim(),
                      );
                      stats.showToast('Brand config applied!');
                    },
                    startColor: config.accentColor,
                    endColor: config.primaryColor,
                  ),
                  const SizedBox(height: 16),

                  // Section 3: Screen jumper
                  Text('3. 20-SCREEN INTERACTIVE JUMPER', style: AppTypography.mono(9, color: AppColors.zinc500, weight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text('Click any element to fast-forward the simulator instantly:', style: AppTypography.body(10, color: AppColors.zinc500)),
                  const SizedBox(height: 8),
                  Container(
                    height: 260,
                    decoration: BoxDecoration(
                      color: AppColors.bgCardAlt,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: _screens.map((sec) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6, top: 4),
                              child: Text(sec.title.toUpperCase(), style: AppTypography.mono(7.5, color: AppColors.zinc600, weight: FontWeight.w700)),
                            ),
                            GridView.count(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              crossAxisCount: 2,
                              crossAxisSpacing: 6,
                              mainAxisSpacing: 6,
                              childAspectRatio: 3.0,
                              children: sec.jumps.map((j) => GestureDetector(
                                onTap: () {
                                  if (j.tab != null) {
                                    stats.navigateTo(j.screenId, tab: j.tab);
                                  } else {
                                    stats.navigateTo(j.screenId);
                                  }
                                  stats.showToast('Jumped to: ${j.label}');
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.03),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(j.label, style: AppTypography.mono(8, color: AppColors.zinc400), maxLines: 1, overflow: TextOverflow.ellipsis),
                                ),
                              )).toList(),
                            ),
                            const SizedBox(height: 8),
                          ],
                        )).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Section 4: Live database simulation
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.bgCardAlt,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('4. LIVE DATABASE SIMULATION TOOLS', style: AppTypography.mono(8, color: AppColors.zinc400, weight: FontWeight.w700)),
                        const SizedBox(height: 10),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          childAspectRatio: 3.2,
                          children: [
                            _dbButton('+500 Coins', AppColors.yellow, () {
                              stats.addCoins(500);
                              stats.showToast('Manually credited +500 ${config.coinName}!');
                            }),
                            _dbButton('Increment Streak', AppColors.orange, () {
                              stats.incrementStreak();
                              stats.showToast('Streak bumped to Day ${stats.streak}!');
                            }),
                            _dbButton('+250ml Hydrate', config.primaryColor, () {
                              stats.addWater(250);
                              stats.showToast('Simulated 250ml hydration!');
                            }),
                            _dbButton('Reset Database', AppColors.red, () {
                              stats.reset();
                              stats.showToast('Demo dataset reset!');
                            }),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Footer
                  Text('© 2026 ${config.gymName} Platform Co.', style: AppTypography.mono(9, color: AppColors.zinc500)),
                  Text('Built in full-stack luxury mode. Safe local caching.', style: AppTypography.mono(9, color: AppColors.zinc700)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField(String label, TextEditingController ctrl, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: AppTypography.mono(8, color: AppColors.zinc500, weight: FontWeight.w700)),
        const SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            color: AppColors.bgCardAlt,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: ctrl,
            style: AppTypography.body(12, color: Colors.white),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: AppTypography.body(12, color: AppColors.zinc700),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
          ),
        ),
      ],
    );
  }

  Widget _dbButton(String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Center(
          child: Text(label, style: AppTypography.mono(8.5, color: color, weight: FontWeight.w700), textAlign: TextAlign.center),
        ),
      ),
    );
  }
}

class _Preset {
  final String label;
  final Color primary;
  final Color accent;
  const _Preset(this.label, this.primary, this.accent);
}

class _Jump {
  final String label;
  final String screenId;
  final String? tab;
  const _Jump(this.label, this.screenId, {this.tab});
}

class _Section {
  final String title;
  final List<_Jump> jumps;
  const _Section(this.title, this.jumps);
}
