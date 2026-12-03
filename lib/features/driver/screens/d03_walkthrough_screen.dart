import 'package:flutter/material.dart';

import '../fixtures/driver_auth_fixtures.dart';
import '../models/driver_auth_models.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_theme.dart';

/// D03 - Walkthrough Screen (Stitch ID: c74337eb8f0448a3b85c280e116b283c).
class D03WalkthroughScreen extends StatefulWidget {
  const D03WalkthroughScreen({
    super.key,
    this.slides = DriverAuthFixtures.walkthroughSlides,
    this.onFinished,
    this.onSkip,
  });

  final List<DriverWalkthroughSlide> slides;
  final VoidCallback? onFinished;
  final VoidCallback? onSkip;

  @override
  State<D03WalkthroughScreen> createState() => _D03WalkthroughScreenState();
}

class _D03WalkthroughScreenState extends State<D03WalkthroughScreen> {
  int _currentIndex = 0;

  void _next() {
    if (_currentIndex < widget.slides.length - 1) {
      setState(() => _currentIndex++);
    } else {
      widget.onFinished?.call();
    }
  }

  void _previous() {
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final slide = widget.slides[_currentIndex];
    final isLast = _currentIndex == widget.slides.length - 1;

    return DriverResponsiveScrollScaffold(
      backgroundColor: DriverColors.slateSurface,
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
                        dotColor: DriverColors.navyPrimary,
                        backgroundColor: DriverColors.slateContainerLow,
                        textColor: DriverColors.navyPrimary,
                        showShadow: false,
                      ),
                    ),
                    const SizedBox(width: DriverSpacing.sm),
                    TextButton(
                      onPressed: widget.onSkip ?? widget.onFinished,
                      style: TextButton.styleFrom(
                        minimumSize: const Size(
                          64,
                          DriverSpacing.minTouchHeight,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        foregroundColor: DriverColors.slateOnSurfaceVariant,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            DriverSpacing.radiusXl,
                          ),
                        ),
                      ),
                      child: Text(
                        'Skip',
                        style: DriverTypography.labelLg(
                          color: DriverColors.slateOnSurfaceVariant,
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
                      color: DriverColors.slateContainerLow,
                      borderRadius: BorderRadius.circular(
                        DriverSpacing.radiusCard,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        DriverSpacing.radiusCard,
                      ),
                      child: SizedBox(
                        height: 256,
                        width: double.infinity,
                        child: Stack(
                          fit: StackFit.expand,
                          children: <Widget>[
                            DriverStitchNetworkArtwork(
                              imageUrl: slide.imageUrl,
                              slideIndex: _currentIndex,
                            ),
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
                                        DriverSpacing.radiusCard,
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
                                              DriverSpacing.radiusXl,
                                            ),
                                          ),
                                          child: Icon(
                                            slide.metricIcon,
                                            size: 18,
                                            color:
                                                DriverColors.onSecondaryFixed,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Flexible(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Text(
                                                slide.metricLabel,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: DriverTypography.labelSm(
                                                  color: DriverColors
                                                      .slateOnSurfaceVariant,
                                                ),
                                              ),
                                              Text(
                                                slide.metricValue,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style:
                                                    DriverTypography.headlineSm(
                                                      color: DriverColors
                                                          .navyPrimary,
                                                    ).copyWith(
                                                      fontFeatures:
                                                          DriverTypography
                                                              .tabularFigures,
                                                    ),
                                              ),
                                            ],
                                          ),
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
                                        Flexible(
                                          child: Text(
                                            slide.badgeLabel,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: DriverTypography.labelSm(
                                              color:
                                                  DriverColors.onTertiaryFixed,
                                            ),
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
                        style: DriverTypography.displayLgMobile(
                          color: DriverColors.slateOnSurface,
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.sm),
                      Text(
                        slide.subtitle,
                        style: DriverTypography.bodyMd(
                          color: DriverColors.slateOnSurfaceVariant,
                        ),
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
                    children: List<Widget>.generate(widget.slides.length, (
                      idx,
                    ) {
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
                                ? DriverColors.navyPrimary
                                : DriverColors.slateContainerHighest,
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: DriverSpacing.lg),
                  DriverActionButton(
                    label: isLast ? 'Get Started' : 'Next',
                    backgroundColor: DriverColors.secondaryAmber,
                    foregroundColor: DriverColors.onSecondaryFixed,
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
