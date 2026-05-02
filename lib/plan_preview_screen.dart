import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_theme.dart';
import 'shared_widgets.dart';

class PlanPreviewScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const PlanPreviewScreen({super.key, required this.onNext, required this.onBack});

  @override
  State<PlanPreviewScreen> createState() => _PlanPreviewScreenState();
}

class _PlanPreviewScreenState extends State<PlanPreviewScreen>
    with TickerProviderStateMixin {
  bool _loading = true;
  late AnimationController _shimmerCtrl;
  late AnimationController _revealCtrl;
  late Animation<double> _revealAnim;

  @override
  void initState() {
    super.initState();

    _shimmerCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _revealCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _revealAnim = CurvedAnimation(parent: _revealCtrl, curve: Curves.easeOut);

    // Simulate AI plan generation
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _loading = false);
        _shimmerCtrl.stop();
        _revealCtrl.forward();
      }
    });
  }

  @override
  void dispose() {
    _shimmerCtrl.dispose();
    _revealCtrl.dispose();
    super.dispose();
  }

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
              OnboardingHeader(currentStep: 6, totalSteps: 6, onBack: widget.onBack),
              const SizedBox(height: 36),

              FadeSlideIn(
                child: _loading
                    ? Text('Building your\npersonalized plan...', style: Theme.of(context).textTheme.displayMedium)
                    : Text('Your plan\nis ready ✦', style: Theme.of(context).textTheme.displayMedium),
              ),
              const SizedBox(height: 8),
              FadeSlideIn(
                delay: const Duration(milliseconds: 100),
                child: Text(
                  _loading
                      ? 'AI is calibrating your workout & nutrition...'
                      : 'Unlock full access to start training today.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              const SizedBox(height: 28),

              _loading
                  ? _buildLoadingState(isDark)
                  : FadeTransition(
                      opacity: _revealAnim,
                      child: _buildPreview(isDark),
                    ),

              if (!_loading) ...[
                FadeSlideIn(
                  delay: const Duration(milliseconds: 300),
                  child: FuelButton(
                    label: 'Unlock My Plan',
                    onTap: widget.onNext,
                    icon: Icons.lock_open_rounded,
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState(bool isDark) {
    return Column(
      children: [
        // Animated progress indicator
        Center(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark ? FuelTrackTheme.surfaceCard : FuelTrackTheme.lightCard,
                ),
                child: const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation(FuelTrackTheme.primary),
                  strokeWidth: 3,
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
        ...List.generate(4, (i) => _shimmerBox(isDark, i)),
      ],
    );
  }

  Widget _shimmerBox(bool isDark, int i) {
    return AnimatedBuilder(
      animation: _shimmerCtrl,
      builder: (context, _) {
        final shimmer = (_shimmerCtrl.value + i * 0.15) % 1.0;
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          height: i == 0 ? 70 : 54,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: LinearGradient(
              colors: isDark
                  ? [
                      FuelTrackTheme.surfaceCard,
                      FuelTrackTheme.surfaceElevated,
                      FuelTrackTheme.surfaceCard,
                    ]
                  : [
                      FuelTrackTheme.lightCard,
                      FuelTrackTheme.lightElevated,
                      FuelTrackTheme.lightCard,
                    ],
              stops: [
                (shimmer - 0.3).clamp(0.0, 1.0),
                shimmer.clamp(0.0, 1.0),
                (shimmer + 0.3).clamp(0.0, 1.0),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        );
      },
    );
  }

  Widget _buildPreview(bool isDark) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Workout preview (blurred / locked)
          _sectionHeader(isDark, 'Your Workout Plan', Icons.fitness_center_rounded, FuelTrackTheme.primary),
          const SizedBox(height: 12),
          Stack(
            children: [
              Column(
                children: [
                  _workoutRow(isDark, 'Day 1 — Push (Chest & Shoulders)', '6 exercises'),
                  _workoutRow(isDark, 'Day 2 — Pull (Back & Biceps)', '5 exercises'),
                  _workoutRow(isDark, 'Day 3 — Legs & Core', '7 exercises'),
                ],
              ),
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: isDark ? FuelTrackTheme.surfaceElevated : Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 12,
                              )
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.lock_rounded, size: 16, color: FuelTrackTheme.primary),
                              const SizedBox(width: 8),
                              Text('Unlock to view full plan',
                                  style: GoogleFonts.dmSans(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? FuelTrackTheme.textPrimary : FuelTrackTheme.lightText,
                                  )),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Nutrition preview
          _sectionHeader(isDark, 'Your Nutrition Plan', Icons.restaurant_rounded, const Color(0xFF4CC9F0)),
          const SizedBox(height: 12),
          Stack(
            children: [
              _nutritionCard(isDark),
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                    child: Container(color: Colors.transparent),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // What you get chips
          FadeSlideIn(
            delay: const Duration(milliseconds: 200),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                '6 workout plans',
                '21 meal ideas',
                'Weight tracker',
                'AI Coach',
                'PR detection',
              ].map((s) => _chip(isDark, s)).toList(),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _sectionHeader(bool isDark, String title, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: color),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: isDark ? FuelTrackTheme.textPrimary : FuelTrackTheme.lightText,
            ),
          ),
        ),
      ],
    );
  }

  Widget _workoutRow(bool isDark, String title, String sub) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? FuelTrackTheme.surfaceCard : FuelTrackTheme.lightCard,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w600, color: isDark ? FuelTrackTheme.textPrimary : FuelTrackTheme.lightText)),
              Text(sub, style: GoogleFonts.dmSans(fontSize: 12, color: FuelTrackTheme.textMuted)),
            ]),
          ),
          const Icon(Icons.chevron_right_rounded, color: FuelTrackTheme.textMuted, size: 18),
        ],
      ),
    );
  }

  Widget _nutritionCard(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? FuelTrackTheme.surfaceCard : FuelTrackTheme.lightCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _macroItem('2,340', 'Calories', FuelTrackTheme.primary),
          _macroItem('180g', 'Protein', const Color(0xFF4CC9F0)),
          _macroItem('240g', 'Carbs', FuelTrackTheme.gold),
          _macroItem('65g', 'Fat', const Color(0xFF56CFE1)),
        ],
      ),
    );
  }

  Widget _macroItem(String val, String label, Color color) {
    return Column(
      children: [
        Text(val, style: GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.w800, color: color)),
        Text(label, style: GoogleFonts.dmSans(fontSize: 12, color: FuelTrackTheme.textMuted)),
      ],
    );
  }

  Widget _chip(bool isDark, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: FuelTrackTheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: FuelTrackTheme.primary.withOpacity(0.3)),
      ),
      child: Text(
        '✓  $label',
        style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w600, color: FuelTrackTheme.primary),
      ),
    );
  }
}
