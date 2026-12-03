import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D10 - Selfie Liveness Screen (Stitch ID: 8cef4a53437c42b1b22a538b4055f33f).
class D10SelfieLivenessScreen extends StatelessWidget {
  const D10SelfieLivenessScreen({
    super.key,
    required this.controller,
    this.onVerified,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final VoidCallback? onVerified;
  final VoidCallback? onBack;

  static const List<String> _prompts = <String>[
    'Turn head slowly to the left',
    'Look straight into the camera & blink twice',
    'Hold still for biometric liveness match',
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final captured = controller.selfieCaptured;
        final prompt = _prompts[controller.livenessPromptIndex];

        return DriverResponsiveScrollScaffold(
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverOnboardingHeader(
                  title: 'Biometric Liveness',
                  onBack: onBack,
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: const <Widget>[
                    DriverTagChip(
                      label: 'Step 2 of 8 • Biometric Liveness',
                      backgroundColor: DriverColors.primaryFixed,
                      textColor: DriverColors.primary,
                    ),
                    DriverTagChip(
                      icon: Icons.lock_outline_rounded,
                      label: 'Encrypted Session',
                      backgroundColor: DriverColors.emeraldSoft,
                      textColor: DriverColors.emeraldText,
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Take a driver selfie',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: 6),
                Text(
                  'Position your face inside the oval frame. This will be verified against your official Driving Licence and Aadhaar biometrics.',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.lg),

                // Camera Oval Frame
                Container(
                  padding: const EdgeInsets.all(DriverSpacing.md),
                  decoration: BoxDecoration(
                    color: DriverColors.onSurface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Flexible(
                            child: DriverTagChip(
                              label: captured
                                  ? 'Liveness Verified • 99% Match'
                                  : 'Lighting OK • Face in frame',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const DriverTagChip(
                            icon: Icons.videocam_rounded,
                            label: 'LIVE',
                            backgroundColor: DriverColors.sosCrimson,
                            textColor: Colors.white,
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        width: 170,
                        height: 215,
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(100),
                          color: Colors.white.withValues(alpha: 0.08),
                          border: Border.all(
                            color: captured
                                ? DriverColors.emerald
                                : DriverColors.secondaryAmber,
                            width: 3,
                          ),
                        ),
                        child: Icon(
                          captured
                              ? Icons.verified_user_rounded
                              : Icons.face_retouching_natural_rounded,
                          size: 84,
                          color: captured
                              ? DriverColors.emerald
                              : Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        captured ? 'Biometric Liveness Passed' : prompt,
                        textAlign: TextAlign.center,
                        style: DriverTypography.headlineSm(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // 3 Guidance Cards
                Row(
                  children: const <Widget>[
                    Expanded(
                      child: _GuidePill(
                        icon: Icons.light_mode_outlined,
                        title: 'Good Light',
                        sub: 'No back glare',
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: _GuidePill(
                        icon: Icons.face_retouching_off_outlined,
                        title: 'No Covers',
                        sub: 'Remove cap/mask',
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: _GuidePill(
                        icon: Icons.center_focus_strong_outlined,
                        title: 'Hold Still',
                        sub: 'Eye level view',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.md),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    TextButton.icon(
                      onPressed: controller.resetSelfie,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Reset'),
                    ),
                    TextButton.icon(
                      onPressed: controller.resetSelfie,
                      icon: const Icon(Icons.flip_camera_ios_outlined),
                      label: const Text('Flip'),
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.sm),

                DriverActionButton(
                  label: captured
                      ? 'Continue to Aadhaar & PAN'
                      : 'Capture & Verify Liveness',
                  trailingIcon: Icons.verified_rounded,
                  onPressed: () {
                    if (!captured) {
                      controller.captureSelfie();
                    } else {
                      onVerified?.call();
                    }
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const Icon(
                      Icons.verified_user_outlined,
                      size: 16,
                      color: DriverColors.primaryContainer,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        '256-bit encrypted biometric sync with UIDAI / DigiLocker',
                        textAlign: TextAlign.center,
                        style: DriverTypography.labelSm(),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _GuidePill extends StatelessWidget {
  const _GuidePill({
    required this.icon,
    required this.title,
    required this.sub,
  });

  final IconData icon;
  final String title;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Column(
        children: <Widget>[
          Icon(icon, color: DriverColors.primaryContainer, size: 22),
          const SizedBox(height: 4),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: DriverTypography.labelMd(color: DriverColors.onSurface),
          ),
          Text(
            sub,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: DriverTypography.labelSm(),
          ),
        ],
      ),
    );
  }
}
