import 'package:flutter/material.dart';

import 'driver_theme.dart';

/// Onboarding top bar matching Stitch D06, D08, D09-D21:
/// Back arrow + title + rounded #6B21A8 profile badge.
class DriverOnboardingHeader extends StatelessWidget {
  const DriverOnboardingHeader({
    super.key,
    this.title = 'Personal Profile Setup',
    this.onBack,
    this.onProfileTap,
  });

  final String title;
  final VoidCallback? onBack;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DriverSpacing.md),
      child: Row(
        children: <Widget>[
          IconButton(
            onPressed: onBack ?? () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: DriverColors.onSurface,
            ),
            tooltip: 'Back',
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DriverTypography.headlineSm(color: DriverColors.onSurface),
            ),
          ),
          const SizedBox(width: DriverSpacing.sm),
          InkWell(
            onTap: onProfileTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: DriverColors.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.person_outline_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Home / Dispatch header matching Stitch D25, D26, D27:
/// Purple person avatar + `UNIT #842 / Home` + Online/Offline pill + Bell.
class DriverDashboardHeader extends StatelessWidget {
  const DriverDashboardHeader({
    super.key,
    required this.isOnline,
    this.unitLabel = 'UNIT #842',
    this.title = 'Home',
    this.onStatusTap,
    this.onNotificationTap,
    this.onProfileTap,
  });

  final bool isOnline;
  final String unitLabel;
  final String title;
  final VoidCallback? onStatusTap;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DriverSpacing.md),
      child: Row(
        children: <Widget>[
          InkWell(
            onTap: onProfileTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: DriverColors.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.account_circle_outlined,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  unitLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DriverTypography.labelSm().copyWith(
                    letterSpacing: 0.6,
                  ),
                ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DriverTypography.headlineSm(),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: onStatusTap,
            borderRadius: BorderRadius.circular(9999),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: isOnline
                    ? DriverColors.emeraldSoft
                    : DriverColors.slateContainerLow,
                borderRadius: BorderRadius.circular(9999),
                border: Border.all(
                  color: isOnline
                      ? DriverColors.emerald.withValues(alpha: 0.35)
                      : DriverColors.borderSubtle,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: isOnline
                          ? DriverColors.emerald
                          : DriverColors.outline,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    isOnline ? 'Online' : 'Offline',
                    style: DriverTypography.labelSm(
                      color: isOnline
                          ? DriverColors.emeraldText
                          : DriverColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          IconButton(
            onPressed: onNotificationTap,
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: DriverColors.onSurface,
            ),
            tooltip: 'Notifications',
          ),
        ],
      ),
    );
  }
}

/// Subpage header matching Stitch D28-D33, D35-D37, D40-D50:
/// Back arrow + title + optional crimson SOS pill + help + profile badge.
class DriverSubpageHeader extends StatelessWidget
    implements PreferredSizeWidget {
  const DriverSubpageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showSos = true,
    this.showHelp = false,
    this.onBack,
    this.onSosTap,
    this.onHelpTap,
    this.onProfileTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(72);

  final String title;
  final String? subtitle;
  final bool showSos;
  final bool showHelp;
  final VoidCallback? onBack;
  final VoidCallback? onSosTap;
  final VoidCallback? onHelpTap;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DriverSpacing.md),
      child: Row(
        children: <Widget>[
          IconButton(
            onPressed: onBack ?? () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: DriverColors.onSurface,
            ),
            tooltip: 'Back',
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: DriverTypography.labelSm(),
                  ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DriverTypography.headlineSm(),
                ),
              ],
            ),
          ),
          if (showSos) ...<Widget>[
            const SizedBox(width: 6),
            InkWell(
              onTap: onSosTap,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: DriverColors.sosCrimson,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const Icon(
                      Icons.sos_rounded,
                      size: 15,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'SOS',
                      style: DriverTypography.labelSm(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ],
          if (showHelp)
            IconButton(
              onPressed: onHelpTap,
              icon: const Icon(
                Icons.help_outline_rounded,
                color: DriverColors.onSurfaceVariant,
              ),
              tooltip: 'Help',
            ),
          const SizedBox(width: 4),
          InkWell(
            onTap: onProfileTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: DriverColors.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.person_outline_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tab header matching Stitch D34, D38, D39, D51.
class DriverTabHeader extends StatelessWidget implements PreferredSizeWidget {
  const DriverTabHeader({
    super.key,
    required this.title,
    this.showOnlineDot = true,
    this.onNotificationTap,
    this.onProfileTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(68);

  final String title;
  final bool showOnlineDot;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DriverSpacing.md),
      child: Row(
        children: <Widget>[
          if (showOnlineDot) ...<Widget>[
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: DriverColors.emerald,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DriverTypography.headlineSm(),
            ),
          ),
          IconButton(
            onPressed: onNotificationTap,
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: DriverColors.onSurface,
            ),
          ),
          InkWell(
            onTap: onProfileTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: DriverColors.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.person_outline_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 4-tab Driver bottom navigation matching Stitch D26, D27, D34.
class DriverBottomNavBar extends StatelessWidget {
  const DriverBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex.clamp(0, 3),
      onDestinationSelected: onTap,
      backgroundColor: DriverColors.surfaceContainerLowest,
      indicatorColor: DriverColors.primaryFixed,
      elevation: 4,
      destinations: const <NavigationDestination>[
        NavigationDestination(
          icon: Icon(Icons.local_shipping_outlined),
          selectedIcon: Icon(
            Icons.local_shipping_rounded,
            color: DriverColors.primaryContainer,
          ),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.receipt_long_outlined),
          selectedIcon: Icon(
            Icons.receipt_long_rounded,
            color: DriverColors.primaryContainer,
          ),
          label: 'Orders',
        ),
        NavigationDestination(
          icon: Icon(Icons.account_balance_wallet_outlined),
          selectedIcon: Icon(
            Icons.account_balance_wallet_rounded,
            color: DriverColors.primaryContainer,
          ),
          label: 'Earnings',
        ),
        NavigationDestination(
          icon: Icon(Icons.manage_accounts_outlined),
          selectedIcon: Icon(
            Icons.manage_accounts_rounded,
            color: DriverColors.primaryContainer,
          ),
          label: 'Profile',
        ),
      ],
    );
  }
}

/// Standard white Stitch card (`12px` radius, `1px` `#E2E8F0` border, `16px` pad).
class DriverSurfaceCard extends StatelessWidget {
  const DriverSurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(DriverSpacing.md),
    this.color = DriverColors.surfaceContainerLowest,
    this.borderColor = DriverColors.borderSubtle,
    this.borderWidth = 1.0,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final Color borderColor;
  final double borderWidth;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final BorderSide side = borderColor == Colors.transparent
        ? BorderSide.none
        : BorderSide(color: borderColor, width: borderWidth);

    final Widget content = SizedBox(
      width: double.infinity,
      child: Padding(padding: padding, child: child),
    );

    return Material(
      color: color,
      elevation: 0.5,
      shadowColor: DriverColors.onSurface.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DriverSpacing.radiusCard),
        side: side,
      ),
      clipBehavior: Clip.antiAlias,
      child: onTap == null ? content : InkWell(onTap: onTap, child: content),
    );
  }
}

/// Tinted full-radius badge matching Stitch semantic pills.
class DriverTagChip extends StatelessWidget {
  const DriverTagChip({
    super.key,
    required this.label,
    this.backgroundColor = DriverColors.primaryFixed,
    this.textColor = DriverColors.primary,
    this.icon,
    this.dotColor,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;
  final IconData? icon;
  final Color? dotColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (dotColor != null) ...<Widget>[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          if (icon != null) ...<Widget>[
            Icon(icon, size: 14, color: textColor),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DriverTypography.labelSm(color: textColor),
            ),
          ),
        ],
      ),
    );
  }
}

/// Clean Bengaluru corridor / dispatch radar canvas matching Stitch D26/D27/D28/D31.
class DriverRouteMapPreview extends StatelessWidget {
  const DriverRouteMapPreview({
    super.key,
    this.height = 190,
    this.isRadar = false,
    this.overlayTopLeft,
    this.overlayTopRight,
    this.overlayBottom,
  });

  final double height;
  final bool isRadar;
  final Widget? overlayTopLeft;
  final Widget? overlayTopRight;
  final Widget? overlayBottom;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(DriverSpacing.radiusCard),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            CustomPaint(painter: _MapCanvasPainter(isRadar: isRadar)),
            if (overlayTopLeft != null)
              Positioned(top: 12, left: 12, child: overlayTopLeft!),
            if (overlayTopRight != null)
              Positioned(top: 12, right: 12, child: overlayTopRight!),
            if (overlayBottom != null)
              Positioned(
                left: 12,
                right: 12,
                bottom: 12,
                child: overlayBottom!,
              ),
          ],
        ),
      ),
    );
  }
}

class _MapCanvasPainter extends CustomPainter {
  _MapCanvasPainter({required this.isRadar});

  final bool isRadar;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isRadar
              ? const <Color>[Color(0xFFE5DBFA), Color(0xFFD5E3FF)]
              : const <Color>[Color(0xFFE9F2EC), Color(0xFFE7EFFA)],
        ).createShader(rect),
    );

    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.55)
      ..strokeWidth = 1.2;
    for (double x = 24; x < size.width; x += 36) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 24; y < size.height; y += 36) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final cx = size.width * 0.5;
    final cy = size.height * 0.48;

    if (isRadar) {
      for (final r in <double>[78, 52, 28]) {
        canvas.drawCircle(
          Offset(cx, cy),
          r,
          Paint()
            ..color = DriverColors.primaryContainer.withValues(alpha: 0.14)
            ..style = PaintingStyle.fill,
        );
        canvas.drawCircle(
          Offset(cx, cy),
          r,
          Paint()
            ..color = DriverColors.primaryContainer.withValues(alpha: 0.35)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2,
        );
      }
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(cx, cy), width: 42, height: 42),
          const Radius.circular(10),
        ),
        Paint()..color = DriverColors.primaryContainer,
      );
    } else {
      final routePath = Path()
        ..moveTo(size.width * 0.16, size.height * 0.72)
        ..quadraticBezierTo(
          size.width * 0.44,
          size.height * 0.25,
          size.width * 0.84,
          size.height * 0.36,
        );
      canvas.drawPath(
        routePath,
        Paint()
          ..color = DriverColors.primaryContainer
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4.5
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawCircle(
        Offset(size.width * 0.16, size.height * 0.72),
        7,
        Paint()..color = DriverColors.primary,
      );
      canvas.drawCircle(
        Offset(size.width * 0.84, size.height * 0.36),
        7,
        Paint()..color = DriverColors.secondaryOrange,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _MapCanvasPainter oldDelegate) =>
      oldDelegate.isRadar != isRadar;
}
