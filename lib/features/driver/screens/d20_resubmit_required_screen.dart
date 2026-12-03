import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D20 - Resubmit Required Screen (Stitch ID: ba8e71453e854c329ff387d1175e5a75).
class D20ResubmitRequiredScreen extends StatelessWidget {
  const D20ResubmitRequiredScreen({
    super.key,
    required this.controller,
    this.onSubmitResubmission,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final VoidCallback? onSubmitResubmission;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final readyCount =
            (controller.dlBackResubmitted ? 1 : 0) +
            (controller.insuranceResubmitted ? 1 : 0);

        return DriverResponsiveScrollScaffold(
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverOnboardingHeader(
                  title: 'Verification Attention',
                  onBack: onBack,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: DriverTagChip(
                    icon: Icons.warning_amber_rounded,
                    label: 'Action Required • 2 Issues Flagged',
                    backgroundColor: DriverColors.errorContainer,
                    textColor: DriverColors.onErrorContainer,
                  ),
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Document Verification Needs Attention',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: 6),
                Text(
                  'A few documents were rejected by our compliance verification team. Please re-upload clear photos to complete your onboarding.',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.md),

                _RejectedDocCard(
                  title: 'Driving Licence (Back)',
                  refText: 'Ref: DL-0820210049281',
                  issueChip: 'Glare',
                  remark:
                      'Text on back of DL is unreadable due to harsh flash glare. Address and heavy-vehicle endorsement badge stamp are obscured.',
                  fileInfo:
                      'DL_BACK_RAW_01.JPG • Ensure even light without flash',
                  resubmitted: controller.dlBackResubmitted,
                  buttonLabel: 'Retake & Re-upload DL Back',
                  onAction: controller.resubmitDlBack,
                ),
                const SizedBox(height: 12),
                _RejectedDocCard(
                  title: 'Commercial Insurance',
                  refText: 'Vehicle: MH-12-RN-4819',
                  issueChip: 'Blur',
                  remark:
                      'Uploaded page 1 is missing valid policy period dates. Please upload Schedule of Insurance with active dates & premium receipt.',
                  fileInfo:
                      'INS_PAGE1_SCAN.PNG • Multi-page PDF or sharp photo',
                  resubmitted: controller.insuranceResubmitted,
                  buttonLabel: 'Upload Full Insurance PDF / Photo',
                  onAction: controller.resubmitInsurance,
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.check_circle_rounded,
                            color: DriverColors.emerald,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '4 Documents Approved (No action required)',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: const <Widget>[
                          DriverTagChip(
                            label: 'Aadhaar (UIDAI)',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                          DriverTagChip(
                            label: 'PAN Card',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                          DriverTagChip(
                            label: 'Vehicle RC',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                          DriverTagChip(
                            label: 'Fitness Cert',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.lg),

                DriverActionButton(
                  label: 'Submit Updated Documents ($readyCount/2 Ready)',
                  trailingIcon: Icons.send_rounded,
                  onPressed: readyCount == 2 ? onSubmitResubmission : null,
                ),
                const SizedBox(height: 8),
                Text(
                  'Resubmissions are typically re-evaluated in < 30 minutes.',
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

class _RejectedDocCard extends StatelessWidget {
  const _RejectedDocCard({
    required this.title,
    required this.refText,
    required this.issueChip,
    required this.remark,
    required this.fileInfo,
    required this.resubmitted,
    required this.buttonLabel,
    required this.onAction,
  });

  final String title;
  final String refText;
  final String issueChip;
  final String remark;
  final String fileInfo;
  final bool resubmitted;
  final String buttonLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      borderColor: resubmitted ? DriverColors.emerald : DriverColors.error,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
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
                    Text(title, style: DriverTypography.headlineSm()),
                    Text(refText, style: DriverTypography.labelSm()),
                  ],
                ),
                DriverTagChip(
                  label: resubmitted ? 'READY' : 'REJECTED • $issueChip',
                  backgroundColor: resubmitted
                      ? DriverColors.emeraldSoft
                      : DriverColors.errorContainer,
                  textColor: resubmitted
                      ? DriverColors.emeraldText
                      : DriverColors.onErrorContainer,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: DriverColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Compliance Officer Remark: "$remark"',
              style: DriverTypography.labelMd(),
            ),
          ),
          const SizedBox(height: 8),
          Text(fileInfo, style: DriverTypography.labelSm()),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: onAction,
            icon: Icon(
              resubmitted
                  ? Icons.check_circle_rounded
                  : Icons.photo_camera_outlined,
            ),
            label: Text(resubmitted ? 'Updated File Attached' : buttonLabel),
          ),
        ],
      ),
    );
  }
}
