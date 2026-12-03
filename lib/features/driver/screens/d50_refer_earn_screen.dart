import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D50 — Refer & Earn Partner Bonus.
class D50ReferEarnScreen extends StatelessWidget {
  const D50ReferEarnScreen({
    super.key,
    required this.onBack,
    required this.onSosTap,
    required this.onHelpTap,
    required this.onProfileTap,
  });

  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onHelpTap;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      appBar: DriverSubpageHeader(
        title: 'Refer & Earn',
        subtitle: 'Special Partner Bonus',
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
            Container(
              padding: const EdgeInsets.all(DriverSpacing.s5),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: <Color>[
                    DriverColors.primary,
                    DriverColors.primaryContainer,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const DriverTagChip(
                    label: 'SPECIAL PARTNER BONUS',
                    backgroundColor: DriverColors.amberSoft,
                    textColor: DriverColors.amberText,
                    icon: Icons.celebration_rounded,
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  Text(
                    'Earn ₹2,000 for Every Driver Partner You Refer!',
                    style: DriverTypography.headlineMd(color: Colors.white),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Help your fellow truck and tempo owners join Karnataka's #1 logistics network.",
                    style: DriverTypography.bodyMd(
                      color: Colors.white.withValues(alpha: 0.88),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Your Personal Referral Code',
                    style: DriverTypography.headlineSm(),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: DriverSpacing.s4,
                      vertical: DriverSpacing.s3,
                    ),
                    decoration: BoxDecoration(
                      color: DriverColors.primaryFixed,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            'RAJESH882',
                            style: DriverTypography.headlineMd(
                              color: DriverColors.primary,
                            ),
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () {
                            Clipboard.setData(
                              const ClipboardData(text: 'RAJESH882'),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Referral code RAJESH882 copied'),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.content_copy_rounded,
                            size: 16,
                          ),
                          label: const Text('COPY'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Sharing via WhatsApp...'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.chat_rounded, size: 16),
                          label: const Text('WhatsApp'),
                        ),
                      ),
                      const SizedBox(width: DriverSpacing.s2),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Sharing via SMS...'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.share_rounded, size: 16),
                          label: const Text('SMS / More'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            Row(
              children: const <Widget>[
                Expanded(
                  child: _ReferralMetricCard('Total Referrals', '7 Drivers'),
                ),
                SizedBox(width: DriverSpacing.s2),
                Expanded(child: _ReferralMetricCard('Total Earned', '₹10,000')),
                SizedBox(width: DriverSpacing.s2),
                Expanded(child: _ReferralMetricCard('Pending', '₹2,000')),
              ],
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'How It Works (3 Simple Steps)',
                    style: DriverTypography.headlineSm(),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  const Text(
                    '1. Send Code RAJESH882 to commercial vehicle owners.\n2. They sign up and verify RC book, DL & fitness docs.\n3. Get ₹1,000 on their 1st trip + ₹1,000 after 10 trips.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            Text(
              'Referred Drivers (3 Active)',
              style: DriverTypography.headlineSm(),
            ),
            const SizedBox(height: DriverSpacing.s2),
            const _ReferredDriverCard(
              name: 'Manjunath K.',
              vehicle: 'Tata Ace · KA 04 AK 4921',
              status: '+₹2,000 Credited',
              progress: '10/10 Trips Completed • All milestones settled',
              settled: true,
            ),
            const SizedBox(height: DriverSpacing.s2),
            const _ReferredDriverCard(
              name: 'Venkatesh Rao',
              vehicle: 'Bolero Maxi · KA 51 B 8102',
              status: '₹1,000 + ₹1,000 Pending',
              progress: '7/10 Trips Completed • 3 trips left for next ₹1,000',
              settled: false,
            ),
            const SizedBox(height: DriverSpacing.s2),
            const _ReferredDriverCard(
              name: 'Syed Imran',
              vehicle: 'Eicher 14ft · KA 01 AE 2314',
              status: 'Pending 1st Trip',
              progress: 'KYC Verified · Onboarding Done',
              settled: false,
            ),
          ],
        );
      },
    );
  }
}

class _ReferralMetricCard extends StatelessWidget {
  const _ReferralMetricCard(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      padding: const EdgeInsets.all(DriverSpacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(label, style: DriverTypography.labelSm()),
          const SizedBox(height: 2),
          Text(value, style: DriverTypography.labelLg()),
        ],
      ),
    );
  }
}

class _ReferredDriverCard extends StatelessWidget {
  const _ReferredDriverCard({
    required this.name,
    required this.vehicle,
    required this.status,
    required this.progress,
    required this.settled,
  });

  final String name;
  final String vehicle;
  final String status;
  final String progress;
  final bool settled;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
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
                Text(name, style: DriverTypography.labelLg()),
                DriverTagChip(
                  label: status,
                  backgroundColor: settled
                      ? DriverColors.emeraldSoft
                      : DriverColors.amberSoft,
                  textColor: settled
                      ? DriverColors.emeraldText
                      : DriverColors.amberText,
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Text(vehicle, style: DriverTypography.bodyMd()),
          const SizedBox(height: 2),
          Text(progress, style: DriverTypography.labelSm()),
        ],
      ),
    );
  }
}
