
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_theme.dart';
import 'welcome_screen.dart';
import 'goal_screen.dart';
import 'stats_screen.dart';
import 'preference_screens.dart';
import 'plan_preview_screen.dart';
import 'paywall_screen.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const FuelTrackApp());
}

class FuelTrackApp extends StatefulWidget {
  const FuelTrackApp({super.key});

  @override
  State<FuelTrackApp> createState() => _FuelTrackAppState();
}

class _FuelTrackAppState extends State<FuelTrackApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FuelTrack',
      debugShowCheckedModeBanner: false,
      theme: FuelTrackTheme.lightTheme(),
      darkTheme: FuelTrackTheme.darkTheme(),
      themeMode: _themeMode,
      home: OnboardingFlow(
        onToggleTheme: _toggleTheme,
        themeMode: _themeMode,
      ),
    );
  }
}

class OnboardingFlow extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const OnboardingFlow({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _next() {
    if (_currentPage < 7) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _back() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.themeMode == ThemeMode.dark;

    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            onPageChanged: (i) => setState(() => _currentPage = i),
            children: [
              WelcomeScreen(onNext: _next),
              GoalScreen(onNext: _next, onBack: _back),
              StatsScreen(onNext: _next, onBack: _back),
              TrainingScreen(onNext: _next, onBack: _back),
              ExperienceScreen(onNext: _next, onBack: _back),
              DietScreen(onNext: _next, onBack: _back),
              PlanPreviewScreen(onNext: _next, onBack: _back),
              PaywallScreen(onBack: _back),
            ],
          ),

          // Dark mode toggle (top-right, only on welcome screen)
          if (_currentPage == 0)
            Positioned(
              top: MediaQuery.of(context).padding.top + 12,
              right: 16,
              child: GestureDetector(
                onTap: widget.onToggleTheme,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isDark
                        ? FuelTrackTheme.surfaceCard
                        : FuelTrackTheme.lightCard,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                      )
                    ],
                  ),
                  child: Icon(
                    isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    size: 18,
                    color: isDark
                        ? FuelTrackTheme.textSecondary
                        : FuelTrackTheme.lightTextSecondary,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
