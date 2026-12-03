import 'package:flutter/material.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';

/// Topology grid overlay matching the SVG `#fleet-grid` pattern in Stitch U01.
class CustomerSplashGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const double step = 40;
    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.07)
      ..strokeWidth = 0.8;
    final dotPaint = Paint()
      ..color = CustomerColors.secondaryContainer.withValues(alpha: 0.14);

    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }
    for (double x = 0; x <= size.width; x += step) {
      for (double y = 0; y <= size.height; y += step) {
        canvas.drawCircle(Offset(x, y), 1.5, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Vector emblem matching the Stitch U01 SVG truck + location beacon.
class CustomerSplashEmblem extends StatelessWidget {
  const CustomerSplashEmblem({
    super.key,
    required this.pulseAnimation,
    this.onTap,
  });

  final Animation<double> pulseAnimation;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 136,
        height: 136,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            // Ambient glow aura
            Container(
              width: 132,
              height: 132,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [
                    CustomerColors.secondaryContainer.withValues(alpha: 0.25),
                    CustomerColors.primaryFixed.withValues(alpha: 0.2),
                  ],
                ),
              ),
            ),
            // Glassmorphic shield
            Container(
              width: 128,
              height: 128,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.22),
                    Colors.white.withValues(alpha: 0.06),
                  ],
                ),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.14),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: AnimatedBuilder(
                animation: pulseAnimation,
                builder: (context, _) {
                  return CustomPaint(
                    painter: _TruckEmblemPainter(pulseAnimation.value),
                    size: const Size(92, 92),
                  );
                },
              ),
            ),
            // Top-right orange live beacon dot
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: CustomerColors.secondaryContainer,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: CustomerColors.secondaryFixed.withValues(
                        alpha: 0.7,
                      ),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TruckEmblemPainter extends CustomPainter {
  _TruckEmblemPainter(this.pulseValue);

  final double pulseValue;

  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 100.0;
    final double sy = size.height / 100.0;
    canvas.save();
    canvas.scale(sx, sy);

    // Pulsing pin beacon halo
    final haloPaint = Paint()
      ..color = CustomerColors.secondaryContainer.withValues(
        alpha: 0.18 + 0.12 * (1 - pulseValue),
      );
    canvas.drawCircle(const Offset(78, 22), 10 + 5 * pulseValue, haloPaint);

    // Location Pin
    final pinPath = Path()
      ..moveTo(78, 12)
      ..cubicTo(74.134, 12, 71, 15.134, 71, 19)
      ..cubicTo(71, 24.25, 78, 32, 78, 32)
      ..cubicTo(78, 32, 85, 24.25, 85, 19)
      ..cubicTo(85, 15.134, 81.866, 12, 78, 12)
      ..close();
    canvas.drawPath(pinPath, Paint()..color = CustomerColors.secondaryFixed);
    canvas.drawCircle(
      const Offset(78, 19),
      2.5,
      Paint()..color = CustomerColors.primaryContainer,
    );

    // Speed motion lines
    canvas.drawLine(
      const Offset(8, 36),
      const Offset(36, 36),
      Paint()
        ..color = CustomerColors.secondaryFixed
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      const Offset(3, 46),
      const Offset(28, 46),
      Paint()
        ..color = CustomerColors.secondaryContainer
        ..strokeWidth = 3.5
        ..strokeCap = StrokeCap.round,
    );
    for (final double dx in [10, 16, 22]) {
      canvas.drawLine(
        Offset(dx, 56),
        Offset(dx + 3, 56),
        Paint()
          ..color = CustomerColors.secondaryFixed
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round,
      );
    }

    // Cargo body
    final cargoRect = RRect.fromRectAndCorners(
      const Rect.fromLTWH(30, 32, 38, 30),
      topRight: const Radius.circular(4),
    );
    canvas.drawRRect(cargoRect, Paint()..color = Colors.white);

    // Ribbing lines
    final ribPaint = Paint()
      ..color = CustomerColors.primaryFixed
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (final double rx in [38, 46, 54, 62]) {
      canvas.drawLine(Offset(rx, 36), Offset(rx, 58), ribPaint);
    }

    // Tractor cab
    final cabPath = Path()
      ..moveTo(68, 42)
      ..lineTo(77.5, 42)
      ..quadraticBezierTo(80.2, 42, 81.5, 44.7)
      ..lineTo(85.5, 54.2)
      ..quadraticBezierTo(86, 55.4, 86, 56.6)
      ..lineTo(86, 62)
      ..lineTo(68, 62)
      ..close();
    canvas.drawPath(cabPath, Paint()..color = CustomerColors.secondaryFixed);

    // Windshield
    final windowPath = Path()
      ..moveTo(70, 45)
      ..lineTo(76.8, 45)
      ..quadraticBezierTo(78.2, 45, 78.9, 46.4)
      ..lineTo(81.5, 52)
      ..lineTo(70, 52)
      ..close();
    canvas.drawPath(windowPath, Paint()..color = CustomerColors.primary);

    // Chassis bar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(28, 62, 58, 4),
        const Radius.circular(2),
      ),
      Paint()..color = CustomerColors.onPrimaryContainer,
    );

    // 3 Wheels
    _drawWheel(canvas, const Offset(40, 67), CustomerColors.secondaryContainer);
    _drawWheel(canvas, const Offset(53, 67), CustomerColors.secondaryContainer);
    _drawWheel(canvas, const Offset(76, 67), CustomerColors.secondaryFixed);

    // Headlight beam
    final beamPath = Path()
      ..moveTo(86, 58)
      ..lineTo(98, 55)
      ..lineTo(98, 63)
      ..lineTo(86, 60)
      ..close();
    canvas.drawPath(
      beamPath,
      Paint()..color = CustomerColors.secondaryFixed.withValues(alpha: 0.85),
    );

    canvas.restore();
  }

  void _drawWheel(Canvas canvas, Offset center, Color rimColor) {
    canvas.drawCircle(
      center,
      7.5,
      Paint()..color = CustomerColors.onPrimaryFixed,
    );
    canvas.drawCircle(center, 4, Paint()..color = rimColor);
    canvas.drawCircle(center, 1.5, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant _TruckEmblemPainter oldDelegate) =>
      oldDelegate.pulseValue != pulseValue;
}
