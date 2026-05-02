import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_theme.dart';
import 'shared_widgets.dart';

class WelcomeScreen extends StatefulWidget {
  final VoidCallback onNext;
  const WelcomeScreen({super.key, required this.onNext});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoCtrl;
  late AnimationController _pulseCtrl;
  late Animation<double> _logoScale;
  late Animation<double> _logoPulse;
  late Animation<double> _logoOpacity;

  @override
  void initState() {
    super.initState();

    _logoCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _logoScale = CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut)
        .drive(Tween(begin: 0.3, end: 1.0));
    _logoOpacity = CurvedAnimation(parent: _logoCtrl, curve: Curves.easeOut)
        .drive(Tween(begin: 0.0, end: 1.0));
    _logoPulse = CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut)
        .drive(Tween(begin: 1.0, end: 1.06));

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _logoCtrl.forward();
    });
  }

  @override
  void dispose() {
    _logoCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark
              ? const LinearGradient(
                  colors: [Color(0xFF0A0A14), Color(0xFF0F0F1A), Color(0xFF1A0A14)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              : const LinearGradient(
                  colors: [Color(0xFFFFF5F7), Color(0xFFF8F9FA), Color(0xFFF0F4FF)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Logo top
                FadeSlideIn(
                  delay: const Duration(milliseconds: 100),
                  child: const FuelTrackLogo(size: 36, showText: true),
                ),
                const Spacer(),

                // Hero logo with pulse
                AnimatedBuilder(
                  animation: _pulseCtrl,
                  builder: (context, child) => Transform.scale(
                    scale: _logoPulse.value,
                    child: child,
                  ),
                  child: AnimatedBuilder(
                    animation: _logoCtrl,
                    builder: (context, child) => Opacity(
                      opacity: _logoOpacity.value,
                      child: Transform.scale(
                        scale: _logoScale.value,
                        child: child,
                      ),
                    ),
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [FuelTrackTheme.primary, Color(0xFFFF6B6B)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(34),
                        boxShadow: [
                          BoxShadow(
                            color: FuelTrackTheme.primary.withOpacity(0.5),
                            blurRadius: 40,
                            spreadRadius: 4,
                            offset: const Offset(0, 12),
                          ),
                          BoxShadow(
                            color: FuelTrackTheme.primary.withOpacity(0.2),
                            blurRadius: 80,
                            spreadRadius: 20,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'F',
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 64,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 48),

                // Headline
                FadeSlideIn(
                  delay: const Duration(milliseconds: 600),
                  child: Text(
                    'Train smarter.\nEat better.\nGet results.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: isDark
                          ? FuelTrackTheme.textPrimary
                          : FuelTrackTheme.lightText,
                      height: 1.15,
                      letterSpacing: -1.0,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Subheadline
                FadeSlideIn(
                  delay: const Duration(milliseconds: 800),
                  child: Text(
                    'AI-powered workout plans, progressive overload tracking, and personalized nutrition — all in one app.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.dmSans(
                      fontSize: 16,
                      color: FuelTrackTheme.textSecondary,
                      height: 1.6,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Stats row
                FadeSlideIn(
                  delay: const Duration(milliseconds: 950),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _statChip('10k+', 'Active users'),
                      const SizedBox(width: 16),
                      _statChip('4.9★', 'App rating'),
                      const SizedBox(width: 16),
                      _statChip('500+', 'Exercises'),
                    ],
                  ),
                ),

                const Spacer(),

                // CTA
                FadeSlideIn(
                  delay: const Duration(milliseconds: 1100),
                  child: FuelButton(
                    label: 'Get Started',
                    onTap: widget.onNext,
                    icon: Icons.arrow_forward_rounded,
                  ),
                ),
                const SizedBox(height: 12),
                FadeSlideIn(
                  delay: const Duration(milliseconds: 1200),
                  child: Text(
                    'No hidden fees · Cancel anytime',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.dmSans(
                      fontSize: 13,
                      color: FuelTrackTheme.textMuted,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statChip(String value, String label) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? FuelTrackTheme.surfaceCard : FuelTrackTheme.lightCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark
              ? FuelTrackTheme.surfaceElevated
              : const Color(0xFFE8E8F0),
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: FuelTrackTheme.primary,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 11,
              color: FuelTrackTheme.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
