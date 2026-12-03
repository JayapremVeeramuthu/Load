import 'package:flutter/material.dart';

import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D19 - Application Under Review Screen (Stitch ID: a2dc9aa85ebe46388b37e748f5d5e800).
class D19ApplicationReviewScreen extends StatelessWidget {
  const D19ApplicationReviewScreen({
    super.key,
    this.onCheckResubmit,
    this.onApprovedDemo,
    this.onBack,
  });

  final VoidCallback? onCheckResubmit;
  final VoidCallback? onApprovedDemo;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      builder: (context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            DriverOnboardingHeader(title: 'Application Status', onBack: onBack),
            const Align(
              alignment: Alignment.centerLeft,
              child: DriverTagChip(
                icon: Icons.verified_user_outlined,
                label: 'Fast-Track Active',
                backgroundColor: DriverColors.primaryFixed,
                textColor: DriverColors.primary,
              ),
            ),
            const SizedBox(height: DriverSpacing.sm),
            Text(
              'Application Under Review',
              style: DriverTypography.displayLgMobile(),
            ),
            const SizedBox(height: 6),
            Text(
              'Thank you, Ravi! Your KYC documents and vehicle inspection details have been submitted and are being verified.',
              style: DriverTypography.bodyMd(),
            ),
            const SizedBox(height: DriverSpacing.md),

            // SLA Banner
            DriverSurfaceCard(
              color: DriverColors.primaryContainer,
              borderColor: DriverColors.primaryContainer,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(Icons.schedule_rounded, color: Colors.white),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Estimated Review Time: Within 24 hours',
                          style: DriverTypography.headlineSm(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: const <Widget>[
                      DriverTagChip(
                        label: 'Priority High',
                        backgroundColor: DriverColors.secondaryAmber,
                        textColor: DriverColors.onSecondaryFixed,
                      ),
                      DriverTagChip(
                        icon: Icons.bolt_rounded,
                        label: 'Avg. clearance: 3 to 6 hours',
                        backgroundColor: Color(0x33FFFFFF),
                        textColor: Colors.white,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.md),

            // Verification Milestones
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
                          'Verification Milestones',
                          style: DriverTypography.headlineSm(),
                        ),
                        const DriverTagChip(label: 'Step 3 of 4'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  const _MilestoneTile(
                    icon: Icons.check_circle_rounded,
                    color: DriverColors.emeraldText,
                    bg: DriverColors.emeraldSoft,
                    title: 'Application Submitted • 10:42 AM',
                    sub: 'Registration dossier & vehicle photos locked',
                  ),
                  const _MilestoneTile(
                    icon: Icons.done_all_rounded,
                    color: DriverColors.emeraldText,
                    bg: DriverColors.emeraldSoft,
                    title: 'Govt Registry Auto-Check • Passed',
                    sub: 'Vahan RC & Sarathi Driving License authenticated',
                  ),
                  const _MilestoneTile(
                    icon: Icons.sync_rounded,
                    color: DriverColors.primaryContainer,
                    bg: DriverColors.primaryFixed,
                    title: 'Document & Photo Audit • Active',
                    sub:
                        'Desk Officer: Priya M. inspecting cabin & chassis stamp clarity',
                  ),
                  const _MilestoneTile(
                    icon: Icons.lock_open_rounded,
                    color: DriverColors.outline,
                    bg: DriverColors.slateContainerLow,
                    title: 'Account Activation & Welcome • Upcoming',
                    sub:
                        'Unlocks "Go Online" mode to receive dispatch manifests',
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.md),

            DriverSurfaceCard(
              color: DriverColors.surfaceContainerLow,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'What to Expect Next',
                    style: DriverTypography.headlineSm(),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• Keep Notifications ON for instant clearance SMS & Push alerts.\n'
                    '• Official Desk Verification Call may reach out from 1800-419-8800.',
                    style: DriverTypography.labelMd(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.lg),

            DriverActionButton(
              label: 'Check Application Status (Approved)',
              trailingIcon: Icons.cached_rounded,
              onPressed: onApprovedDemo,
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: onCheckResubmit,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                foregroundColor: DriverColors.amberText,
                side: const BorderSide(color: DriverColors.secondaryOrange),
              ),
              icon: const Icon(Icons.warning_amber_rounded),
              label: const Text('Preview Action Required (D20 Resubmit)'),
            ),
          ],
        );
      },
    );
  }
}

class _MilestoneTile extends StatelessWidget {
  const _MilestoneTile({
    required this.icon,
    required this.color,
    required this.bg,
    required this.title,
    required this.sub,
  });

  final IconData icon;
  final Color color;
  final Color bg;
  final String title;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: DriverTypography.labelLg(
                    color: DriverColors.onSurface,
                  ),
                ),
                Text(sub, style: DriverTypography.labelMd()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
