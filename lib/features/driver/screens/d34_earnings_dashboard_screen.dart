import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

class _DayBar {
  const _DayBar(this.day, this.label, this.ratio, {this.isPeak = false});

  final String day;
  final String label;
  final double ratio;
  final bool isPeak;
}

const List<_DayBar> _kVelocityBars = <_DayBar>[
  _DayBar('M', '1.8k', 0.62),
  _DayBar('T', '2.1k', 0.72),
  _DayBar('W', '2.4k', 0.82),
  _DayBar('T', '1.6k', 0.55),
  _DayBar('F', '2.9k', 1.0, isPeak: true),
  _DayBar('S', '2.6k', 0.89),
  _DayBar('S', '1.2k', 0.42),
];

/// D34 — Earnings Dashboard.
class D34EarningsDashboardScreen extends StatelessWidget {
  const D34EarningsDashboardScreen({
    super.key,
    required this.controller,
    required this.onInstantPayout,
    required this.onTripHistory,
    required this.onViewQuests,
    required this.onAuditRequest,
    required this.onNotificationTap,
    required this.onProfileTap,
    required this.onNavTap,
  });

  final DriverOperationsController controller;
  final VoidCallback onInstantPayout;
  final VoidCallback onTripHistory;
  final VoidCallback onViewQuests;
  final VoidCallback onAuditRequest;
  final VoidCallback onNotificationTap;
  final VoidCallback onProfileTap;
  final ValueChanged<int> onNavTap;

  String _earningsTotal(String period) {
    switch (period) {
      case 'Today':
        return '₹1,350.00';
      case 'This Month':
        return '₹58,420.00';
      case 'Custom':
        return '₹22,190.00';
      default:
        return '₹14,850.00';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, _) {
        const List<String> periods = <String>[
          'Today',
          'This Week',
          'This Month',
          'Custom',
        ];
        return DriverResponsiveScrollScaffold(
          appBar: DriverTabHeader(
            title: 'Earnings Dashboard',
            showOnlineDot: controller.isOnline,
            onNotificationTap: onNotificationTap,
            onProfileTap: onProfileTap,
          ),
          bottomNavigationBar: DriverBottomNavBar(
            currentIndex: 2,
            onTap: onNavTap,
          ),
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: periods.map((String period) {
                      final bool selected = controller.earningsPeriod == period;
                      return Padding(
                        padding: const EdgeInsets.only(right: DriverSpacing.s2),
                        child: ChoiceChip(
                          label: Text(period),
                          selected: selected,
                          onSelected: (_) =>
                              controller.setEarningsPeriod(period),
                          selectedColor: DriverColors.primary,
                          labelStyle: DriverTypography.labelMd(
                            color: selected
                                ? Colors.white
                                : DriverColors.onSurface,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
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
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Total Gross Earnings',
                              style: DriverTypography.labelMd(
                                color: DriverColors.onPrimaryContainer,
                              ),
                            ),
                          ),
                          const DriverTagChip(
                            label: '+18.4%',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                            icon: Icons.trending_up_rounded,
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.s1),
                      Text(
                        _earningsTotal(controller.earningsPeriod),
                        style: DriverTypography.displayLgMobile(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Mon, Oct 20 – Sun, Oct 26',
                        style: DriverTypography.bodyMd(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s4),
                      Row(
                        children: const <Widget>[
                          Expanded(
                            child: _EarningsMetricTile(
                              label: 'Trips',
                              value: '26',
                              sub: '100% on time',
                            ),
                          ),
                          SizedBox(width: DriverSpacing.s2),
                          Expanded(
                            child: _EarningsMetricTile(
                              label: 'Online Time',
                              value: '38.5 h',
                              sub: '6.4h/day avg',
                            ),
                          ),
                          SizedBox(width: DriverSpacing.s2),
                          Expanded(
                            child: _EarningsMetricTile(
                              label: 'Avg / Trip',
                              value: '₹571',
                              sub: '+₹42 surge',
                            ),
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
                      SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: <Widget>[
                            Text(
                              'Daily Velocity',
                              style: DriverTypography.headlineSm(),
                            ),
                            const DriverTagChip(
                              label: 'Peak Fri ₹2.9k',
                              backgroundColor: DriverColors.primaryFixed,
                              textColor: DriverColors.primary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Target baseline: ₹2,000 / day',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s4),
                      SizedBox(
                        height: 120,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: _kVelocityBars.map((_DayBar bar) {
                            return Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: <Widget>[
                                  Text(
                                    bar.label,
                                    style: DriverTypography.labelSm(
                                      color: bar.isPeak
                                          ? DriverColors.primary
                                          : DriverColors.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Flexible(
                                    child: Container(
                                      width: 22,
                                      height: 82 * bar.ratio,
                                      decoration: BoxDecoration(
                                        color: bar.isPeak
                                            ? DriverColors.primaryContainer
                                            : DriverColors.primaryFixed,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    bar.day,
                                    style: DriverTypography.labelMd(
                                      color: bar.isPeak
                                          ? DriverColors.primary
                                          : DriverColors.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Text(
                        'Friday, Oct 24 (Peak Shift) • 5 dispatched trips • ₹2,900',
                        style: DriverTypography.labelMd(
                          color: DriverColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  onTap: onViewQuests,
                  color: DriverColors.primaryFixed.withValues(alpha: 0.45),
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
                                  Icons.stars_rounded,
                                  color: DriverColors.primary,
                                ),
                                const SizedBox(width: DriverSpacing.s2),
                                Flexible(
                                  child: Text(
                                    'Weekly Fleet Bonus',
                                    style: DriverTypography.headlineSm(),
                                  ),
                                ),
                              ],
                            ),
                            const DriverTagChip(
                              label: '26 / 30 Trips (86%)',
                              backgroundColor:
                                  DriverColors.surfaceContainerLowest,
                              textColor: DriverColors.primary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Text(
                        'Complete 4 more trips to unlock the ₹1,500 weekend bonus!',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: const LinearProgressIndicator(
                          value: 26 / 30,
                          minHeight: 8,
                          backgroundColor: DriverColors.surfaceContainerLowest,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            DriverColors.primaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: DriverSurfaceCard(
                        onTap: onInstantPayout,
                        padding: const EdgeInsets.all(DriverSpacing.s3),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            const Icon(
                              Icons.account_balance_wallet_rounded,
                              color: DriverColors.emerald,
                            ),
                            const SizedBox(height: DriverSpacing.s2),
                            Text(
                              'Instant Payout',
                              style: DriverTypography.labelLg(),
                            ),
                            Text(
                              '₹4,820 Avail',
                              style: DriverTypography.headlineSm(
                                color: DriverColors.emeraldText,
                              ),
                            ),
                            Text(
                              'IMPS/UPI Settlement',
                              style: DriverTypography.labelSm(),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: DriverSpacing.s3),
                    Expanded(
                      child: DriverSurfaceCard(
                        onTap: onTripHistory,
                        padding: const EdgeInsets.all(DriverSpacing.s3),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            const Icon(
                              Icons.receipt_long_rounded,
                              color: DriverColors.primary,
                            ),
                            const SizedBox(height: DriverSpacing.s2),
                            Text(
                              'Trip History',
                              style: DriverTypography.labelLg(),
                            ),
                            Text(
                              '26 Waybills',
                              style: DriverTypography.headlineSm(),
                            ),
                            Text(
                              'Waybill Breakdowns',
                              style: DriverTypography.labelSm(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Earnings Composition',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Itemized audit for current week',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      const _CompositionBarRow(
                        'Trip Base Fares',
                        '70%',
                        '₹10,400.00',
                        0.70,
                      ),
                      const _CompositionBarRow(
                        'Heavy Load & Handling',
                        '14%',
                        '₹2,150.00',
                        0.14,
                      ),
                      const _CompositionBarRow(
                        'Peak & Turnaround Surge',
                        '8%',
                        '₹1,100.00',
                        0.08,
                      ),
                      const _CompositionBarRow(
                        'Consignee Direct Tips',
                        '5%',
                        '₹750.00',
                        0.05,
                      ),
                      const _CompositionBarRow(
                        'FASTag Toll Pass-through',
                        '3%',
                        '₹450.00',
                        0.03,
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
                              'Dispute settlement or fare mismatch?',
                              style: DriverTypography.bodyMd(),
                            ),
                            TextButton(
                              onPressed: onAuditRequest,
                              child: const Text('Audit Request'),
                            ),
                          ],
                        ),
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

class _EarningsMetricTile extends StatelessWidget {
  const _EarningsMetricTile({
    required this.label,
    required this.value,
    required this.sub,
  });

  final String label;
  final String value;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DriverSpacing.s2),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            style: DriverTypography.labelSm(
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 2),
          Text(value, style: DriverTypography.headlineSm(color: Colors.white)),
          Text(
            sub,
            style: DriverTypography.labelSm(color: DriverColors.tertiaryFixed),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _CompositionBarRow extends StatelessWidget {
  const _CompositionBarRow(this.label, this.pct, this.amount, this.fraction);

  final String label;
  final String pct;
  final String amount;
  final double fraction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DriverSpacing.s2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: double.infinity,
            child: Wrap(
              spacing: 8,
              runSpacing: 2,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                Text(label, style: DriverTypography.bodyMd()),
                Text('$pct • $amount', style: DriverTypography.labelMd()),
              ],
            ),
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: fraction,
              minHeight: 6,
              backgroundColor: DriverColors.surfaceContainerLow,
              valueColor: const AlwaysStoppedAnimation<Color>(
                DriverColors.primaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
