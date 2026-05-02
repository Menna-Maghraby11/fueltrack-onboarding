import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_theme.dart';
import 'shared_widgets.dart';

// ── Screen 4: Training Preference ────────────────────────────────────────────
class TrainingScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const TrainingScreen({super.key, required this.onNext, required this.onBack});

  @override
  State<TrainingScreen> createState() => _TrainingScreenState();
}

class _TrainingScreenState extends State<TrainingScreen> {
  int _selected = -1;

  final _options = [
    {
      'title': 'Gym',
      'subtitle': 'Full equipment: barbells, machines, cables',
      'icon': Icons.fitness_center_rounded,
      'color': FuelTrackTheme.primary,
    },
    {
      'title': 'Home',
      'subtitle': 'Bodyweight and minimal equipment',
      'icon': Icons.home_rounded,
      'color': const Color(0xFF4CC9F0),
    },
    {
      'title': 'Both',
      'subtitle': 'Adaptable plans for any environment',
      'icon': Icons.swap_horiz_rounded,
      'color': const Color(0xFF56CFE1),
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
              OnboardingHeader(currentStep: 3, totalSteps: 6, onBack: widget.onBack),
              const SizedBox(height: 36),
              FadeSlideIn(child: Text('Where do you\ntrain?', style: Theme.of(context).textTheme.displayMedium)),
              const SizedBox(height: 8),
              FadeSlideIn(
                delay: const Duration(milliseconds: 100),
                child: Text('We\'ll tailor your plan to your setup.', style: Theme.of(context).textTheme.bodyLarge),
              ),
              const SizedBox(height: 32),
              ...List.generate(_options.length, (i) {
                final o = _options[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: FadeSlideIn(
                    delay: Duration(milliseconds: 150 + i * 80),
                    child: SelectionCard(
                      title: o['title'] as String,
                      subtitle: o['subtitle'] as String,
                      icon: o['icon'] as IconData,
                      selected: _selected == i,
                      accentColor: o['color'] as Color,
                      onTap: () => setState(() => _selected = i),
                    ),
                  ),
                );
              }),
              AnimatedOpacity(
                opacity: _selected >= 0 ? 1.0 : 0.45,
                duration: const Duration(milliseconds: 300),
                child: FuelButton(
                  label: 'Continue',
                  onTap: _selected >= 0 ? widget.onNext : () {},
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

// ── Screen 5: Experience Level ────────────────────────────────────────────────
class ExperienceScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const ExperienceScreen({super.key, required this.onNext, required this.onBack});

  @override
  State<ExperienceScreen> createState() => _ExperienceScreenState();
}

class _ExperienceScreenState extends State<ExperienceScreen> {
  int _selected = -1;

  final _levels = [
    {
      'title': 'Beginner',
      'subtitle': 'Less than 1 year training, learning the basics',
      'icon': Icons.emoji_events_outlined,
      'color': const Color(0xFF56CFE1),
    },
    {
      'title': 'Intermediate',
      'subtitle': '1–3 years, comfortable with most movements',
      'icon': Icons.emoji_events_rounded,
      'color': FuelTrackTheme.primary,
    },
    {
      'title': 'Advanced',
      'subtitle': '3+ years, optimizing every variable',
      'icon': Icons.military_tech_rounded,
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
              OnboardingHeader(currentStep: 4, totalSteps: 6, onBack: widget.onBack),
              const SizedBox(height: 36),
              FadeSlideIn(child: Text('Your experience\nlevel?', style: Theme.of(context).textTheme.displayMedium)),
              const SizedBox(height: 8),
              FadeSlideIn(
                delay: const Duration(milliseconds: 100),
                child: Text('Honest answers get better results.', style: Theme.of(context).textTheme.bodyLarge),
              ),
              const SizedBox(height: 32),
              ...List.generate(_levels.length, (i) {
                final l = _levels[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: FadeSlideIn(
                    delay: Duration(milliseconds: 150 + i * 80),
                    child: SelectionCard(
                      title: l['title'] as String,
                      subtitle: l['subtitle'] as String,
                      icon: l['icon'] as IconData,
                      selected: _selected == i,
                      accentColor: l['color'] as Color,
                      onTap: () => setState(() => _selected = i),
                    ),
                  ),
                );
              }),
              AnimatedOpacity(
                opacity: _selected >= 0 ? 1.0 : 0.45,
                duration: const Duration(milliseconds: 300),
                child: FuelButton(
                  label: 'Continue',
                  onTap: _selected >= 0 ? widget.onNext : () {},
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

// ── Screen 6: Dietary Preferences ────────────────────────────────────────────
class DietScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const DietScreen({super.key, required this.onNext, required this.onBack});

  @override
  State<DietScreen> createState() => _DietScreenState();
}

class _DietScreenState extends State<DietScreen> {
  final Set<int> _selected = {};

  final _options = [
    {'title': 'No restrictions', 'icon': Icons.restaurant_rounded},
    {'title': 'Halal', 'icon': Icons.star_rounded},
    {'title': 'Vegetarian', 'icon': Icons.eco_rounded},
    {'title': 'Vegan', 'icon': Icons.grass_rounded},
    {'title': 'Keto / Low-carb', 'icon': Icons.bolt_rounded},
    {'title': 'Gluten-free', 'icon': Icons.do_not_disturb_alt_rounded},
    {'title': 'Dairy-free', 'icon': Icons.no_drinks_rounded},
    {'title': 'High protein', 'icon': Icons.fitness_center_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              OnboardingHeader(currentStep: 5, totalSteps: 6, onBack: widget.onBack),
              const SizedBox(height: 36),
              FadeSlideIn(child: Text('Any dietary\npreferences?', style: Theme.of(context).textTheme.displayMedium)),
              const SizedBox(height: 8),
              FadeSlideIn(
                delay: const Duration(milliseconds: 100),
                child: Text('Select all that apply.', style: Theme.of(context).textTheme.bodyLarge),
              ),
              const SizedBox(height: 24),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.2,
                ),
                itemCount: _options.length,
                itemBuilder: (context, i) {
                    final o = _options[i];
                    final sel = _selected.contains(i);
                    return FadeSlideIn(
                      delay: Duration(milliseconds: 100 + i * 50),
                      child: GestureDetector(
                        onTap: () => setState(() {
                          if (sel) _selected.remove(i);
                          else _selected.add(i);
                        }),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: sel
                                ? FuelTrackTheme.primary.withOpacity(0.12)
                                : (isDark ? FuelTrackTheme.surfaceCard : FuelTrackTheme.lightCard),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: sel ? FuelTrackTheme.primary : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                o['icon'] as IconData,
                                size: 18,
                                color: sel ? FuelTrackTheme.primary : FuelTrackTheme.textSecondary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  o['title'] as String,
                                  style: GoogleFonts.dmSans(
                                    fontSize: 13,
                                    fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                                    color: sel
                                        ? FuelTrackTheme.primary
                                        : (isDark ? FuelTrackTheme.textPrimary : FuelTrackTheme.lightText),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              FuelButton(
                label: 'Continue',
                onTap: widget.onNext,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
