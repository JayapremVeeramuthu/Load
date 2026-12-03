import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D18 - Agreement & Fee Screen (Stitch ID: d8c7bbb4b3d34e9786dfee5209ebd6f9).
class D18AgreementFeeScreen extends StatelessWidget {
  const D18AgreementFeeScreen({
    super.key,
    required this.controller,
    this.onSubmit,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final VoidCallback? onSubmit;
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
                  title: 'Partner Agreement',
                  onBack: onBack,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: DriverTagChip(
                    label: 'STEP 8 OF 8 • FINAL ONBOARDING',
                    backgroundColor: DriverColors.primaryFixed,
                    textColor: DriverColors.primary,
                  ),
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Driver Partner Agreement',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: 6),
                Text(
                  'Please review and e-sign the transport service agreement and terms of engagement to activate your fleet status.',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.description_outlined,
                            color: DriverColors.primaryContainer,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  'FreightGo Master Agreement',
                                  style: DriverTypography.headlineSm(),
                                ),
                                Text(
                                  'Version 4.2 • Updated May 2025',
                                  style: DriverTypography.labelSm(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 20),
                      const _ClauseBlock(
                        title: 'Clause 1. Scope & Service Level Standards',
                        body:
                            'Sustain 98% on-time dispatch benchmarks for prioritized corporate cargo consignments with active telematics.',
                      ),
                      const _ClauseBlock(
                        title: 'Clause 2. Goods Cargo Safety & Handling',
                        body:
                            'Inspect load anchors, weatherized seals, and container latches prior to departure.',
                      ),
                      const _ClauseBlock(
                        title: 'Clause 3. Zero-Tolerance Safety Protocol',
                        body:
                            'Zero tolerance for substance impairment during standby, staging, and live carriage.',
                      ),
                      const _ClauseBlock(
                        title:
                            'Clause 4. Transparent Platform Fee & Settlements',
                        body:
                            'Platform commission capped at 15% net; daily escrow bank settlements with zero withholding fees.',
                      ),
                      const _ClauseBlock(
                        title: 'Clause 5. Comprehensive Cargo Damage Insurance',
                        body:
                            'Active corporate carrier policy securing freight up to ₹10,00,000 per transit manifest.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Deposit & Welcome Kit Card
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Refundable Deposit • Onboarding Kit',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                          Text(
                            '₹500',
                            style: DriverTypography.headlineMd(
                              color: DriverColors.primaryContainer,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Platform Registration Fee: ₹1,200 → Free (Waived)',
                        style: DriverTypography.labelMd(
                          color: DriverColors.emeraldText,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: const <Widget>[
                          DriverTagChip(label: '2x Driver Polos'),
                          DriverTagChip(label: 'Reflective Vest'),
                          DriverTagChip(label: 'Cargo Straps'),
                          DriverTagChip(label: 'Priority RFID'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // E-Signature Card
                DriverSurfaceCard(
                  color: DriverColors.emeraldSoft,
                  borderColor: DriverColors.emerald.withValues(alpha: 0.35),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.fingerprint_rounded,
                        size: 32,
                        color: DriverColors.emeraldText,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Digital Signature Captured • Verified',
                              style: DriverTypography.labelLg(
                                color: DriverColors.emeraldText,
                              ),
                            ),
                            Text(
                              'RAVI KUMAR • Aadhaar Mobile OTP: +91 98••• ••214',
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
                const SizedBox(height: DriverSpacing.sm),

                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: controller.agreementAccepted,
                  activeColor: DriverColors.primaryContainer,
                  onChanged: (v) => controller.setAgreementAccepted(v ?? false),
                  title: Text(
                    'I have read, understood, and accept all clauses in the FreightGo Master Transport Agreement.',
                    style: DriverTypography.labelMd(),
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverActionButton(
                  label: 'Accept & Submit Application',
                  onPressed: controller.agreementAccepted
                      ? () {
                          controller.markStepCompleted(8);
                          onSubmit?.call();
                        }
                      : null,
                ),
                const SizedBox(height: 8),
                Text(
                  'Legally binding e-sign under the Information Technology Act 2000',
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

class _ClauseBlock extends StatelessWidget {
  const _ClauseBlock({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: DriverTypography.labelLg(color: DriverColors.onSurface),
          ),
          const SizedBox(height: 2),
          Text(body, style: DriverTypography.labelMd()),
        ],
      ),
    );
  }
}
