import 'package:flutter/material.dart';

import '../controllers/driver_operations_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D26 - Driver Home (Online) Screen (Stitch ID: 0a01784f01e74ce7b273c291fa6eea44).
class D26DriverHomeOnlineScreen extends StatelessWidget {
  const D26DriverHomeOnlineScreen({
    super.key,
    required this.controller,
    this.onGoOffline,
    this.onIncomingJobOffer,
    this.onTabSelected,
    this.onOpenNotifications,
    this.onOpenProfile,
  });

  final DriverOperationsController controller;
  final VoidCallback? onGoOffline;
  final VoidCallback? onIncomingJobOffer;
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
                  isOnline: true,
                  onStatusTap: () {
                    controller.goOffline();
                    onGoOffline?.call();
                  },
                  onNotificationTap: onOpenNotifications,
                  onProfileTap: onOpenProfile,
                ),

                // Telemetry Status Row (exact Stitch D26.png)
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: const <Widget>[
                    DriverTagChip(
                      dotColor: DriverColors.emerald,
                      label: 'ONLINE MODE',
                      backgroundColor: Colors.white,
                      textColor: DriverColors.onSurface,
                    ),
                    DriverTagChip(
                      icon: Icons.satellite_alt_rounded,
                      label: 'High • 5G • 84%',
                      backgroundColor: Colors.white,
                      textColor: DriverColors.onSurfaceVariant,
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Live Dispatch Mesh Radar Canvas
                DriverRouteMapPreview(
                  height: 220,
                  isRadar: true,
                  overlayTopLeft: const DriverTagChip(
                    icon: Icons.radar_rounded,
                    label: 'Live Dispatch Mesh',
                    backgroundColor: Colors.white,
                    textColor: DriverColors.onSurface,
                  ),
                  overlayTopRight: InkWell(
                    onTap: () {
                      controller.goOffline();
                      onGoOffline?.call();
                    },
                    child: const DriverTagChip(
                      icon: Icons.power_settings_new_rounded,
                      label: 'Go Offline',
                      backgroundColor: Colors.white,
                      textColor: DriverColors.onSurface,
                    ),
                  ),
                  overlayBottom: DriverSurfaceCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Row(
                      children: <Widget>[
                        const Icon(
                          Icons.sync_rounded,
                          color: DriverColors.emeraldText,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'Matching Profile: Mini Truck Loads',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: DriverTypography.labelMd(
                                  color: DriverColors.onSurface,
                                ),
                              ),
                              Text(
                                '14 active consignments within sector',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: DriverTypography.labelSm(),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        const DriverTagChip(
                          label: '< 3m wait',
                          backgroundColor: DriverColors.primaryFixed,
                          textColor: DriverColors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Assigned Vehicle Card
                DriverSurfaceCard(
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: DriverColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.local_shipping_outlined,
                          color: DriverColors.primaryContainer,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Wrap(
                              spacing: 6,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: <Widget>[
                                Text(
                                  'Tata Ace Gold',
                                  style: DriverTypography.headlineSm(),
                                ),
                                const DriverTagChip(
                                  label: '1.5T',
                                  backgroundColor:
                                      DriverColors.slateContainerLow,
                                  textColor: DriverColors.onSurfaceVariant,
                                ),
                              ],
                            ),
                            Text(
                              'KA-01-AK-4829 • Peenya Industrial Hub',
                              style: DriverTypography.labelMd(),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.tune_rounded,
                        color: DriverColors.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Smart Route Filter Card
                DriverSurfaceCard(
                  color: DriverColors.surfaceContainerLow,
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: DriverColors.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.alt_route_rounded,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Wrap(
                              spacing: 6,
                              children: const <Widget>[
                                Text(
                                  'SMART ROUTE FILTER',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: DriverColors.primaryContainer,
                                  ),
                                ),
                                DriverTagChip(
                                  label: 'Active',
                                  backgroundColor: DriverColors.primaryFixed,
                                  textColor: DriverColors.primary,
                                ),
                              ],
                            ),
                            Text(
                              controller.activeCorridorFilter,
                              style: DriverTypography.headlineSm(),
                            ),
                            Text(
                              'Prioritizing drops along Outer Ring Rd corridor',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: DriverTypography.labelSm(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      OutlinedButton(
                        onPressed: () {
                          final next =
                              controller.activeCorridorFilter ==
                                  'Towards Whitefield Hub'
                              ? 'Peenya → Electronic City'
                              : 'Towards Whitefield Hub';
                          controller.setCorridorFilter(next);
                        },
                        child: const Text('Change'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Today's Shift Card
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: <Widget>[
                            Text(
                              "Today's Shift",
                              style: DriverTypography.headlineSm(),
                            ),
                            const DriverTagChip(
                              dotColor: DriverColors.emerald,
                              label: 'Live Payout',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: const <Widget>[
                          Expanded(
                            child: _ShiftMetric(
                              title: "TODAY'S EARNED",
                              value: '₹1,680',
                              sub: '+₹320 tip',
                              subColor: DriverColors.emeraldText,
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: _ShiftMetric(
                              title: 'TRIPS DONE',
                              value: '2',
                              sub: 'Target: 5 trips',
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: _ShiftMetric(
                              title: 'ONLINE HOURS',
                              value: '2h 15m',
                              sub: 'Break: 15m',
                              subColor: DriverColors.primaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Scanning Sectors Card
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: <Widget>[
                            const DriverTagChip(
                              dotColor: DriverColors.primaryContainer,
                              label: 'Scanning Sectors',
                              backgroundColor: Colors.transparent,
                              textColor: DriverColors.onSurface,
                            ),
                            Text(
                              'Updated real-time',
                              style: DriverTypography.labelSm(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Peenya Stage 2, Yeshwanthpur Yards & Rajajinagar Industrial Area',
                        style: DriverTypography.bodyMd(
                          color: DriverColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(9999),
                        child: const LinearProgressIndicator(
                          value: 0.68,
                          minHeight: 5,
                          backgroundColor: DriverColors.surfaceContainerLow,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            DriverColors.primaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Simulate / Receive Incoming Job Offer
                DriverActionButton(
                  label: 'View Incoming Job Offer (D27)',
                  backgroundColor: DriverColors.secondaryOrange,
                  foregroundColor: DriverColors.onSecondaryFixed,
                  trailingIcon: Icons.bolt_rounded,
                  onPressed: onIncomingJobOffer,
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _ShiftMetric extends StatelessWidget {
  const _ShiftMetric({
    required this.title,
    required this.value,
    required this.sub,
    this.subColor,
  });

  final String title;
  final String value;
  final String sub;
  final Color? subColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: DriverColors.slateSurface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: DriverTypography.labelSm().copyWith(fontSize: 10),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: DriverTypography.headlineSm().copyWith(
              fontFeatures: DriverTypography.tabularFigures,
            ),
          ),
          Text(
            sub,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: DriverTypography.labelSm(
              color: subColor ?? DriverColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
