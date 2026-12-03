import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D38 — Incentives & Quests.
class D38IncentivesQuestsScreen extends StatelessWidget {
  const D38IncentivesQuestsScreen({
    super.key,
    required this.controller,
    required this.onCashOut,
    required this.onNotificationTap,
    required this.onProfileTap,
    required this.onNavTap,
  });

  final DriverOperationsController controller;
  final VoidCallback onCashOut;
  final VoidCallback onNotificationTap;
  final VoidCallback onProfileTap;
  final ValueChanged<int> onNavTap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, _) {
        return DriverResponsiveScrollScaffold(
          appBar: DriverTabHeader(
            title: 'Incentives & Quests',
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
                      SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: const <Widget>[
                            DriverTagChip(
                              label: 'Multiplier Active',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                              icon: Icons.local_fire_department_rounded,
                            ),
                            DriverTagChip(
                              label: 'Refreshes Mon 00:00',
                              backgroundColor:
                                  DriverColors.surfaceContainerLowest,
                              textColor: DriverColors.primary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Text(
                        'Extra Bonuses This Month',
                        style: DriverTypography.labelMd(
                          color: DriverColors.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: <Widget>[
                          Text(
                            '₹3,450',
                            style: DriverTypography.displayLgMobile(
                              color: Colors.white,
                            ),
                          ),
                          const DriverTagChip(
                            label: '+22% vs last mo.',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Text(
                        '5-Day Online Streak! • +₹300 Multiplier unlocked for weekend',
                        style: DriverTypography.bodyMd(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s4),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        'Active Quests (2)',
                        style: DriverTypography.headlineSm(),
                      ),
                    ),
                    const DriverTagChip(
                      label: 'Live Auto-Track',
                      backgroundColor: DriverColors.emeraldSoft,
                      textColor: DriverColors.emeraldText,
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.s2),
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Weekend Freight Champion',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                          const DriverTagChip(
                            label: '+₹1,500',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Complete 30 Trips between Mon – Sun • 26 / 30 Completed (4 trips left)',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: const LinearProgressIndicator(
                          value: 0.86,
                          minHeight: 8,
                          backgroundColor: DriverColors.surfaceContainerLow,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            DriverColors.primaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s2,
                        children: const <Widget>[
                          DriverTagChip(
                            label: 'Mon (6)',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                          DriverTagChip(
                            label: 'Tue (5)',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                          DriverTagChip(
                            label: 'Wed (6)',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                          DriverTagChip(
                            label: 'Thu (5)',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                          DriverTagChip(
                            label: 'Fri (4 Active)',
                            backgroundColor: DriverColors.amberSoft,
                            textColor: DriverColors.amberText,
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
                              'Peak Afternoon Turnaround',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                          const DriverTagChip(
                            label: '+₹350 Instant',
                            backgroundColor: DriverColors.amberSoft,
                            textColor: DriverColors.amberText,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Deliver 3 shipments between 1:00 PM – 5:00 PM • 1 / 3 Completed',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: const LinearProgressIndicator(
                          value: 1 / 3,
                          minHeight: 8,
                          backgroundColor: DriverColors.surfaceContainerLow,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            DriverColors.secondaryAmber,
                          ),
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
                                  Icons.workspace_premium_rounded,
                                  color: DriverColors.primary,
                                ),
                                const SizedBox(width: DriverSpacing.s2),
                                Flexible(
                                  child: Text(
                                    'Platinum Transporter Tier',
                                    style: DriverTypography.headlineSm(),
                                  ),
                                ),
                              ],
                            ),
                            const DriverTagChip(
                              label: '96% Accept • 98.5% SLA',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Text(
                        '• Priority Dispatch matching on high-value loads\n• 0% Platform Commission guarantee on quest runs\n• Dedicated 24/7 Priority Support & Free Instant Withdrawals',
                        style: DriverTypography.bodyMd(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  color: DriverColors.surfaceContainerLow,
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Total Available for Payout',
                              style: DriverTypography.labelSm(),
                            ),
                            Text(
                              '₹8,920.00',
                              style: DriverTypography.headlineMd(
                                color: DriverColors.emeraldText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: onCashOut,
                        child: const Text('Cash Out'),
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
