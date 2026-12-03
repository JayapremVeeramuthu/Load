import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D07 - App Permissions Screen (Stitch ID: 4845c1a7510e4137adbb579e61cd58ad).
class D07PermissionsScreen extends StatelessWidget {
  const D07PermissionsScreen({
    super.key,
    required this.controller,
    this.onContinue,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final VoidCallback? onContinue;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return DriverResponsiveScrollScaffold(
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverOnboardingHeader(
                  title: 'Personal Profile Setup',
                  onBack: onBack,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    const Flexible(
                      child: DriverTagChip(
                        label: 'MANDATORY PERMISSIONS',
                        backgroundColor: DriverColors.primaryFixed,
                        textColor: DriverColors.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('Step 3 of 4', style: DriverTypography.labelMd()),
                  ],
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'App permissions',
                  style: DriverTypography.displayLgMobile(),
                ),

                // Location Policy Callout
                DriverSurfaceCard(
                  color: DriverColors.surfaceContainerLow,
                  borderColor: DriverColors.primaryFixedDim,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Icon(
                        Icons.near_me_rounded,
                        color: DriverColors.primaryContainer,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Location Access Policy',
                              style: DriverTypography.labelLg(
                                color: DriverColors.primary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Setting location to "Always Allow" is mandatory to receive nearby high-value freight alerts.',
                              style: DriverTypography.labelMd(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                _PermissionTile(
                  icon: Icons.location_on_rounded,
                  title: 'Location Access',
                  requirement: 'Required (Always Allow)',
                  footerBadge: 'Active Telemetry Encrypted',
                  granted: controller.isPermissionGranted('location'),
                  onAllow: () => controller.grantPermission('location'),
                ),
                const SizedBox(height: 10),
                _PermissionTile(
                  icon: Icons.notifications_active_rounded,
                  title: 'Sound Alerts',
                  requirement: 'Required',
                  granted: controller.isPermissionGranted('notifications'),
                  onAllow: () => controller.grantPermission('notifications'),
                ),
                const SizedBox(height: 10),
                _PermissionTile(
                  icon: Icons.photo_camera_rounded,
                  title: 'Proof of Delivery',
                  requirement: 'Required',
                  granted: controller.isPermissionGranted('camera'),
                  onAllow: () => controller.grantPermission('camera'),
                ),
                const SizedBox(height: 10),
                _PermissionTile(
                  icon: Icons.battery_charging_full_rounded,
                  title: 'Background Battery',
                  requirement: 'Recommended',
                  granted: controller.isPermissionGranted('battery'),
                  onAllow: () => controller.grantPermission('battery'),
                ),
                const SizedBox(height: 10),
                _PermissionTile(
                  icon: Icons.layers_rounded,
                  title: 'Floating Order Heads',
                  requirement: 'Optional',
                  granted: controller.isPermissionGranted('overlay'),
                  onAllow: () => controller.grantPermission('overlay'),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  color: DriverColors.slateContainerLow,
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.lock_outline_rounded,
                        size: 18,
                        color: DriverColors.primaryContainer,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'All telemetry is safeguarded under Transport Grade Compliance. No personal calls or browsing data are accessed.',
                          style: DriverTypography.labelSm(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.lg),

                DriverActionButton(
                  label: 'Allow All & Continue',
                  onPressed: () {
                    controller.grantAllPermissions();
                    onContinue?.call();
                  },
                ),
                const SizedBox(height: 8),
                Text(
                  'Manage permissions individually in Settings',
                  textAlign: TextAlign.center,
                  style: DriverTypography.labelSm(),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _PermissionTile extends StatelessWidget {
  const _PermissionTile({
    required this.icon,
    required this.title,
    required this.requirement,
    this.footerBadge,
    required this.granted,
    required this.onAllow,
  });

  final IconData icon;
  final String title;
  final String requirement;
  final String? footerBadge;
  final bool granted;
  final VoidCallback onAllow;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: granted
                      ? DriverColors.emeraldSoft
                      : DriverColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: granted
                      ? DriverColors.emeraldText
                      : DriverColors.primaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(title, style: DriverTypography.headlineSm()),
                    Text(requirement, style: DriverTypography.labelSm()),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (granted)
                const DriverTagChip(
                  icon: Icons.check_circle_rounded,
                  label: 'Allowed',
                  backgroundColor: DriverColors.emeraldSoft,
                  textColor: DriverColors.emeraldText,
                )
              else
                OutlinedButton(
                  onPressed: onAllow,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: DriverColors.primaryContainer,
                    side: const BorderSide(
                      color: DriverColors.primaryContainer,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Allow'),
                ),
            ],
          ),
          if (footerBadge != null) ...<Widget>[
            const SizedBox(height: 10),
            DriverTagChip(
              icon: Icons.shield_outlined,
              label: footerBadge!,
              backgroundColor: DriverColors.surfaceContainerLow,
              textColor: DriverColors.primary,
            ),
          ],
        ],
      ),
    );
  }
}
