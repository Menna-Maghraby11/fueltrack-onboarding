import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'shared_widgets.dart';

class GoalScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const GoalScreen({super.key, required this.onNext, required this.onBack});

  @override
  State<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends State<GoalScreen> {
  int _selected = -1;

  final _goals = [
    {
      'title': 'Lose Fat',
      'subtitle': 'Burn calories, get lean, feel lighter',
      'icon': Icons.local_fire_department_rounded,
      'color': const Color(0xFFFF6B35),
    },
    {
      'title': 'Build Muscle',
      'subtitle': 'Get stronger, add size, push harder',
      'icon': Icons.fitness_center_rounded,
      'color': FuelTrackTheme.primary,
    },
    {
      'title': 'Stay Active',
      'subtitle': 'Move daily, stay healthy, feel great',
      'icon': Icons.directions_run_rounded,
      'color': const Color(0xFF4CC9F0),
    },
    {
      'title': 'Improve Performance',
      'subtitle': 'Train for sport, speed, and endurance',
      'icon': Icons.bolt_rounded,
      'color': FuelTrackTheme.gold,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              OnboardingHeader(
                currentStep: 1,
                totalSteps: 6,
                onBack: widget.onBack,
              ),
              const SizedBox(height: 36),

              FadeSlideIn(
                child: Text(
                  "What's your\nmain goal?",
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ),
              const SizedBox(height: 8),
              FadeSlideIn(
                delay: const Duration(milliseconds: 100),
                child: Text(
                  'We\'ll build your plan around this.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              const SizedBox(height: 32),

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _goals.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, i) {
                  final g = _goals[i];
                  return FadeSlideIn(
                    delay: Duration(milliseconds: 150 + i * 80),
                    child: SelectionCard(
                      title: g['title'] as String,
                      subtitle: g['subtitle'] as String,
                      icon: g['icon'] as IconData,
                      selected: _selected == i,
                      accentColor: g['color'] as Color,
                      onTap: () => setState(() => _selected = i),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),
              FadeSlideIn(
                delay: const Duration(milliseconds: 550),
                child: AnimatedOpacity(
                  opacity: _selected >= 0 ? 1.0 : 0.45,
                  duration: const Duration(milliseconds: 300),
                  child: FuelButton(
                    label: 'Continue',
                    onTap: _selected >= 0 ? widget.onNext : () {},
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
