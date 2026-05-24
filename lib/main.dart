import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_config.dart';
import 'theme/app_theme.dart';
import 'widgets/phone_frame.dart';
import 'widgets/bottom_nav_bar.dart';
import 'widgets/bottom_action_sheet.dart';
import 'widgets/common_widgets.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_dashboard.dart';
import 'screens/workout_overview.dart';
import 'screens/active_workout.dart';
import 'screens/workout_completed.dart';
import 'screens/nutrition_dashboard.dart';
import 'screens/add_food.dart';
import 'screens/recipe_details.dart';
import 'screens/store_dashboard.dart';
import 'screens/product_details.dart';
import 'screens/rewards_wallet.dart';
import 'screens/qr_code.dart';
import 'screens/progress_dashboard.dart';
import 'screens/log_progress.dart';
import 'screens/trainer_profile.dart';
import 'screens/profile_settings.dart';
import 'screens/challenges.dart';
import 'screens/scanner_overlay.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppConfig()),
        ChangeNotifierProvider(create: (_) => UserStats()),
      ],
      child: const PumpPlatformApp(),
    ),
  );
}

class PumpPlatformApp extends StatelessWidget {
  const PumpPlatformApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pump Platform',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      darkTheme: buildAppTheme(), // always light — ignore system dark mode
      themeMode: ThemeMode.light,
      routes: {
        '/home': (_) => const AppShell(),
        '/login': (_) => const LoginScreen(),
        '/signup': (_) => const SignupScreen(),
      },
      home: const AppShell(),
    );
  }
}

class _AuthGate extends StatefulWidget {
  const _AuthGate();

  @override
  State<_AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<_AuthGate> {
  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final loggedIn = await AuthService.isLoggedIn();
    if (!mounted) return;
    if (loggedIn) {
      Navigator.of(context).pushReplacementNamed('/home');
    } else {
      Navigator.of(context).pushReplacementNamed('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.bg,
      body: Center(child: CircularProgressIndicator()),
    );
  }
}

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;

    if (isDesktop) {
      return Scaffold(
        backgroundColor: const Color(0xFFE8EDF5),
        body: Stack(
          fit: StackFit.expand,
          children: [
            // Subtle ambient glow on desktop chrome
            Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 1.4,
                  colors: [Color(0x181F7BFF), Colors.transparent],
                ),
              ),
            ),
            Center(
              child: PhoneFrame(child: const _AppContent()),
            ),
          ],
        ),
      );
    }

    return const _AppContent();
  }
}

// ── Screen routing ──────────────────────────────────────────────────────────

class _AppContent extends StatelessWidget {
  const _AppContent();

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStats>();
    final screenId = stats.activeScreenId ?? 'splash';

    // Full-screen — no nav bar
    const noNavScreens = {
      'splash', 'onboarding', 'active-workout', 'workout-completed', 'scanner', 'rest-timer-sim',
    };

    final showNav = screenId == 'home' && !noNavScreens.contains(screenId);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Ambient gradient background — gives BackdropFilter blur something to work with
          Consumer<AppConfig>(
            builder: (_, config, __) => Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.5, -1.1),
                  radius: 1.4,
                  colors: [
                    config.primaryColor.withValues(alpha: 0.09),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Animated screen switcher
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 280),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.04),
                  end: Offset.zero,
                ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
                child: child,
              ),
            ),
            child: KeyedSubtree(
              key: ValueKey(screenId == 'home' ? 'home-${stats.activeTab}' : screenId),
              child: _buildScreen(screenId, stats),
            ),
          ),

          // Bottom nav (Positioned overlay inside Stack — must NOT be bottomNavigationBar)
          if (showNav) const BottomNavBar(),

          // Toast overlay
          if (stats.toastMessage != null)
            Positioned(
              top: 60, left: 16, right: 16,
              child: _Toast(message: stats.toastMessage!),
            ),

          // Bottom action sheet overlay
          if (stats.showBottomSheet)
            Positioned.fill(child: const BottomActionSheet()),
        ],
      ),
      bottomNavigationBar: null,
    );
  }

  Widget _buildScreen(String screenId, UserStats stats) {
    // "home" is a tab container — sub-tab determines content
    if (screenId == 'home') {
      return _HomeTabView(activeTab: stats.activeTab);
    }

    switch (screenId) {
      case 'splash':
        return SplashScreen(onContinue: () => stats.navigateTo('onboarding'));
      case 'onboarding':
        return const OnboardingScreen();
      case 'workout-overview':
        return const WorkoutOverviewScreen();
      case 'active-workout':
        return const ActiveWorkoutScreen();
      case 'workout-completed':
        return const WorkoutCompletedScreen();
      case 'add-food':
        return const AddFoodScreen();
      case 'recipe-details':
        return const RecipeDetailsScreen();
      case 'product-details':
        return const ProductDetailsScreen();
      case 'coins-wallet':
        return const RewardsWalletScreen();
      case 'qr-code':
        return const QrCodeScreen();
      case 'log-progress':
        return const LogProgressScreen();
      case 'trainer-profile':
        return const TrainerProfileScreen();
      case 'profile':
        return const ProfileSettingsScreen();
      case 'challenges':
        return const ChallengesScreen();
      case 'scanner':
        return const ScannerOverlayScreen();
      case 'rest-timer-sim':
        return const _RestTimerSim();
      default:
        return const HomeDashboard();
    }
  }
}

// ── Home tab container ───────────────────────────────────────────────────────

class _HomeTabView extends StatelessWidget {
  final String activeTab;
  const _HomeTabView({required this.activeTab});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 240),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
        child: KeyedSubtree(
          key: ValueKey(activeTab),
          child: _tabContent(activeTab),
        ),
      ),
    );
  }

  Widget _tabContent(String tab) {
    switch (tab) {
      case 'store': return const StoreDashboard();
      case 'meals': return const NutritionDashboard();
      case 'progress': return const ProgressDashboard();
      case 'challenges': return const ChallengesScreen();
      default: return const HomeDashboard();
    }
  }
}

// ── Toast ────────────────────────────────────────────────────────────────────

class _Toast extends StatefulWidget {
  final String message;
  const _Toast({required this.message});
  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, -0.5), end: Offset.zero).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic),
    );
    _ctrl.forward();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final config = context.read<AppConfig>();
    return SlideTransition(
      position: _slide,
      child: FadeTransition(
        opacity: _fade,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.blue.withValues(alpha: 0.20)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.10), blurRadius: 20, offset: const Offset(0, 4)),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8, height: 8,
                    decoration: BoxDecoration(
                      color: AppColors.blue,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: AppColors.blue.withValues(alpha: 0.4), blurRadius: 6)],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      widget.message,
                      style: AppTypography.mono(10, color: AppColors.fg1, weight: FontWeight.w600),
                      maxLines: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Rest timer sim (inline bypass screen) ────────────────────────────────────

class _RestTimerSim extends StatelessWidget {
  const _RestTimerSim();

  @override
  Widget build(BuildContext context) {
    final config = context.watch<AppConfig>();
    final stats = context.read<UserStats>();

    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.95),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.neonLime.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.neonLime.withValues(alpha: 0.2)),
                    ),
                    child: Text('REST PERIOD SAMPLE', style: AppTypography.mono(8, color: AppColors.neonLime, weight: FontWeight.w700)),
                  ),
                  GestureDetector(
                    onTap: () => stats.navigateTo('active-workout'),
                    child: const Icon(Icons.close, color: AppColors.zinc400, size: 20),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                width: 128, height: 128,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.neonLime, width: 4),
                ),
                child: Center(child: Text('00:41', style: AppTypography.numbers(28, color: Colors.white))),
              ),
              const SizedBox(height: 24),
              Text('Rest Interval Engaged', style: AppTypography.display(18, color: Colors.white)),
              const SizedBox(height: 8),
              Text('Sustain standard deep breathing patterns.', style: AppTypography.body(12, color: AppColors.zinc400), textAlign: TextAlign.center),
              const Spacer(),
              GradientButton(
                label: 'Return to Circuit',
                onTap: () => stats.navigateTo('active-workout'),
                startColor: config.accentColor,
                endColor: config.primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
