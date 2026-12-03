import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D43 — My Fleet & Vehicles List.
class D43MyFleetVehiclesScreen extends StatelessWidget {
  const D43MyFleetVehiclesScreen({
    super.key,
    required this.controller,
    required this.onManageVehicle,
    required this.onAddVehicle,
    required this.onBack,
    required this.onSosTap,
    required this.onHelpTap,
    required this.onProfileTap,
  });

  final DriverOperationsController controller;
  final VoidCallback onManageVehicle;
  final VoidCallback onAddVehicle;
  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onHelpTap;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, _) {
        final bool primaryIsAce = controller.primaryVehicleIndex == 0;
        return DriverResponsiveScrollScaffold(
          appBar: DriverSubpageHeader(
            title: 'My Fleet & Vehicles',
            subtitle: '2 Registered Vehicles • 1 On Duty',
            showHelp: true,
            onBack: onBack,
            onSosTap: onSosTap,
            onHelpTap: onHelpTap,
            onProfileTap: onProfileTap,
          ),
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverSurfaceCard(
                  color: DriverColors.surfaceContainerLow,
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.info_outline_rounded,
                        color: DriverColors.primary,
                      ),
                      const SizedBox(width: DriverSpacing.s2),
                      Expanded(
                        child: Text(
                          'You can switch your active vehicle between trips when offline.',
                          style: DriverTypography.bodyMd(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  borderColor: primaryIsAce
                      ? DriverColors.primary
                      : DriverColors.borderSubtle,
                  borderWidth: primaryIsAce ? 1.5 : 1,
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
                              'Tata Ace Gold',
                              style: DriverTypography.headlineSm(),
                            ),
                            DriverTagChip(
                              label: primaryIsAce
                                  ? 'ACTIVE ON DUTY'
                                  : 'STANDBY',
                              backgroundColor: primaryIsAce
                                  ? DriverColors.emeraldSoft
                                  : DriverColors.surfaceContainerLow,
                              textColor: primaryIsAce
                                  ? DriverColors.emeraldText
                                  : DriverColors.onSurfaceVariant,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Mini Truck • Open Body • KA 01 AK 4829',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s2,
                        children: const <Widget>[
                          DriverTagChip(label: 'Max 750 kg'),
                          DriverTagChip(label: 'Diesel • 2022'),
                          DriverTagChip(label: '7.2ft × 4.9ft Deck'),
                          DriverTagChip(
                            label: '6/6 Docs Verified',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Text(
                        'Insurance renewal in 45 days (Dec 10, 2024)',
                        style: DriverTypography.labelMd(
                          color: DriverColors.amberText,
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: OutlinedButton(
                              onPressed: onManageVehicle,
                              child: const Text('Manage Specs & Docs'),
                            ),
                          ),
                          if (!primaryIsAce) ...<Widget>[
                            const SizedBox(width: DriverSpacing.s2),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () =>
                                    controller.switchPrimaryVehicle(0),
                                child: const Text('Set Active'),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  borderColor: !primaryIsAce
                      ? DriverColors.primary
                      : DriverColors.borderSubtle,
                  borderWidth: !primaryIsAce ? 1.5 : 1,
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
                              'Mahindra Bolero Maxi Truck',
                              style: DriverTypography.headlineSm(),
                            ),
                            DriverTagChip(
                              label: !primaryIsAce
                                  ? 'ACTIVE ON DUTY'
                                  : 'READY / IDLE',
                              backgroundColor: !primaryIsAce
                                  ? DriverColors.emeraldSoft
                                  : DriverColors.surfaceContainerLow,
                              textColor: !primaryIsAce
                                  ? DriverColors.emeraldText
                                  : DriverColors.onSurfaceVariant,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Pick-up • Closed Container • KA 04 MB 1288',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s2,
                        children: const <Widget>[
                          DriverTagChip(label: '1,200 kg Max'),
                          DriverTagChip(label: 'Diesel • 2021'),
                          DriverTagChip(
                            label: 'PUC Expiring in 4 Days',
                            backgroundColor: DriverColors.sosSoft,
                            textColor: DriverColors.sosText,
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: OutlinedButton(
                              onPressed: onManageVehicle,
                              child: const Text('Update PUC Doc'),
                            ),
                          ),
                          if (primaryIsAce) ...<Widget>[
                            const SizedBox(width: DriverSpacing.s2),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () =>
                                    controller.switchPrimaryVehicle(1),
                                child: const Text('Switch Active'),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  color: DriverColors.primaryFixed.withValues(alpha: 0.45),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Fleet Scale Rewards (+40% Orders)',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Own or manage multiple commercial vehicles? Add a 3-wheeler, tempo, or multi-axle truck to unlock bulk dispatch.',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      DriverActionButton(
                        label: '+ Register New Vehicle',
                        onPressed: onAddVehicle,
                        backgroundColor: DriverColors.primaryContainer,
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
