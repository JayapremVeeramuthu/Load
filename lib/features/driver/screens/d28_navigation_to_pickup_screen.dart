import 'package:flutter/material.dart';

import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D28 - Navigation to Pickup Screen (Stitch ID: 7e1535cc46bd425990cd28b886456349).
class D28NavigationToPickupScreen extends StatelessWidget {
  const D28NavigationToPickupScreen({
    super.key,
    this.onArrivedAtPickup,
    this.onOpenSos,
    this.onBack,
  });

  final VoidCallback? onArrivedAtPickup;
  final VoidCallback? onOpenSos;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      builder: (context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            DriverSubpageHeader(
              title: 'Active In Transit Navigation',
              subtitle: 'Trip Status',
              onBack: onBack,
              onSosTap: onOpenSos,
            ),

            // Turn-by-Turn Instruction Banner
            DriverSurfaceCard(
              color: DriverColors.primaryContainer,
              borderColor: DriverColors.primaryContainer,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.turn_right_rounded,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'In 400m • Turn Right',
                              style: DriverTypography.headlineMd(
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Tumkur Rd / Peenya 2nd Stage',
                              style: DriverTypography.labelMd(
                                color: DriverColors.primaryFixedDim,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const DriverTagChip(
                        icon: Icons.satellite_alt_rounded,
                        label: 'RTK High',
                        backgroundColor: DriverColors.emeraldSoft,
                        textColor: DriverColors.emeraldText,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: <Widget>[
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              const Icon(
                                Icons.check_circle_rounded,
                                size: 18,
                                color: DriverColors.tertiaryFixed,
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  'Lane Guidance: Use 2 Right Lanes',
                                  style: DriverTypography.labelMd(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '38 km/h • LIMIT 50',
                            style: DriverTypography.labelSm(
                              color: DriverColors.secondaryAmber,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Live Map & Traffic Notice
            DriverRouteMapPreview(
              height: 200,
              overlayTopLeft: const DriverTagChip(
                icon: Icons.warning_amber_rounded,
                label: 'Mild Slowdown at Toll',
                backgroundColor: DriverColors.amberSoft,
                textColor: DriverColors.amberText,
              ),
              overlayBottom: DriverSurfaceCard(
                padding: const EdgeInsets.all(10),
                child: SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '8 mins · 2.4 km',
                            style: DriverTypography.headlineSm(),
                          ),
                          Text(
                            'ETA 10:42 AM IST • Dock Bay 4B Gate 3',
                            style: DriverTypography.labelSm(),
                          ),
                        ],
                      ),
                      const DriverTagChip(
                        label: 'En Route to Pickup',
                        backgroundColor: DriverColors.primaryFixed,
                        textColor: DriverColors.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Destination Dock Details Card
            DriverSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(
                        Icons.warehouse_outlined,
                        color: DriverColors.primaryContainer,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'ABC Logistics Hub · Dock Bay 4B',
                          style: DriverTypography.headlineSm(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Gate 3 Commercial Vehicle Entrance, Peenya Ind. Area, Phase 2, Bengaluru, 560058',
                    style: DriverTypography.bodyMd().copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  const DriverTagChip(
                    icon: Icons.schedule_rounded,
                    label: 'Dock Window: Bay 4B • Consignor Ready',
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.lg),

            DriverActionButton(
              label: 'Arrived at Pickup (Verify OTP)',
              trailingIcon: Icons.pin_drop_rounded,
              onPressed: onArrivedAtPickup,
            ),
          ],
        );
      },
    );
  }
}
