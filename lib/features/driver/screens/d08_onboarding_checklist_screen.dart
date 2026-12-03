import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D08 - Onboarding Checklist Screen (Stitch ID: 67ee0caaad8a4bd18b572c9b9b36248d).
class D08OnboardingChecklistScreen extends StatelessWidget {
  const D08OnboardingChecklistScreen({
    super.key,
    required this.controller,
    required this.onOpenStep,
    this.onSubmitApplication,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final ValueChanged<int> onOpenStep;
  final VoidCallback? onSubmitApplication;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final done = controller.completedStepCount;

        return DriverResponsiveScrollScaffold(
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverOnboardingHeader(
                  title: 'Personal Profile Setup',
                  onBack: onBack,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: DriverTagChip(
                    icon: Icons.verified_user_outlined,
                    label: 'DRIVER ONBOARDING & KYC',
                    backgroundColor: DriverColors.primaryFixed,
                    textColor: DriverColors.primary,
                  ),
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Verification checklist',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Purple Gradient KYC Progress Banner (exact Stitch D08.png)
                // Container(
                //   padding: const EdgeInsets.all(DriverSpacing.md),
                //   decoration: BoxDecoration(
                //     gradient: const LinearGradient(
                //       begin: Alignment.topLeft,
                //       end: Alignment.bottomRight,
                //       colors: <Color>[
                //         DriverColors.primaryContainer,
                //         DriverColors.primary,
                //       ],
                //     ),
                //     borderRadius: BorderRadius.circular(
                //       DriverSpacing.radiusCard,
                //     ),
                //   ),
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: <Widget>[
                //       Row(
                //         children: <Widget>[
                //           Expanded(
                //             child: Column(
                //               crossAxisAlignment: CrossAxisAlignment.start,
                //               children: <Widget>[
                //                 const DriverTagChip(
                //                   icon: Icons.schedule_rounded,
                //                   label: '~10 mins required',
                //                   backgroundColor: Color(0x33FFFFFF),
                //                   textColor: Colors.white,
                //                 ),
                //                 const SizedBox(height: 10),
                //                 Text(
                //                   '$done of 8 Completed',
                //                   style: DriverTypography.headlineMd(
                //                     color: Colors.white,
                //                   ),
                //                 ),
                //                 const SizedBox(height: 2),
                //                 Text(
                //                   done >= 8
                //                       ? 'All steps verified and ready!'
                //                       : 'Next up: Live identity check',
                //                   style: DriverTypography.labelMd(
                //                     color: DriverColors.primaryFixedDim,
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ),
                //           SizedBox(
                //             width: 62,
                //             height: 62,
                //             child: Stack(
                //               alignment: Alignment.center,
                //               children: <Widget>[
                //                 CircularProgressIndicator(
                //                   value: done / 8.0,
                //                   strokeWidth: 5,
                //                   backgroundColor:
                //                       Colors.white.withValues(alpha: 0.2),
                //                   valueColor:
                //                       const AlwaysStoppedAnimation<Color>(
                //                     DriverColors.tertiaryFixed,
                //                   ),
                //                 ),
                //                 Text(
                //                   '$percent%',
                //                   style: DriverTypography.labelMd(
                //                     color: Colors.white,
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ),
                //         ],
                //       ),
                //       const SizedBox(height: 12),
                //       Container(
                //         padding: const EdgeInsets.symmetric(
                //           horizontal: 12,
                //           vertical: 10,
                //         ),
                //         decoration: BoxDecoration(
                //           color: Colors.white.withValues(alpha: 0.12),
                //           borderRadius: BorderRadius.circular(10),
                //         ),
                //         child: SizedBox(
                //           width: double.infinity,
                //           child: Wrap(
                //             spacing: 8,
                //             runSpacing: 4,
                //             alignment: WrapAlignment.spaceBetween,
                //             crossAxisAlignment: WrapCrossAlignment.center,
                //             children: <Widget>[
                //               Row(
                //                 mainAxisSize: MainAxisSize.min,
                //                 children: <Widget>[
                //                   const Icon(
                //                     Icons.bolt_rounded,
                //                     size: 18,
                //                     color: DriverColors.secondaryAmber,
                //                   ),
                //                   const SizedBox(width: 8),
                //                   Flexible(
                //                     child: Text(
                //                       'Fast-Track Verification Active',
                //                       style: DriverTypography.labelMd(
                //                         color: Colors.white,
                //                       ),
                //                     ),
                //                   ),
                //                 ],
                //               ),
                //               Text(
                //                 'DigiLocker ready',
                //                 style: DriverTypography.labelSm(
                //                   color: DriverColors.primaryFixedDim,
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                // const SizedBox(height: DriverSpacing.md),
                _ChecklistStepCard(
                  step: 1,
                  title: 'Personal Details',
                  subtitle: 'Name, DOB, permanent address, emergency contact',
                  icon: Icons.person_outline_rounded,
                  completed: controller.isStepCompleted(1),
                  inProgress: false,
                  onTap: () => onOpenStep(1),
                ),
                const SizedBox(height: 10),
                _ChecklistStepCard(
                  step: 2,
                  title: 'Selfie & Face Match',
                  subtitle:
                      'Live photo capture to verify identity against transport records.',
                  icon: Icons.photo_camera_front_outlined,
                  completed: controller.isStepCompleted(2),
                  inProgress: !controller.isStepCompleted(2),
                  primaryCtaLabel: 'Open Secure Camera',
                  onTap: () => onOpenStep(2),
                ),
                const SizedBox(height: 10),
                _ChecklistStepCard(
                  step: 3,
                  title: 'Aadhaar & PAN Verification',
                  subtitle:
                      'Instant verification via DigiLocker or manual upload',
                  icon: Icons.badge_outlined,
                  completed: controller.isStepCompleted(3),
                  inProgress: false,
                  onTap: () => onOpenStep(3),
                ),
                const SizedBox(height: 10),
                _ChecklistStepCard(
                  step: 4,
                  title: 'Driving Licence (DL)',
                  subtitle: 'Commercial endorsements: LMV-TR, HMV, or HGMV',
                  icon: Icons.credit_card_rounded,
                  completed: controller.isStepCompleted(4),
                  inProgress: false,
                  onTap: () => onOpenStep(4),
                ),
                const SizedBox(height: 10),
                _ChecklistStepCard(
                  step: 5,
                  title: 'Vehicle Registration (RC)',
                  subtitle:
                      'Plate number, owner details & transport classification',
                  icon: Icons.local_shipping_outlined,
                  completed: controller.isStepCompleted(5),
                  inProgress: false,
                  onTap: () => onOpenStep(5),
                ),
                const SizedBox(height: 10),
                _ChecklistStepCard(
                  step: 6,
                  title: 'Vehicle Documents',
                  subtitle:
                      'Valid insurance, PUC, National/State Permit, & Fitness',
                  icon: Icons.verified_outlined,
                  completed: controller.isStepCompleted(6),
                  inProgress: false,
                  onTap: () => onOpenStep(6),
                ),
                const SizedBox(height: 10),
                _ChecklistStepCard(
                  step: 7,
                  title: 'Bank Account & UPI',
                  subtitle:
                      'Direct freight settlements, IFSC, cancelled cheque scan',
                  icon: Icons.account_balance_outlined,
                  completed: controller.isStepCompleted(7),
                  inProgress: false,
                  onTap: () => onOpenStep(7),
                ),
                const SizedBox(height: 10),
                _ChecklistStepCard(
                  step: 8,
                  title: 'Driver Partner Agreement',
                  subtitle: 'Service SLA, safety policies, and e-signature',
                  icon: Icons.draw_outlined,
                  completed: controller.isStepCompleted(8),
                  inProgress: false,
                  onTap: () => onOpenStep(8),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  color: DriverColors.surfaceContainerLow,
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.lock_outline_rounded,
                        color: DriverColors.primaryContainer,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              '256-bit Encrypted KYC',
                              style: DriverTypography.labelLg(),
                            ),
                            Text(
                              'Your documents are directly verified with official transport servers.',
                              style: DriverTypography.labelMd(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverActionButton(
                  label: done >= 8
                      ? 'Submit Verification Application'
                      : 'Complete all steps to submit ($done/8)',
                  trailingIcon: done >= 8
                      ? Icons.arrow_forward_rounded
                      : Icons.lock_outline,
                  onPressed: onSubmitApplication,
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const Icon(
                      Icons.headset_mic_outlined,
                      size: 16,
                      color: DriverColors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'Need assistance? Call onboarding desk at 1800-419-8800',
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

class _ChecklistStepCard extends StatelessWidget {
  const _ChecklistStepCard({
    required this.step,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.completed,
    required this.inProgress,
    this.primaryCtaLabel,
    required this.onTap,
  });

  final int step;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool completed;
  final bool inProgress;
  final String? primaryCtaLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      onTap: onTap,
      borderColor: inProgress
          ? DriverColors.primaryContainer
          : DriverColors.borderSubtle,
      borderWidth: inProgress ? 1.6 : 1.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: completed
                      ? const Color(0xFF00563A)
                      : DriverColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  completed ? Icons.check_rounded : icon,
                  color: completed
                      ? Colors.white
                      : DriverColors.primaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text(
                          inProgress ? 'STEP $step • PRIORITY' : 'STEP $step',
                          style: DriverTypography.labelSm(
                            color: inProgress
                                ? DriverColors.primaryContainer
                                : DriverColors.onSurfaceVariant,
                          ),
                        ),
                        DriverTagChip(
                          dotColor: completed
                              ? DriverColors.emerald
                              : inProgress
                              ? DriverColors.primaryContainer
                              : DriverColors.outline,
                          label: completed
                              ? 'Completed'
                              : inProgress
                              ? 'In Progress'
                              : 'Pending',
                          backgroundColor: completed
                              ? DriverColors.emeraldSoft
                              : inProgress
                              ? DriverColors.primaryFixed
                              : DriverColors.slateContainerLow,
                          textColor: completed
                              ? DriverColors.emeraldText
                              : inProgress
                              ? DriverColors.primaryContainer
                              : DriverColors.onSurfaceVariant,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(title, style: DriverTypography.headlineSm()),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: DriverTypography.labelMd(),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                completed ? Icons.edit_outlined : Icons.chevron_right_rounded,
                color: DriverColors.onSurfaceVariant,
              ),
            ],
          ),
          if (primaryCtaLabel != null && !completed) ...<Widget>[
            const SizedBox(height: 12),
            DriverActionButton(label: primaryCtaLabel!, onPressed: onTap),
          ],
        ],
      ),
    );
  }
}
