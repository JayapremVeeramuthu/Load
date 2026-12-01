import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/driver_theme.dart';
import '../widgets/driver_components.dart';

/// D01 - Driver Splash Screen (copied from Stitch D01 design).
class D01DriverSplashScreen extends StatefulWidget {
  const D01DriverSplashScreen({
    super.key,
    this.appVersion = 'v1.0.0',
    this.onCompleted,
    this.autoAdvance = true,
    this.stepDuration = const Duration(milliseconds: 500),
  });

  final String appVersion;
  final VoidCallback? onCompleted;
  final bool autoAdvance;
  final Duration stepDuration;

  @override
  State<D01DriverSplashScreen> createState() => _D01DriverSplashScreenState();
}

class _D01DriverSplashScreenState extends State<D01DriverSplashScreen> {
  static const List<({int percent, String status})> _steps =
      <({int percent, String status})>[
    (percent: 28, status: 'Syncing vehicle telemetry...'),
    (percent: 64, status: 'Loading active route manifest...'),
    (percent: 92, status: 'Verifying dispatch link...'),
    (percent: 100, status: 'Ready for dispatch'),
  ];

  int _stepIndex = 0;
  Timer? _stepTimer;
  Timer? _completeTimer;

  @override
  void initState() {
    super.initState();
    if (widget.autoAdvance) {
      _startSequence();
    } else {
      _stepIndex = _steps.length - 1;
    }
  }

  void _startSequence() {
    _stepTimer = Timer.periodic(widget.stepDuration, (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_stepIndex < _steps.length - 1) {
        setState(() {
          _stepIndex++;
        });
      } else {
        timer.cancel();
        _completeTimer = Timer(const Duration(milliseconds: 350), () {
          if (mounted) {
            widget.onCompleted?.call();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _stepTimer?.cancel();
    _completeTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final current = _steps[_stepIndex];
    final version = widget.appVersion;

    return DriverResponsiveScrollScaffold(
      padding: const EdgeInsets.symmetric(
        horizontal: DriverSpacing.md,
        vertical: DriverSpacing.xl,
      ),
      builder: (context, constraints) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            const DriverStatusPill(
              label: 'Fleet Network Ready',
              dotColor: DriverColors.secondaryContainer,
              backgroundColor: DriverColors.surfaceContainerLow,
              showShadow: false,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: DriverSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const DriverSplashLogoBadge(size: 112),
                  const SizedBox(height: DriverSpacing.lg),
                  Text(
                    'FreightGo Driver',
                    textAlign: TextAlign.center,
                    style: DriverTypography.displayLgMobile,
                  ),
                  const SizedBox(height: DriverSpacing.xs),
                  Text(
                    'High-Precision Fleet & Load Dispatch',
                    textAlign: TextAlign.center,
                    style: DriverTypography.bodyMd,
                  ),
                ],
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          current.status,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: DriverTypography.labelSm,
                        ),
                      ),
                      const SizedBox(width: DriverSpacing.sm),
                      Text(
                        '${current.percent}%',
                        style: DriverTypography.labelSm.copyWith(
                          color: DriverColors.primary,
                          fontFeatures: DriverTypography.tabularFigures,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: DriverSpacing.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(9999),
                    child: TweenAnimationBuilder<double>(
                      duration: const Duration(milliseconds: 280),
                      curve: Curves.easeOut,
                      tween: Tween<double>(
                        begin: 0,
                        end: current.percent / 100.0,
                      ),
                      builder: (context, value, _) {
                        return LinearProgressIndicator(
                          value: value,
                          minHeight: 6,
                          backgroundColor: DriverColors.surfaceContainerHighest,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            DriverColors.primary,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.sm),
                  Text(
                    version,
                    style: DriverTypography.labelSm,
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
