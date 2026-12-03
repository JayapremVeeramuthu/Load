import 'dart:async';
import 'package:flutter/material.dart';
import 'package:loadlink/core/routing/app_routes.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';
import 'package:loadlink/features/customer/constants/customer_strings.dart';
import 'package:loadlink/features/customer/constants/customer_typography.dart';
import 'package:loadlink/features/customer/fixtures/customer_onboarding_fixtures.dart';
import 'package:loadlink/features/customer/presentation/widgets/customer_splash_emblem.dart';

/// U01 - Customer Splash (Stitch ID: 519c41e71a894369914d5451af3880c7).
class CustomerSplashPage extends StatefulWidget {
  const CustomerSplashPage({
    super.key,
    this.enableAutoAdvance = true,
    this.autoAdvanceDuration = const Duration(seconds: 3),
    this.initialPhraseIndex = 0,
    this.onContinue,
  });

  final bool enableAutoAdvance;
  final Duration autoAdvanceDuration;
  final int initialPhraseIndex;
  final VoidCallback? onContinue;

  @override
  State<CustomerSplashPage> createState() => _CustomerSplashPageState();
}

class _CustomerSplashPageState extends State<CustomerSplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animController;
  Timer? _phraseTimer;
  Timer? _advanceTimer;
  int _phraseIndex = 0;
  bool _emblemHighlighted = false;

  @override
  void initState() {
    super.initState();
    _phraseIndex =
        widget.initialPhraseIndex %
        CustomerOnboardingFixtures.splashStatusPhrases.length;
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    if (widget.enableAutoAdvance) {
      _phraseTimer = Timer.periodic(const Duration(milliseconds: 2200), (_) {
        if (!mounted) return;
        setState(() {
          _phraseIndex =
              (_phraseIndex + 1) %
              CustomerOnboardingFixtures.splashStatusPhrases.length;
        });
      });

      _advanceTimer = Timer(widget.autoAdvanceDuration, _navigateNext);
    }
  }

  void _navigateNext() {
    if (!mounted) return;
    if (widget.onContinue != null) {
      widget.onContinue!();
      return;
    }
    Navigator.of(context).pushReplacementNamed(AppRoutes.customerLanguage);
  }

  @override
  void dispose() {
    _phraseTimer?.cancel();
    _advanceTimer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final phrases = CustomerOnboardingFixtures.splashStatusPhrases;
    return Scaffold(
      backgroundColor: CustomerColors.surface,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _navigateNext,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        CustomerColors.onPrimaryFixed,
                        CustomerColors.primary,
                        CustomerColors.primaryContainer,
                      ],
                    ),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(18),
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: CustomerSplashGridPainter(),
                        ),
                      ),
                      Positioned(
                        top: -90,
                        left: -70,
                        child: _AmbientGlowOrb(
                          size: 260,
                          color: CustomerColors.secondaryContainer.withValues(
                            alpha: 0.16,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 220,
                        right: -90,
                        child: _AmbientGlowOrb(
                          size: 280,
                          color: CustomerColors.primaryFixed.withValues(
                            alpha: 0.12,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -70,
                        left: 80,
                        child: _AmbientGlowOrb(
                          size: 240,
                          color: CustomerColors.secondaryFixed.withValues(
                            alpha: 0.12,
                          ),
                        ),
                      ),
                      SafeArea(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight:
                                constraints.maxHeight -
                                MediaQuery.paddingOf(context).vertical,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildTopTelemetryBar(),
                                const SizedBox(height: 24),
                                _buildCenterHero(phrases[_phraseIndex]),
                                const SizedBox(height: 24),
                                _buildBottomTrustSection(),
                              ],
                            ),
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
      ),
    );
  }

  Widget _buildTopTelemetryBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: CustomerColors.secondaryContainer,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    CustomerStrings.gpsNodeLive,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CustomerTypography.labelSm(
                      color: CustomerColors.secondaryFixed,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.verified_user_outlined,
                      size: 14,
                      color: CustomerColors.tertiaryFixed,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      CustomerStrings.encryptionBadge,
                      style: CustomerTypography.labelSm(
                        color: CustomerColors.surfaceBright,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.wifi_rounded,
                size: 18,
                color: CustomerColors.onPrimary,
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.battery_charging_full_rounded,
                size: 18,
                color: CustomerColors.onPrimary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCenterHero(String statusPhrase) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedScale(
          scale: _emblemHighlighted ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 250),
          child: CustomerSplashEmblem(
            pulseAnimation: _animController,
            onTap: () {
              setState(() => _emblemHighlighted = !_emblemHighlighted);
            },
          ),
        ),
        const SizedBox(height: 30),
        RichText(
          text: TextSpan(
            style: CustomerTypography.displayLgMobile(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
            children: const [
              TextSpan(text: '${CustomerStrings.brandFirst} '),
              TextSpan(
                text: CustomerStrings.brandSecond,
                style: TextStyle(color: CustomerColors.secondaryFixed),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 24,
              height: 2,
              decoration: BoxDecoration(
                color: CustomerColors.secondaryContainer,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              CustomerStrings.brandSubtitle,
              style: CustomerTypography.labelSm(
                color: CustomerColors.primaryFixed,
                letterSpacing: 3.0,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 24,
              height: 2,
              decoration: BoxDecoration(
                color: CustomerColors.secondaryContainer,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 280),
          child: Text(
            CustomerStrings.splashTagline,
            textAlign: TextAlign.center,
            style: CustomerTypography.bodyMd(
              color: CustomerColors.surfaceContainerHigh,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 26),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: List.generate(
                CustomerOnboardingFixtures.splashMetrics.length,
                (index) {
                  final metric =
                      CustomerOnboardingFixtures.splashMetrics[index];
                  return Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: index == 1
                          ? BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.06),
                              borderRadius: BorderRadius.circular(8),
                            )
                          : null,
                      child: Column(
                        children: [
                          RichText(
                            text: TextSpan(
                              style: CustomerTypography.headlineSm(
                                color: metric.highlightValue
                                    ? CustomerColors.secondaryFixed
                                    : Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                              children: [
                                TextSpan(text: metric.value),
                                if (metric.unit.isNotEmpty)
                                  TextSpan(
                                    text: ' ${metric.unit}',
                                    style: CustomerTypography.labelSm(
                                      color: CustomerColors.secondaryFixed,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            metric.label,
                            textAlign: TextAlign.center,
                            style: CustomerTypography.labelSm(
                              color: CustomerColors.surfaceDim,
                              letterSpacing: 0.6,
                            ).copyWith(fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: 48,
          height: 48,
          child: Stack(
            alignment: Alignment.center,
            children: [
              RotationTransition(
                turns: _animController,
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: CircularProgressIndicator(
                    value: 0.28,
                    strokeWidth: 3,
                    strokeCap: StrokeCap.round,
                    backgroundColor: Colors.white.withValues(alpha: 0.18),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      CustomerColors.secondaryContainer,
                    ),
                  ),
                ),
              ),
              const Icon(
                Icons.local_shipping_outlined,
                size: 16,
                color: CustomerColors.primaryFixed,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          statusPhrase,
          textAlign: TextAlign.center,
          style: CustomerTypography.labelSm(
            color: CustomerColors.primaryFixed,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomTrustSection() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  _TrustBadgeCell(
                    icon: Icons.verified_user_rounded,
                    iconColor: CustomerColors.secondaryFixed,
                    iconBg: CustomerColors.secondaryContainer.withValues(
                      alpha: 0.22,
                    ),
                    title: '100% Verified',
                    subtitle: 'KYC Drivers',
                  ),
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: Colors.white.withValues(alpha: 0.15),
                  ),
                  _TrustBadgeCell(
                    icon: Icons.satellite_alt_rounded,
                    iconColor: CustomerColors.tertiaryFixed,
                    iconBg: CustomerColors.tertiaryFixedDim.withValues(
                      alpha: 0.22,
                    ),
                    title: 'Live Telematics',
                    subtitle: 'IoT Sensor Sync',
                  ),
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: Colors.white.withValues(alpha: 0.15),
                  ),
                  _TrustBadgeCell(
                    icon: Icons.security_rounded,
                    iconColor: CustomerColors.primaryFixed,
                    iconBg: CustomerColors.primaryFixed.withValues(alpha: 0.22),
                    title: 'All-India Transit',
                    subtitle: 'Full Insurance',
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                color: CustomerColors.secondaryFixed,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                CustomerStrings.versionEdition,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CustomerTypography.labelSm(
                  color: CustomerColors.surfaceContainer,
                  fontWeight: FontWeight.w600,
                ).copyWith(fontSize: 11),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                color: CustomerColors.secondaryFixed,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          CustomerStrings.securityGridNote,
          style: CustomerTypography.bodySm(
            color: Colors.white.withValues(alpha: 0.52),
          ).copyWith(fontSize: 10),
        ),
        const SizedBox(height: 14),
        Container(
          width: 112,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ],
    );
  }
}

class _AmbientGlowOrb extends StatelessWidget {
  const _AmbientGlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
        ),
      ),
    );
  }
}

class _TrustBadgeCell extends StatelessWidget {
  const _TrustBadgeCell({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, size: 16, color: iconColor),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              textAlign: TextAlign.center,
              style: CustomerTypography.labelSm(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ).copyWith(fontSize: 11),
            ),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: CustomerTypography.bodySm(
                color: CustomerColors.surfaceContainerHigh,
              ).copyWith(fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
