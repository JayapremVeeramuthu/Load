import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D16 - Vehicle Documents Screen (Stitch ID: 9bc6c29cfa24482ca06099db61ee38e8).
class D16VehicleDocumentsScreen extends StatelessWidget {
  const D16VehicleDocumentsScreen({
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
        final renewed = controller.insuranceRenewed;

        return DriverResponsiveScrollScaffold(
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverOnboardingHeader(
                  title: 'Vehicle Documents',
                  onBack: onBack,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: DriverTagChip(
                    icon: Icons.verified_user_outlined,
                    label: 'Step 6 of 8 • Statutory Compliance',
                    backgroundColor: DriverColors.primaryFixed,
                    textColor: DriverColors.primary,
                  ),
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Vehicle documents',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: 6),
                Text(
                  'Upload mandatory statutory certificates required by regional transport authorities to dispatch commercial loads.',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Compliance Health Card
                DriverSurfaceCard(
                  color: DriverColors.primaryContainer,
                  borderColor: DriverColors.primaryContainer,
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Compliance Health',
                              style: DriverTypography.headlineSm(
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              renewed
                                  ? '6 of 6 active • Ready for dispatch'
                                  : '5 of 6 active • 1 Action Required',
                              style: DriverTypography.labelMd(
                                color: DriverColors.primaryFixedDim,
                              ),
                            ),
                          ],
                        ),
                      ),
                      DriverTagChip(
                        label: renewed ? '100%' : '83%',
                        backgroundColor: DriverColors.secondaryAmber,
                        textColor: DriverColors.onSecondaryFixed,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                const _DocItemCard(
                  icon: Icons.badge_outlined,
                  title: 'Registration Certificate (RC)',
                  subtitle: 'RC No: KA-01-AK-4829 • Expires 13 Oct 2026',
                  status: 'Verified via Vahan',
                  isWarning: false,
                ),
                const SizedBox(height: 10),
                _DocItemCard(
                  icon: Icons.health_and_safety_outlined,
                  title: 'Commercial Insurance',
                  subtitle: 'HDFC ERGO Comprehensive • Policy: COMM-984210-24',
                  status: renewed ? 'Renewed & Active' : 'Expiring in 28 days',
                  isWarning: !renewed,
                  actionLabel: renewed ? null : 'Upload Renewal Policy',
                  onAction: controller.renewInsuranceDoc,
                ),
                const SizedBox(height: 10),
                const _DocItemCard(
                  icon: Icons.co2_rounded,
                  title: 'Pollution Under Control (PUC)',
                  subtitle: 'Cert: PUC/BLR/2024/991 • Expires 14 Nov 2025',
                  status: 'Valid',
                  isWarning: false,
                ),
                const SizedBox(height: 10),
                const _DocItemCard(
                  icon: Icons.car_repair_outlined,
                  title: 'Fitness Certificate (FC)',
                  subtitle: 'FC No: BLR-CENTRAL-FC-2023 • Expires 12 Oct 2026',
                  status: 'Valid',
                  isWarning: false,
                ),
                const SizedBox(height: 10),
                const _DocItemCard(
                  icon: Icons.local_shipping_outlined,
                  title: 'Goods Carrier Permit',
                  subtitle:
                      'Karnataka State Goods Carrier • Expires 08 Jan 2029',
                  status: 'Uploaded',
                  isWarning: false,
                ),
                const SizedBox(height: 10),
                const _DocItemCard(
                  icon: Icons.toll_outlined,
                  title: 'FASTag & Road Tax',
                  subtitle: 'Linked to Bank / Active RFID',
                  status: 'Active',
                  isWarning: false,
                ),
                const SizedBox(height: DriverSpacing.lg),

                DriverActionButton(
                  label: 'Save Documents & Continue',
                  onPressed: () {
                    controller.markStepCompleted(6);
                    onContinue?.call();
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _DocItemCard extends StatelessWidget {
  const _DocItemCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.isWarning,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String status;
  final bool isWarning;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      borderColor: isWarning
          ? DriverColors.secondaryOrange
          : DriverColors.borderSubtle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 10,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.spaceBetween,
              children: <Widget>[
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      icon,
                      color: isWarning
                          ? DriverColors.amberText
                          : DriverColors.primaryContainer,
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(title, style: DriverTypography.headlineSm()),
                          Text(subtitle, style: DriverTypography.labelMd()),
                        ],
                      ),
                    ),
                  ],
                ),
                DriverTagChip(
                  label: status,
                  backgroundColor: isWarning
                      ? DriverColors.amberSoft
                      : DriverColors.emeraldSoft,
                  textColor: isWarning
                      ? DriverColors.amberText
                      : DriverColors.emeraldText,
                ),
              ],
            ),
          ),
          if (actionLabel != null) ...<Widget>[
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: onAction,
              icon: const Icon(Icons.upload_file_rounded),
              label: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
