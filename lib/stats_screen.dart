import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_theme.dart';
import 'shared_widgets.dart';

class StatsScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onBack;
  const StatsScreen({super.key, required this.onNext, required this.onBack});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  double _age = 25;
  double _weight = 75;
  double _height = 175;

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
              OnboardingHeader(
                currentStep: 2,
                totalSteps: 6,
                onBack: widget.onBack,
              ),
              const SizedBox(height: 36),

              FadeSlideIn(
                child: Text(
                  'Tell us about\nyourself',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ),
              const SizedBox(height: 8),
              FadeSlideIn(
                delay: const Duration(milliseconds: 100),
                child: Text(
                  'Your plan is calibrated to your body.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              const SizedBox(height: 40),

              FadeSlideIn(
                delay: const Duration(milliseconds: 150),
                child: _buildStatCard(
                  isDark: isDark,
                  label: 'Age',
                  value: '${_age.round()} yrs',
                  min: 16,
                  max: 70,
                  current: _age,
                  color: FuelTrackTheme.primary,
                  onChanged: (v) => setState(() => _age = v),
                ),
              ),
              const SizedBox(height: 20),
              FadeSlideIn(
                delay: const Duration(milliseconds: 250),
                child: _buildStatCard(
                  isDark: isDark,
                  label: 'Weight',
                  value: '${_weight.round()} kg',
                  min: 40,
                  max: 160,
                  current: _weight,
                  color: const Color(0xFF4CC9F0),
                  onChanged: (v) => setState(() => _weight = v),
                ),
              ),
              const SizedBox(height: 20),
              FadeSlideIn(
                delay: const Duration(milliseconds: 350),
                child: _buildStatCard(
                  isDark: isDark,
                  label: 'Height',
                  value: '${_height.round()} cm',
                  min: 140,
                  max: 220,
                  current: _height,
                  color: const Color(0xFF56CFE1),
                  onChanged: (v) => setState(() => _height = v),
                ),
              ),

              const SizedBox(height: 20),
              FadeSlideIn(
                delay: const Duration(milliseconds: 450),
                child: FuelButton(
                  label: 'Continue',
                  onTap: widget.onNext,
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required bool isDark,
    required String label,
    required String value,
    required double min,
    required double max,
    required double current,
    required Color color,
    required ValueChanged<double> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: isDark ? FuelTrackTheme.surfaceCard : FuelTrackTheme.lightCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: GoogleFonts.dmSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: FuelTrackTheme.textSecondary,
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  value,
                  key: ValueKey(value),
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: color,
              inactiveTrackColor:
                  isDark ? FuelTrackTheme.surfaceElevated : const Color(0xFFE8E8F0),
              thumbColor: color,
              overlayColor: color.withOpacity(0.15),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
              trackHeight: 4,
            ),
            child: Slider(
              value: current,
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
