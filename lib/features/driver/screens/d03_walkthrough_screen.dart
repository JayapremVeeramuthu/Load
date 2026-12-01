import 'package:flutter/material.dart';

import '../theme/driver_theme.dart';
import '../widgets/driver_components.dart';

class _WalkthroughSlide {
  const _WalkthroughSlide({
    required this.headline,
    required this.subtitle,
    required this.metricLabel,
    required this.metricValue,
    required this.badgeLabel,
    required this.metricIcon,
    required this.badgeIcon,
  });

  final String headline;
  final String subtitle;
  final String metricLabel;
  final String metricValue;
  final String badgeLabel;
  final IconData metricIcon;
  final IconData badgeIcon;
}

/// D03 - Driver Onboarding Walkthrough Screen (copied from Stitch D03 design).
class D03WalkthroughScreen extends StatefulWidget {
  const D03WalkthroughScreen({
    super.key,
    this.onFinished,
    this.onSkip,
  });

  final VoidCallback? onFinished;
  final VoidCallback? onSkip;

  @override
  State<D03WalkthroughScreen> createState() => _D03WalkthroughScreenState();
}

class _D03WalkthroughScreenState extends State<D03WalkthroughScreen> {
  static const List<_WalkthroughSlide> _slides = <_WalkthroughSlide>[
    _WalkthroughSlide(
      headline: 'Earn per trip, on your schedule',
      subtitle: 'Accept nearby city & regional loads with transparent payouts.',
      metricLabel: 'Trip #408',
      metricValue: r'+$145.00',
      badgeLabel: 'Instant Pay',
      metricIcon: Icons.payments_rounded,
      badgeIcon: Icons.verified_rounded,
    ),
    _WalkthroughSlide(
      headline: 'Smart routes built for cargo',
      subtitle:
          'Turn-by-turn commercial navigation with live dock and gate alerts.',
      metricLabel: 'Hub ETA',
      metricValue: '18 mins',
      badgeLabel: 'Live GPS',
      metricIcon: Icons.route_rounded,
      badgeIcon: Icons.my_location_rounded,
    ),
    _WalkthroughSlide(
      headline: 'Fast POD & verified payouts',
      subtitle:
          'Capture proof of delivery in seconds and settle directly to your bank.',
      metricLabel: 'Settlement',
      metricValue: 'Same Day',
      badgeLabel: 'POD Ready',
      metricIcon: Icons.task_alt_rounded,
      badgeIcon: Icons.account_balance_rounded,
    ),
  ];

  int _currentIndex = 0;

  void _next() {
    if (_currentIndex < _slides.length - 1) {
      setState(() {
        _currentIndex++;
      });
    } else {
      widget.onFinished?.call();
    }
  }

  void _previous() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_currentIndex];
    final isLast = _currentIndex == _slides.length - 1;

    return DriverResponsiveScrollScaffold(
      padding: const EdgeInsets.fromLTRB(
        DriverSpacing.md,
        DriverSpacing.sm,
        DriverSpacing.md,
        DriverSpacing.lg,
      ),
      builder: (context, _) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    const Flexible(
                      child: DriverStatusPill(
                        label: 'Driver Onboarding',
                        dotColor: DriverColors.primary,
                        backgroundColor: DriverColors.surfaceContainerLow,
                        textColor: DriverColors.primary,
                        showShadow: false,
                      ),
                    ),
                    const SizedBox(width: DriverSpacing.sm),
                    TextButton(
                      onPressed: widget.onSkip ?? widget.onFinished,
                      style: TextButton.styleFrom(
                        minimumSize: const Size(64, DriverSpacing.minTouchHeight),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        foregroundColor: DriverColors.onSurfaceVariant,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            DriverSpacing.radiusLg,
                          ),
                        ),
                      ),
                      child: Text(
                        'Skip',
                        style: DriverTypography.labelLg.copyWith(
                          color: DriverColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.md),
                GestureDetector(
                  onHorizontalDragEnd: (details) {
                    final velocity = details.primaryVelocity ?? 0;
                    if (velocity < -200) {
                      _next();
                    } else if (velocity > 200) {
                      _previous();
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(DriverSpacing.md),
                    decoration: BoxDecoration(
                      color: DriverColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(
                        DriverSpacing.radiusXl,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        DriverSpacing.radiusXl,
                      ),
                      child: SizedBox(
                        height: 256,
                        width: double.infinity,
                        child: Stack(
                          fit: StackFit.expand,
                          children: <Widget>[
                            DriverFleetHeroArtwork(slideIndex: _currentIndex),
                            Positioned(
                              left: 12,
                              right: 12,
                              bottom: 12,
                              child: Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.end,
                                spacing: DriverSpacing.sm,
                                runSpacing: DriverSpacing.sm,
                                children: <Widget>[
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: DriverColors.surfaceContainerLowest
                                          .withValues(alpha: 0.96),
                                      borderRadius: BorderRadius.circular(
                                        DriverSpacing.radiusXl,
                                      ),
                                      boxShadow: <BoxShadow>[
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                            alpha: 0.08,
                                          ),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: DriverColors.secondaryFixed,
                                            borderRadius: BorderRadius.circular(
                                              DriverSpacing.radiusLg,
                                            ),
                                          ),
                                          child: Icon(
                                            slide.metricIcon,
                                            size: 18,
                                            color: DriverColors.onSecondaryFixed,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Text(
                                              slide.metricLabel,
                                              style: DriverTypography.labelSm,
                                            ),
                                            Text(
                                              slide.metricValue,
                                              style: DriverTypography.headlineSm
                                                  .copyWith(
                                                color: DriverColors.primary,
                                                fontFeatures: DriverTypography
                                                    .tabularFigures,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: DriverColors.tertiaryFixed,
                                      borderRadius: BorderRadius.circular(9999),
                                      boxShadow: <BoxShadow>[
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                            alpha: 0.06,
                                          ),
                                          blurRadius: 6,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Icon(
                                          slide.badgeIcon,
                                          size: 16,
                                          color: DriverColors.onTertiaryFixed,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          slide.badgeLabel,
                                          style: DriverTypography.labelSm
                                              .copyWith(
                                            color: DriverColors.onTertiaryFixed,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: DriverSpacing.lg),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Column(
                    key: ValueKey<int>(_currentIndex),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        slide.headline,
                        style: DriverTypography.displayLgMobile,
                      ),
                      const SizedBox(height: DriverSpacing.sm),
                      Text(
                        slide.subtitle,
                        style: DriverTypography.bodyMd,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: DriverSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List<Widget>.generate(_slides.length, (idx) {
                      final active = idx == _currentIndex;
                      return GestureDetector(
                        onTap: () => setState(() => _currentIndex = idx),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: active ? 28 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: active
                                ? DriverColors.primary
                                : DriverColors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: DriverSpacing.lg),
                  DriverPrimaryButton(
                    label: isLast ? 'Get Started' : 'Next',
                    onPressed: _next,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
