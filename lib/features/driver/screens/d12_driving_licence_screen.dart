import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D12 - Driving Licence Screen (Stitch ID: e83b9bef166c445799698c4832a3a5c7).
class D12DrivingLicenceScreen extends StatelessWidget {
  const D12DrivingLicenceScreen({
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
                  title: 'Driving Licence',
                  onBack: onBack,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const <Widget>[
                    Flexible(
                      child: DriverTagChip(
                        label: 'Step 4 of 8 • Operator Licence',
                        backgroundColor: DriverColors.primaryFixed,
                        textColor: DriverColors.primary,
                      ),
                    ),
                    SizedBox(width: 8),
                    DriverTagChip(
                      icon: Icons.verified_rounded,
                      label: 'Auto-Verified',
                      backgroundColor: DriverColors.emeraldSoft,
                      textColor: DriverColors.emeraldText,
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Driving Licence (DL)',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: 6),
                Text(
                  'Upload a clear commercial or transport driving licence valid across your operating state or India.',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Licence Details Card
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
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                const Icon(
                                  Icons.badge_outlined,
                                  color: DriverColors.primaryContainer,
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        'Licence Details',
                                        style: DriverTypography.headlineSm(),
                                      ),
                                      Text(
                                        'OCR Verified via Ministry Portal',
                                        style: DriverTypography.labelSm(),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const DriverTagChip(
                              icon: Icons.check_circle_rounded,
                              label: 'Sarathi Verified',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      _DetailRow(
                        label: 'Permanent DL Number',
                        value: controller.dlNumber,
                        trailing: const Icon(
                          Icons.lock_outline,
                          size: 16,
                          color: DriverColors.outline,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const _DetailRow(
                        label: 'Date of Birth (as on DL)',
                        value: '14 / 05 / 1990',
                      ),
                      const SizedBox(height: 10),
                      const _DetailRow(
                        label: 'Licence Expiry',
                        value: '11 / 04 / 2038 (14 Yrs remaining)',
                        highlightEmerald: true,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Authorised Vehicle Classes',
                        style: DriverTypography.labelMd(
                          color: DriverColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children:
                            <String>[
                              'LMV-TR (Light Goods)',
                              'HMV (Heavy Motor)',
                              'HGMV (Goods Heavy)',
                              'Trailer / Articulated',
                            ].map((cls) {
                              final active = controller.dlClasses.contains(cls);
                              return FilterChip(
                                label: Text(cls),
                                selected: active,
                                selectedColor: DriverColors.primaryFixed,
                                checkmarkColor: DriverColors.primary,
                                onSelected: (_) =>
                                    controller.toggleDlClass(cls),
                              );
                            }).toList(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Front & Back Scan Cards
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Card Verification Scans',
                        style: DriverTypography.headlineSm(),
                      ),
                      Text(
                        'Both sides mandatory for executive clearance',
                        style: DriverTypography.labelMd(),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: DriverColors.emeraldSoft,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: <Widget>[
                            const Icon(
                              Icons.done_all_rounded,
                              color: DriverColors.emeraldText,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    'Front of DL • Captured',
                                    style: DriverTypography.labelLg(
                                      color: DriverColors.emeraldText,
                                    ),
                                  ),
                                  Text(
                                    'dl_front_ka04.jpg (2.4 MB) • Clear text',
                                    style: DriverTypography.labelSm(
                                      color: DriverColors.emeraldText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: controller.dlBackCaptured
                              ? DriverColors.emeraldSoft
                              : DriverColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: DriverColors.borderSubtle),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Icon(
                                  controller.dlBackCaptured
                                      ? Icons.check_circle_rounded
                                      : Icons.photo_camera_outlined,
                                  color: controller.dlBackCaptured
                                      ? DriverColors.emeraldText
                                      : DriverColors.primaryContainer,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        controller.dlBackCaptured
                                            ? 'Back of DL • Captured'
                                            : 'Back of DL • Pending',
                                        style: DriverTypography.labelLg(),
                                      ),
                                      Text(
                                        'Vehicle endorsements & address side',
                                        style: DriverTypography.labelSm(),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            OutlinedButton.icon(
                              onPressed: controller.captureDlBack,
                              icon: const Icon(Icons.photo_camera_outlined),
                              label: Text(
                                controller.dlBackCaptured
                                    ? 'Retake Back Photo'
                                    : 'Capture Back of Card',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  color: DriverColors.surfaceContainerLow,
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.lightbulb_outline_rounded,
                        color: DriverColors.primaryContainer,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Ensure DL number, vehicle classes, and validity date are clearly legible without flash glare.',
                          style: DriverTypography.labelMd(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.lg),

                DriverActionButton(
                  label: 'Save & Continue',
                  onPressed: () {
                    controller.markStepCompleted(4);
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

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.trailing,
    this.highlightEmerald = false,
  });

  final String label;
  final String value;
  final Widget? trailing;
  final bool highlightEmerald;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: highlightEmerald
            ? DriverColors.emeraldSoft
            : DriverColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(label, style: DriverTypography.labelSm()),
                Text(
                  value,
                  style: DriverTypography.labelLg(
                    color: highlightEmerald
                        ? DriverColors.emeraldText
                        : DriverColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
