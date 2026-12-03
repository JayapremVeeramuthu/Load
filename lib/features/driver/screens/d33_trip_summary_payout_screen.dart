import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D33 — Trip Summary & Instant Payout.
class D33TripSummaryPayoutScreen extends StatelessWidget {
  const D33TripSummaryPayoutScreen({
    super.key,
    required this.onGoOnlineNext,
    required this.onBackToHome,
    required this.onTripHistory,
    required this.onWithdrawWallet,
    required this.onBack,
    required this.onSosTap,
    required this.onProfileTap,
  });

  final VoidCallback onGoOnlineNext;
  final VoidCallback onBackToHome;
  final VoidCallback onTripHistory;
  final VoidCallback onWithdrawWallet;
  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      appBar: DriverSubpageHeader(
        title: 'Trip Summary & Payout',
        subtitle: '#WB-9042-KA • Settled',
        onBack: onBack,
        onSosTap: onSosTap,
        onProfileTap: onProfileTap,
      ),
      stickyBottomBar: Container(
        decoration: const BoxDecoration(
          color: DriverColors.surfaceContainerLowest,
          border: Border(top: BorderSide(color: DriverColors.borderSubtle)),
        ),
        padding: const EdgeInsets.fromLTRB(
          DriverSpacing.s4,
          DriverSpacing.s3,
          DriverSpacing.s4,
          DriverSpacing.s4,
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              DriverActionButton(
                label: 'GO ONLINE FOR NEXT ORDER',
                onPressed: onGoOnlineNext,
                backgroundColor: DriverColors.primaryContainer,
              ),
              const SizedBox(height: DriverSpacing.s2),
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onBackToHome,
                      child: const Text('Driver Home'),
                    ),
                  ),
                  const SizedBox(width: DriverSpacing.s3),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onTripHistory,
                      child: const Text('Trip History'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      builder: (BuildContext context, BoxConstraints constraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(DriverSpacing.s5),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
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
                    label: 'Mission Accomplished',
                    backgroundColor: DriverColors.emeraldSoft,
                    textColor: DriverColors.emeraldText,
                    icon: Icons.check_circle_rounded,
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  Text(
                    'Trip Successfully Completed!',
                    style: DriverTypography.headlineMd(color: Colors.white),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '#WB-9042-KA • Peenya to Whitefield • 11:42 AM (1h 14m)',
                    style: DriverTypography.bodyMd(
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s4),
                  Text(
                    'Net Take-Home Pay',
                    style: DriverTypography.labelMd(
                      color: DriverColors.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '₹1,350.00',
                    style: DriverTypography.displayLgMobile(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Wrap(
                    spacing: DriverSpacing.s2,
                    runSpacing: DriverSpacing.s2,
                    children: const <Widget>[
                      DriverTagChip(
                        label: 'Instant Payout Settled',
                        backgroundColor: DriverColors.emeraldSoft,
                        textColor: DriverColors.emeraldText,
                        icon: Icons.bolt_rounded,
                      ),
                      DriverTagChip(
                        label: '+ ₹100 Consignee Tip Included!',
                        backgroundColor: DriverColors.amberSoft,
                        textColor: DriverColors.amberText,
                        icon: Icons.favorite_rounded,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          'Rajesh S. • Consignee Review',
                          style: DriverTypography.labelLg(),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          const Icon(
                            Icons.star_rounded,
                            color: DriverColors.secondaryAmber,
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text('5.0', style: DriverTypography.labelLg()),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '"Fast & very careful handling. Unloaded at Dock 4 with clean signature."',
                    style: DriverTypography.bodyMd(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            Row(
              children: const <Widget>[
                Expanded(
                  child: _MiniStatCard(
                    title: 'Distance Run',
                    value: '29.4 km',
                    subtitle: 'Tata Ace Gold',
                  ),
                ),
                SizedBox(width: DriverSpacing.s2),
                Expanded(
                  child: _MiniStatCard(
                    title: 'Turnaround',
                    value: '18 mins',
                    subtitle: '8m faster',
                  ),
                ),
                SizedBox(width: DriverSpacing.s2),
                Expanded(
                  child: _MiniStatCard(
                    title: 'Eco Score',
                    value: '94%',
                    subtitle: '14.2 km/l',
                  ),
                ),
              ],
            ),
            const SizedBox(height: DriverSpacing.s3),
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
                          'Fare & Incentive Breakdown',
                          style: DriverTypography.headlineSm(),
                        ),
                        const DriverTagChip(
                          label: 'Itemized',
                          backgroundColor: DriverColors.surfaceContainerLow,
                          textColor: DriverColors.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  const _BreakdownRow('Base Haul Fare (29.2 km)', '₹850.00'),
                  const _BreakdownRow(
                    'Heavy Cargo Handling (550 kg)',
                    '+ ₹220.00',
                  ),
                  const _BreakdownRow(
                    'Peak Turnaround Incentive (18 min)',
                    '+ ₹130.00',
                  ),
                  const _BreakdownRow(
                    'Hebbal FASTag Toll Reimbursement',
                    '₹50.00',
                  ),
                  const _BreakdownRow(
                    'Direct Receiver Tip (100% Driver)',
                    '+ ₹100.00',
                  ),
                  const _BreakdownRow(
                    'Platform Commission (Promo 0%)',
                    '- ₹0.00',
                  ),
                  const Divider(height: DriverSpacing.s4),
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text(
                          'Final Total Payout',
                          style: DriverTypography.headlineSm(),
                        ),
                        Text(
                          '₹1,350.00',
                          style: DriverTypography.headlineMd(
                            color: DriverColors.emeraldText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverSurfaceCard(
              onTap: onWithdrawWallet,
              color: DriverColors.surfaceContainerLow,
              child: Row(
                children: <Widget>[
                  const Icon(
                    Icons.account_balance_wallet_rounded,
                    color: DriverColors.primary,
                  ),
                  const SizedBox(width: DriverSpacing.s3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Driver Wallet Balance: ₹4,820',
                          style: DriverTypography.labelLg(),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'HDFC Bank ••4829 • Daily 8 PM Auto-Transfer enabled',
                          style: DriverTypography.bodyMd(),
                        ),
                      ],
                    ),
                  ),
                  const DriverTagChip(
                    label: 'Withdraw',
                    backgroundColor: DriverColors.primaryFixed,
                    textColor: DriverColors.primary,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MiniStatCard extends StatelessWidget {
  const _MiniStatCard({
    required this.title,
    required this.value,
    required this.subtitle,
  });

  final String title;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      padding: const EdgeInsets.all(DriverSpacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: DriverTypography.labelSm()),
          const SizedBox(height: 2),
          Text(value, style: DriverTypography.headlineSm()),
          const SizedBox(height: 2),
          Text(subtitle, style: DriverTypography.labelSm()),
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow(this.label, this.amount);

  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          spacing: 8,
          runSpacing: 2,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            Text(label, style: DriverTypography.bodyMd()),
            Text(amount, style: DriverTypography.labelLg()),
          ],
        ),
      ),
    );
  }
}
