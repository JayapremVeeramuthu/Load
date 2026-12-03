import 'package:flutter/material.dart';

import '../controllers/driver_operations_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D25 - Driver Home (Offline) Screen (Stitch ID: 9e5cf3dd5a174962b0865b1e6e639d45).
class D25DriverHomeOfflineScreen extends StatelessWidget {
  const D25DriverHomeOfflineScreen({
    super.key,
    required this.controller,
    this.onGoOnline,
    this.onTabSelected,
    this.onOpenNotifications,
    this.onOpenProfile,
  });

  final DriverOperationsController controller;
  final VoidCallback? onGoOnline;
  final ValueChanged<int>? onTabSelected;
  final VoidCallback? onOpenNotifications;
  final VoidCallback? onOpenProfile;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return DriverResponsiveScrollScaffold(
          bottomNavigationBar: DriverBottomNavBar(
            currentIndex: 0,
            onTap: (i) {
              controller.setActiveTab(i);
              onTabSelected?.call(i);
            },
          ),
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverDashboardHeader(
                  isOnline: false,
                  onStatusTap: () {
                    controller.goOnline();
                    onGoOnline?.call();
                  },
                  onNotificationTap: onOpenNotifications,
                  onProfileTap: onOpenProfile,
                ),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Good Morning, Ravi',
                            style: DriverTypography.headlineLg(),
                          ),
                          Text(
                            'Tata Ace Gold • KA-01-AK-4829',
                            style: DriverTypography.labelMd(),
                          ),
                        ],
                      ),
                    ),
                    const DriverTagChip(
                      dotColor: DriverColors.outline,
                      label: 'Offline',
                      backgroundColor: DriverColors.slateContainerLow,
                      textColor: DriverColors.onSurfaceVariant,
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.md),

                // Go Online Banner Card
                DriverSurfaceCard(
                  color: DriverColors.primaryContainer,
                  borderColor: DriverColors.primaryContainer,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.sensors_off_rounded,
                            color: DriverColors.secondaryAmber,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'You are currently Offline',
                              style: DriverTypography.headlineSm(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Turn online to start receiving high-paying freight dispatches and corporate bulk loads nearby.',
                        style: DriverTypography.labelMd(
                          color: DriverColors.primaryFixedDim,
                        ),
                      ),
                      const SizedBox(height: 14),
                      DriverActionButton(
                        label: 'Slide or Tap to Go Online',
                        backgroundColor: DriverColors.secondaryAmber,
                        foregroundColor: DriverColors.onSecondaryFixed,
                        trailingIcon: Icons.power_settings_new_rounded,
                        onPressed: () {
                          controller.goOnline();
                          onGoOnline?.call();
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      'Performance Overview',
                      style: DriverTypography.headlineSm(),
                    ),
                    Text('Today · Week 42', style: DriverTypography.labelMd()),
                  ],
                ),
                const SizedBox(height: 10),

                Row(
                  children: const <Widget>[
                    Expanded(
                      child: _StatTile(
                        label: "Today's Earnings",
                        value: '₹0',
                        sub: '0 Completed Trips',
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _StatTile(
                        label: 'Weekly Total',
                        value: '₹8,450',
                        sub: '14 Completed Trips',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: const <Widget>[
                    Expanded(
                      child: _StatTile(
                        label: 'Driver Rating',
                        value: '4.9 / 5.0',
                        sub: 'Star Partner',
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _StatTile(
                        label: 'On-Time SLA',
                        value: '98.2%',
                        sub: 'Verified SLA',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.md),

                // Daily Mission Card
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.military_tech_rounded,
                            color: DriverColors.primaryContainer,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Daily Mission • Fuel Bonus Target',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                          const DriverTagChip(
                            label: '+₹450',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Complete 3 trips before 10:00 PM today to claim extra fuel wallet allowance.',
                        style: DriverTypography.labelMd(),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: <Widget>[
                            Text('Progress', style: DriverTypography.labelSm()),
                            Text(
                              '0 of 3 Trips',
                              style: DriverTypography.labelSm(
                                color: DriverColors.primaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(9999),
                        child: const LinearProgressIndicator(
                          value: 0.08,
                          minHeight: 6,
                          backgroundColor: DriverColors.surfaceContainerLow,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            DriverColors.primaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // High Demand Corridors Card
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.local_fire_department_rounded,
                            color: DriverColors.secondaryOrange,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'High Demand Corridors',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                          const DriverTagChip(
                            label: 'Surge Live',
                            backgroundColor: DriverColors.amberSoft,
                            textColor: DriverColors.amberText,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Peenya & Whitefield Clusters • Peenya Industrial Area',
                        style: DriverTypography.labelMd(),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.sub,
  });

  final String label;
  final String value;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: DriverTypography.labelSm(),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: DriverTypography.headlineMd(
              color: DriverColors.onSurface,
            ).copyWith(fontFeatures: DriverTypography.tabularFigures),
          ),
          const SizedBox(height: 2),
          Text(
            sub,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: DriverTypography.labelSm(),
          ),
        ],
      ),
    );
  }
}
