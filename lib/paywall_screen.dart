import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_theme.dart';
import 'shared_widgets.dart';

class PaywallScreen extends StatefulWidget {
  final VoidCallback onBack;
  const PaywallScreen({super.key, required this.onBack});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  int _selectedPlan = 1; // default: Annual

  final _plans = [
    {
      'id': 0,
      'name': 'Monthly',
      'price': '\$7.99',
      'period': 'per month',
      'perMonth': '\$7.99/mo',
      'badge': null,
      'color': const Color(0xFF4CC9F0),
      'description': 'Full access, billed monthly',
    },
    {
      'id': 1,
      'name': 'Annual',
      'price': '\$49.99',
      'period': 'per year',
      'perMonth': '\$4.17/mo',
      'badge': 'BEST VALUE',
      'color': FuelTrackTheme.primary,
      'description': 'Save 48% vs monthly billing',
    },
    {
      'id': 2,
      'name': 'Lifetime',
      'price': '\$89.99',
      'period': 'one-time',
      'perMonth': 'Pay once, own forever',
      'badge': 'NO SUBSCRIPTION',
      'color': FuelTrackTheme.gold,
      'description': 'Permanent access, no recurring charge',
    },
  ];

  final _testimonials = [
    {
      'name': 'Ahmed K.',
      'text': 'Finally an app that tracks my weights AND tells me what to eat. Absolute game changer.',
      'stars': 5,
      'avatar': 'A',
    },
    {
      'name': 'Sara M.',
      'text': 'The custom plan builder is insane. I swapped out every exercise I hate and the AI still kept it balanced.',
      'stars': 5,
      'avatar': 'S',
    },
    {
      'name': 'Omar R.',
      'text': 'Hit 3 PRs in my first month. The progressive overload suggestions actually work.',
      'stars': 5,
      'avatar': 'O',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: isDark
              ? const LinearGradient(
                  colors: [Color(0xFF0A0A14), Color(0xFF0F0F1A)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              : const LinearGradient(
                  colors: [Color(0xFFFFF5F7), Color(0xFFF8F9FA)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 16),

                // Header row
                Row(
                  children: [
                    GestureDetector(
                      onTap: widget.onBack,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: isDark ? FuelTrackTheme.surfaceCard : FuelTrackTheme.lightCard,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 16,
                          color: isDark ? FuelTrackTheme.textPrimary : FuelTrackTheme.lightText,
                        ),
                      ),
                    ),
                    const Spacer(),
                    const FuelTrackLogo(size: 32, showText: true),
                    const Spacer(),
                    const SizedBox(width: 40),
                  ],
                ),

                const SizedBox(height: 32),

                // Headline
                FadeSlideIn(
                  child: Text(
                    'Start your\ntransformation',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ),
                const SizedBox(height: 10),
                FadeSlideIn(
                  delay: const Duration(milliseconds: 100),
                  child: Text(
                    'Everything included. No add-ons. No hidden fees.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),

                const SizedBox(height: 28),

                // What's included chips
                FadeSlideIn(
                  delay: const Duration(milliseconds: 150),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      'AI Workout Plans',
                      'Nutrition Plans',
                      'Weight Tracker',
                      'AI Coach',
                      'Custom Builder',
                      'Progress Charts',
                    ].map((s) => _featureChip(isDark, s)).toList(),
                  ),
                ),

                const SizedBox(height: 32),

                // Plan cards
                ...List.generate(_plans.length, (i) {
                  final p = _plans[i];
                  return FadeSlideIn(
                    delay: Duration(milliseconds: 200 + i * 80),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _planCard(isDark, p, i),
                    ),
                  );
                }),

                const SizedBox(height: 8),

                // CTA Button
                FadeSlideIn(
                  delay: const Duration(milliseconds: 500),
                  child: FuelButton(
                    label: _selectedPlan == 2
                        ? 'Get Lifetime Access — \$89.99'
                        : _selectedPlan == 1
                            ? 'Start Annual Plan — \$49.99/yr'
                            : 'Start Monthly Plan — \$7.99/mo',
                    onTap: _showSuccessDialog,
                    color: (_plans[_selectedPlan]['color'] as Color),
                  ),
                ),

                const SizedBox(height: 10),
                FadeSlideIn(
                  delay: const Duration(milliseconds: 560),
                  child: Text(
                    'Secure payment via App Store · Cancel anytime',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.dmSans(fontSize: 12, color: FuelTrackTheme.textMuted),
                  ),
                ),

                const SizedBox(height: 40),

                // Social proof
                FadeSlideIn(
                  delay: const Duration(milliseconds: 600),
                  child: _socialProofHeader(isDark),
                ),
                const SizedBox(height: 16),
                ...List.generate(_testimonials.length, (i) {
                  return FadeSlideIn(
                    delay: Duration(milliseconds: 650 + i * 80),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _testimonialCard(isDark, _testimonials[i]),
                    ),
                  );
                }),

                const SizedBox(height: 32),

                // Trust badges
                FadeSlideIn(
                  delay: const Duration(milliseconds: 850),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _trustBadge(isDark, Icons.security_rounded, 'Secure\nPayment'),
                      _trustBadge(isDark, Icons.cancel_outlined, 'Cancel\nAnytime'),
                      _trustBadge(isDark, Icons.devices_rounded, 'iOS &\nAndroid'),
                    ],
                  ),
                ),

                const SizedBox(height: 36),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _planCard(bool isDark, Map<String, dynamic> plan, int index) {
    final selected = _selectedPlan == index;
    final color = plan['color'] as Color;
    final badge = plan['badge'] as String?;

    return GestureDetector(
      onTap: () => setState(() => _selectedPlan = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: selected
              ? color.withOpacity(0.1)
              : (isDark ? FuelTrackTheme.surfaceCard : FuelTrackTheme.lightCard),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? color : Colors.transparent,
            width: 2,
          ),
          boxShadow: selected
              ? [BoxShadow(color: color.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 6))]
              : [BoxShadow(color: Colors.black.withOpacity(isDark ? 0.25 : 0.05), blurRadius: 12)],
        ),
        child: Row(
          children: [
            // Radio
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? color : Colors.transparent,
                border: Border.all(
                  color: selected ? color : FuelTrackTheme.textMuted,
                  width: 2,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          plan['name'] as String,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: selected ? color : (isDark ? FuelTrackTheme.textPrimary : FuelTrackTheme.lightText),
                          ),
                        ),
                      ),
                      if (badge != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            badge,
                            style: GoogleFonts.dmSans(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    plan['description'] as String,
                    style: GoogleFonts.dmSans(fontSize: 12, color: FuelTrackTheme.textMuted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  plan['price'] as String,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: selected ? color : (isDark ? FuelTrackTheme.textPrimary : FuelTrackTheme.lightText),
                  ),
                ),
                Text(
                  plan['perMonth'] as String,
                  style: GoogleFonts.dmSans(fontSize: 11, color: FuelTrackTheme.textMuted),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _featureChip(bool isDark, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: isDark ? FuelTrackTheme.surfaceCard : FuelTrackTheme.lightCard,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: isDark ? FuelTrackTheme.surfaceElevated : const Color(0xFFE0E0F0)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_rounded, size: 14, color: FuelTrackTheme.primary),
          const SizedBox(width: 5),
          Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark ? FuelTrackTheme.textPrimary : FuelTrackTheme.lightText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _socialProofHeader(bool isDark) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            5,
            (_) => const Icon(Icons.star_rounded, color: FuelTrackTheme.gold, size: 20),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '4.9 · Loved by 10,000+ athletes',
          style: GoogleFonts.spaceGrotesk(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: isDark ? FuelTrackTheme.textPrimary : FuelTrackTheme.lightText,
          ),
        ),
      ],
    );
  }

  Widget _testimonialCard(bool isDark, Map<String, dynamic> t) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? FuelTrackTheme.surfaceCard : FuelTrackTheme.lightCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: FuelTrackTheme.primary.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                t['avatar'] as String,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: FuelTrackTheme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      t['name'] as String,
                      style: GoogleFonts.dmSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: isDark ? FuelTrackTheme.textPrimary : FuelTrackTheme.lightText,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: List.generate(
                        t['stars'] as int,
                        (_) => const Icon(Icons.star_rounded, color: FuelTrackTheme.gold, size: 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  t['text'] as String,
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    color: FuelTrackTheme.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _trustBadge(bool isDark, IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: isDark ? FuelTrackTheme.surfaceCard : FuelTrackTheme.lightCard,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: FuelTrackTheme.primary, size: 22),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.dmSans(
            fontSize: 11,
            color: FuelTrackTheme.textMuted,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  void _showSuccessDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? FuelTrackTheme.surfaceCard : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: FuelTrackTheme.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_rounded, color: FuelTrackTheme.primary, size: 36),
            ),
            const SizedBox(height: 20),
            Text(
              'Welcome to FuelTrack!',
              textAlign: TextAlign.center,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: isDark ? FuelTrackTheme.textPrimary : FuelTrackTheme.lightText,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your plan is ready. Time to get to work.',
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(fontSize: 14, color: FuelTrackTheme.textSecondary),
            ),
            const SizedBox(height: 24),
            FuelButton(
              label: 'Let\'s Go!',
              onTap: () => Navigator.pop(ctx),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
