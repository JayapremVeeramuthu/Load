import 'package:flutter/material.dart';

import '../theme/driver_theme.dart';

/// Overflow-safe scrollable scaffold for Driver screens.
///
/// Guarantees that:
/// - Short screens, landscape mode, large text scaling, and open keyboards
///   scroll smoothly without RenderFlex overflow.
/// - Tall screens still stretch to full viewport height via [ConstrainedBox]
///   so bottom CTAs stay anchored cleanly.
/// - Wide tablet/desktop screens cap content width at 480dp.
class DriverResponsiveScrollScaffold extends StatelessWidget {
  const DriverResponsiveScrollScaffold({
    super.key,
    required this.builder,
    this.backgroundColor = DriverColors.surface,
    this.padding = const EdgeInsets.symmetric(
      horizontal: DriverSpacing.md,
      vertical: DriverSpacing.md,
    ),
  });

  final Widget Function(BuildContext context, BoxConstraints viewport) builder;
  final Color backgroundColor;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Padding(
                      padding: padding,
                      child: builder(context, constraints),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Top status pill matching Stitch `FLEET NETWORK READY`, `DRIVER ONBOARDING`,
/// `FLEET DRIVER PORTAL`, and `DRIVER PORTAL`.
class DriverStatusPill extends StatelessWidget {
  const DriverStatusPill({
    super.key,
    required this.label,
    this.dotColor = DriverColors.onTertiaryContainer,
    this.backgroundColor = DriverColors.surfaceContainerLowest,
    this.textColor = DriverColors.onSurfaceVariant,
    this.showShadow = true,
  });

  final String label;
  final Color dotColor;
  final Color backgroundColor;
  final Color textColor;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(9999),
        boxShadow: showShadow
            ? <BoxShadow>[
                BoxShadow(
                  color: DriverColors.primary.withValues(alpha: 0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DriverTypography.labelSm.copyWith(
                color: textColor,
                letterSpacing: 0.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Primary Safety Amber CTA button with minimum 56dp cab-glove touch target.
class DriverPrimaryButton extends StatelessWidget {
  const DriverPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.trailingIcon = Icons.arrow_forward_rounded,
    this.isLoading = false,
    this.loadingLabel = 'Please wait...',
    this.backgroundColor = DriverColors.secondaryContainer,
    this.foregroundColor = DriverColors.onSecondaryFixed,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? trailingIcon;
  final bool isLoading;
  final String loadingLabel;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 160),
      opacity: enabled || isLoading ? 1.0 : 0.5,
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(DriverSpacing.radiusLg),
        elevation: enabled ? 2 : 0,
        shadowColor: DriverColors.primary.withValues(alpha: 0.14),
        child: InkWell(
          onTap: enabled ? onPressed : null,
          borderRadius: BorderRadius.circular(DriverSpacing.radiusLg),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: DriverSpacing.minTouchHeight,
              minWidth: double.infinity,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (isLoading) ...<Widget>[
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          foregroundColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Flexible(
                    child: Text(
                      isLoading ? loadingLabel : label,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: DriverTypography.labelLg.copyWith(
                        color: foregroundColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (!isLoading && trailingIcon != null) ...<Widget>[
                    const SizedBox(width: 8),
                    Icon(
                      trailingIcon,
                      size: 20,
                      color: foregroundColor,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Inline dismissible error banner for backend validation/network responses.
class DriverErrorBanner extends StatelessWidget {
  const DriverErrorBanner({
    super.key,
    required this.message,
    this.onDismiss,
  });

  final String message;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: DriverColors.errorContainer,
        borderRadius: BorderRadius.circular(DriverSpacing.radiusXl),
        border: Border.all(
          color: DriverColors.error.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(
              Icons.error_outline_rounded,
              size: 20,
              color: DriverColors.onErrorContainer,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: DriverTypography.labelMd.copyWith(
                color: DriverColors.onErrorContainer,
              ),
            ),
          ),
          if (onDismiss != null) ...<Widget>[
            const SizedBox(width: 8),
            InkWell(
              onTap: onDismiss,
              borderRadius: BorderRadius.circular(9999),
              child: const Padding(
                padding: EdgeInsets.all(2),
                child: Icon(
                  Icons.close_rounded,
                  size: 18,
                  color: DriverColors.onErrorContainer,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Splash brand emblem copied directly from Stitch D01 SVG proportions.
class DriverSplashLogoBadge extends StatelessWidget {
  const DriverSplashLogoBadge({super.key, this.size = 112});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size + 8,
      height: size + 8,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: <Widget>[
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: DriverColors.primaryContainer,
              borderRadius: BorderRadius.circular(DriverSpacing.radiusXl),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: DriverColors.primary.withValues(alpha: 0.20),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Center(
              child: SizedBox(
                width: size * 0.58,
                height: size * 0.58,
                child: CustomPaint(
                  painter: _SplashTruckPainter(),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: DriverColors.secondaryContainer,
                shape: BoxShape.circle,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.14),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: DriverColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SplashTruckPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 64;
    final sy = size.height / 64;

    // Cargo body
    final cargoPaint = Paint()..color = Colors.white.withValues(alpha: 0.96);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(6 * sx, 16 * sy, 34 * sx, 24 * sy),
        Radius.circular(3 * sx),
      ),
      cargoPaint,
    );

    // Cab
    final amberPaint = Paint()..color = DriverColors.secondaryContainer;
    final cabPath = Path()
      ..moveTo(40 * sx, 22 * sy)
      ..lineTo(50.5 * sx, 22 * sy)
      ..quadraticBezierTo(53.0 * sx, 22 * sy, 54.2 * sx, 24.3 * sy)
      ..lineTo(58 * sx, 32 * sy)
      ..lineTo(58 * sx, 40 * sy)
      ..lineTo(40 * sx, 40 * sy)
      ..close();
    canvas.drawPath(cabPath, amberPaint);

    // Cab window
    final windowPaint = Paint()..color = DriverColors.primary;
    final winPath = Path()
      ..moveTo(43 * sx, 25 * sy)
      ..lineTo(49.5 * sx, 25 * sy)
      ..quadraticBezierTo(51.0 * sx, 25 * sy, 51.6 * sx, 26.3 * sy)
      ..lineTo(53.8 * sx, 31 * sy)
      ..lineTo(43 * sx, 31 * sy)
      ..close();
    canvas.drawPath(winPath, windowPaint);

    // Accent bars on cargo box
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(10 * sx, 21 * sy, 16 * sx, 3 * sy),
        Radius.circular(1.5 * sx),
      ),
      amberPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(10 * sx, 27 * sy, 10 * sx, 2.5 * sy),
        Radius.circular(1.25 * sx),
      ),
      Paint()..color = DriverColors.primary.withValues(alpha: 0.16),
    );

    // Wheels
    final rimPaint = Paint()..color = DriverColors.primary;
    final hubPaint = Paint()..color = DriverColors.secondaryContainer;
    for (final cx in <double>[17 * sx, 49 * sx]) {
      canvas.drawCircle(Offset(cx, 43 * sy), 5 * sx, rimPaint);
      canvas.drawCircle(Offset(cx, 43 * sy), 2.2 * sx, hubPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Vector logistics illustration backdrop for D03 Walkthrough & D04 Login banner
/// so visuals look faithful to Stitch even completely offline.
class DriverFleetHeroArtwork extends StatelessWidget {
  const DriverFleetHeroArtwork({
    super.key,
    this.isBanner = false,
    this.slideIndex = 0,
  });

  final bool isBanner;
  final int slideIndex;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _FleetHeroPainter(
        isBanner: isBanner,
        slideIndex: slideIndex,
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _FleetHeroPainter extends CustomPainter {
  _FleetHeroPainter({
    required this.isBanner,
    required this.slideIndex,
  });

  final bool isBanner;
  final int slideIndex;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final skyColors = isBanner
        ? const <Color>[
            Color(0xFF1F4568),
            Color(0xFF0B3954),
            Color(0xFF002337),
          ]
        : slideIndex == 1
        ? const <Color>[
            Color(0xFFDCECFB),
            Color(0xFFF2F6FA),
          ]
        : slideIndex == 2
        ? const <Color>[
            Color(0xFFE1F5EE),
            Color(0xFFF5FAF8),
          ]
        : const <Color>[
            Color(0xFFD9E9F7),
            Color(0xFFF4F7FA),
          ];

    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: skyColors,
        ).createShader(rect),
    );

    // Subtle skyline blocks
    final cityPaint = Paint()
      ..color = isBanner
          ? Colors.white.withValues(alpha: 0.08)
          : DriverColors.primary.withValues(alpha: 0.07);
    final w = size.width;
    final h = size.height;
    canvas.drawRect(Rect.fromLTWH(w * 0.06, h * 0.16, w * 0.11, h * 0.50), cityPaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.19, h * 0.24, w * 0.09, h * 0.42), cityPaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.72, h * 0.18, w * 0.12, h * 0.48), cityPaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.86, h * 0.28, w * 0.08, h * 0.38), cityPaint);

    // Warm sun / hub glow
    canvas.drawCircle(
      Offset(w * 0.80, h * 0.24),
      h * 0.16,
      Paint()..color = DriverColors.secondaryContainer.withValues(alpha: isBanner ? 0.24 : 0.22),
    );

    // Road band
    final roadTop = h * 0.64;
    canvas.drawRect(
      Rect.fromLTWH(0, roadTop, w, h - roadTop),
      Paint()
        ..color = isBanner
            ? const Color(0xFF001827)
            : const Color(0xFF283A4B),
    );
    final dashPaint = Paint()
      ..color = DriverColors.secondaryContainer.withValues(alpha: 0.65)
      ..strokeWidth = 2.5;
    for (double x = 16; x < w; x += 34) {
      canvas.drawLine(
        Offset(x, roadTop + (h - roadTop) * 0.48),
        Offset(x + 18, roadTop + (h - roadTop) * 0.48),
        dashPaint,
      );
    }

    // Delivery truck silhouette
    final truckW = (w * 0.56).clamp(150.0, 240.0);
    final truckH = truckW * 0.46;
    final truckLeft = isBanner ? w * 0.40 : w * 0.14;
    final truckTop = roadTop - truckH + 10;

    // Cargo box
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(truckLeft, truckTop, truckW * 0.66, truckH * 0.78),
        const Radius.circular(6),
      ),
      Paint()..color = Colors.white,
    );
    // Brand stripe on cargo
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          truckLeft + truckW * 0.06,
          truckTop + truckH * 0.18,
          truckW * 0.36,
          truckH * 0.12,
        ),
        const Radius.circular(3),
      ),
      Paint()..color = DriverColors.primaryContainer,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          truckLeft + truckW * 0.06,
          truckTop + truckH * 0.35,
          truckW * 0.24,
          truckH * 0.08,
        ),
        const Radius.circular(3),
      ),
      Paint()..color = DriverColors.secondaryContainer,
    );

    // Cab
    final cabLeft = truckLeft + truckW * 0.68;
    final cabTop = truckTop + truckH * 0.18;
    final cabPath = Path()
      ..moveTo(cabLeft, cabTop)
      ..lineTo(cabLeft + truckW * 0.21, cabTop)
      ..lineTo(cabLeft + truckW * 0.29, cabTop + truckH * 0.32)
      ..lineTo(cabLeft + truckW * 0.29, truckTop + truckH * 0.78)
      ..lineTo(cabLeft, truckTop + truckH * 0.78)
      ..close();
    canvas.drawPath(
      cabPath,
      Paint()..color = DriverColors.primaryContainer,
    );

    // Windshield
    final windPath = Path()
      ..moveTo(cabLeft + truckW * 0.05, cabTop + truckH * 0.07)
      ..lineTo(cabLeft + truckW * 0.18, cabTop + truckH * 0.07)
      ..lineTo(cabLeft + truckW * 0.24, cabTop + truckH * 0.29)
      ..lineTo(cabLeft + truckW * 0.05, cabTop + truckH * 0.29)
      ..close();
    canvas.drawPath(
      windPath,
      Paint()..color = DriverColors.primaryFixed,
    );

    // Wheels
    final wheelY = truckTop + truckH * 0.80;
    for (final wx in <double>[
      truckLeft + truckW * 0.18,
      truckLeft + truckW * 0.54,
      cabLeft + truckW * 0.17,
    ]) {
      canvas.drawCircle(
        Offset(wx, wheelY),
        truckH * 0.14,
        Paint()..color = const Color(0xFF0F172A),
      );
      canvas.drawCircle(
        Offset(wx, wheelY),
        truckH * 0.06,
        Paint()..color = DriverColors.surfaceContainerHigh,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _FleetHeroPainter oldDelegate) {
    return oldDelegate.isBanner != isBanner ||
        oldDelegate.slideIndex != slideIndex;
  }
}
