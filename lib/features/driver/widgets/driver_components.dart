import 'package:flutter/material.dart';

import 'driver_theme.dart';

/// Overflow-safe responsive scaffold matching Stitch mobile viewports (390dp / 780px@2x)
/// while gracefully adapting to narrow 320dp screens, keyboards, and tablets.
class DriverResponsiveScrollScaffold extends StatelessWidget {
  const DriverResponsiveScrollScaffold({
    super.key,
    required this.builder,
    this.backgroundColor = DriverColors.surface,
    this.padding = const EdgeInsets.symmetric(
      horizontal: DriverSpacing.md,
      vertical: DriverSpacing.md,
    ),
    this.appBar,
    this.bottomNavigationBar,
    this.stickyBottomBar,
  });

  final Widget Function(BuildContext context, BoxConstraints viewport) builder;
  final Color backgroundColor;
  final EdgeInsetsGeometry padding;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? stickyBottomBar;

  @override
  Widget build(BuildContext context) {
    final PreferredSizeWidget? resolvedAppBar = appBar == null
        ? null
        : PreferredSize(
            preferredSize: Size.fromHeight(appBar!.preferredSize.height + 8),
            child: Container(
              color: backgroundColor,
              child: SafeArea(
                bottom: false,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        DriverSpacing.md,
                        DriverSpacing.sm,
                        DriverSpacing.md,
                        0,
                      ),
                      child: appBar,
                    ),
                  ),
                ),
              ),
            ),
          );

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: resolvedAppBar,
      bottomNavigationBar: bottomNavigationBar ?? stickyBottomBar,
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
                    constraints: const BoxConstraints(maxWidth: 440),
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
    required this.dotColor,
    this.backgroundColor = DriverColors.surfaceContainerLowest,
    this.textColor = DriverColors.onSurfaceVariant,
    this.borderColor,
    this.showShadow = true,
  });

  final String label;
  final Color dotColor;
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(9999),
        border: borderColor == null ? null : Border.all(color: borderColor!),
        boxShadow: showShadow
            ? <BoxShadow>[
                BoxShadow(
                  color: DriverColors.onSurface.withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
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
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DriverTypography.labelSm(
                color: textColor,
              ).copyWith(letterSpacing: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}

/// Full-width 56dp-tall primary CTA button (Amber on D02/D03, Purple on D04/D05).
class DriverActionButton extends StatelessWidget {
  const DriverActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.backgroundColor = DriverColors.primaryContainer,
    this.foregroundColor = DriverColors.onPrimary,
    this.trailingIcon = Icons.arrow_forward_rounded,
    this.isLoading = false,
    this.loadingLabel = 'Please wait...',
    this.disabledOpacity = 0.4,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData? trailingIcon;
  final bool isLoading;
  final String loadingLabel;
  final double disabledOpacity;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 160),
      opacity: enabled || isLoading ? 1.0 : disabledOpacity,
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(DriverSpacing.radiusXl),
        elevation: enabled ? 3 : 0,
        shadowColor: DriverColors.primary.withValues(alpha: 0.20),
        child: InkWell(
          onTap: enabled ? onPressed : null,
          borderRadius: BorderRadius.circular(DriverSpacing.radiusXl),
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
                      style: DriverTypography.labelLg(
                        color: foregroundColor,
                      ).copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  if (!isLoading && trailingIcon != null) ...<Widget>[
                    const SizedBox(width: 8),
                    Icon(trailingIcon, size: 20, color: foregroundColor),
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

/// Inline validation / error banner matching Stitch error tokens.
class DriverErrorBanner extends StatelessWidget {
  const DriverErrorBanner({super.key, required this.message, this.onDismiss});

  final String message;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: DriverColors.errorContainer,
        borderRadius: BorderRadius.circular(DriverSpacing.radiusCard),
        border: Border.all(color: DriverColors.error.withValues(alpha: 0.25)),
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
              style: DriverTypography.labelMd(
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

/// Exact Stitch D01 logo badge: #0B3954 container, top-right #FEA619 badge,
/// white cargo box, #FE932C cab, #500088 wheels and window.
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
              color: DriverColors.navyContainer,
              borderRadius: BorderRadius.circular(DriverSpacing.radiusCard),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: DriverColors.navyPrimary.withValues(alpha: 0.20),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Center(
              child: SizedBox(
                width: size * 0.58,
                height: size * 0.58,
                child: CustomPaint(painter: _StitchSplashTruckPainter()),
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: DriverColors.secondaryAmber,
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
                    color: DriverColors.navyContainer,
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

class _StitchSplashTruckPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 64;
    final sy = size.height / 64;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(6 * sx, 16 * sy, 34 * sx, 24 * sy),
        Radius.circular(3 * sx),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.96),
    );

    final amberPaint = Paint()..color = DriverColors.secondaryOrange;
    final cabPath = Path()
      ..moveTo(40 * sx, 22 * sy)
      ..lineTo(50.5 * sx, 22 * sy)
      ..quadraticBezierTo(53.0 * sx, 22 * sy, 54.2 * sx, 24.3 * sy)
      ..lineTo(58 * sx, 32 * sy)
      ..lineTo(58 * sx, 40 * sy)
      ..lineTo(40 * sx, 40 * sy)
      ..close();
    canvas.drawPath(cabPath, amberPaint);

    final purplePaint = Paint()..color = DriverColors.primary;
    final winPath = Path()
      ..moveTo(43 * sx, 25 * sy)
      ..lineTo(49.5 * sx, 25 * sy)
      ..quadraticBezierTo(51.0 * sx, 25 * sy, 51.6 * sx, 26.3 * sy)
      ..lineTo(53.8 * sx, 31 * sy)
      ..lineTo(43 * sx, 31 * sy)
      ..close();
    canvas.drawPath(winPath, purplePaint);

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
      Paint()..color = Colors.white.withValues(alpha: 0.50),
    );

    for (final cx in <double>[17 * sx, 49 * sx]) {
      canvas.drawCircle(Offset(cx, 43 * sy), 5 * sx, purplePaint);
      canvas.drawCircle(Offset(cx, 43 * sy), 2.2 * sx, amberPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Renders Stitch's network artwork when online and falls back seamlessly to a
/// crisp custom logistics illustration offline or in headless widget tests.
class DriverStitchNetworkArtwork extends StatelessWidget {
  const DriverStitchNetworkArtwork({
    super.key,
    this.imageUrl,
    this.isBanner = false,
    this.slideIndex = 0,
  });

  final String? imageUrl;
  final bool isBanner;
  final int slideIndex;

  @override
  Widget build(BuildContext context) {
    final fallback = CustomPaint(
      painter: _DriverVectorFallbackPainter(
        isBanner: isBanner,
        slideIndex: slideIndex,
      ),
      child: const SizedBox.expand(),
    );

    if (imageUrl == null || imageUrl!.isEmpty) {
      return fallback;
    }

    return Image.network(
      imageUrl!,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return fallback;
      },
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}

class _DriverVectorFallbackPainter extends CustomPainter {
  _DriverVectorFallbackPainter({
    required this.isBanner,
    required this.slideIndex,
  });

  final bool isBanner;
  final int slideIndex;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final skyColors = isBanner
        ? const <Color>[Color(0xFF803ABD), Color(0xFF500088)]
        : slideIndex == 1
        ? const <Color>[Color(0xFFE8EEFF), Color(0xFFF8F9FF)]
        : slideIndex == 2
        ? const <Color>[Color(0xFFE3F7EE), Color(0xFFF6FBF8)]
        : const <Color>[Color(0xFFE2EBF6), Color(0xFFF4F7FB)];

    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: skyColors,
        ).createShader(rect),
    );

    final w = size.width;
    final h = size.height;
    final cityPaint = Paint()
      ..color = isBanner
          ? Colors.white.withValues(alpha: 0.10)
          : DriverColors.navyContainer.withValues(alpha: 0.08);
    canvas.drawRect(
      Rect.fromLTWH(w * 0.06, h * 0.18, w * 0.11, h * 0.48),
      cityPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(w * 0.74, h * 0.16, w * 0.13, h * 0.50),
      cityPaint,
    );

    canvas.drawCircle(
      Offset(w * 0.80, h * 0.24),
      h * 0.16,
      Paint()
        ..color = DriverColors.secondaryAmber.withValues(
          alpha: isBanner ? 0.26 : 0.24,
        ),
    );

    final roadTop = h * 0.64;
    canvas.drawRect(
      Rect.fromLTWH(0, roadTop, w, h - roadTop),
      Paint()
        ..color = isBanner ? const Color(0xFF2D0050) : const Color(0xFF283A4B),
    );

    final truckW = (w * 0.54).clamp(140.0, 230.0);
    final truckH = truckW * 0.45;
    final truckLeft = isBanner ? w * 0.42 : w * 0.16;
    final truckTop = roadTop - truckH + 10;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(truckLeft, truckTop, truckW * 0.66, truckH * 0.78),
        const Radius.circular(6),
      ),
      Paint()..color = Colors.white,
    );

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
      Paint()
        ..color = isBanner
            ? DriverColors.primaryContainer
            : DriverColors.navyContainer,
    );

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
        Paint()..color = DriverColors.secondaryOrange,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DriverVectorFallbackPainter oldDelegate) {
    return oldDelegate.isBanner != isBanner ||
        oldDelegate.slideIndex != slideIndex;
  }
}
