import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D39 — Profile and Account Settings Hub (Account tab).
class D39ProfileAccountSettingsScreen extends StatelessWidget {
  const D39ProfileAccountSettingsScreen({
    super.key,
    required this.controller,
    required this.onWithdrawWallet,
    required this.onOpenFleet,
    required this.onOpenDocuments,
    required this.onOpenRatings,
    required this.onOpenHelp,
    required this.onOpenSos,
    required this.onOpenRefer,
    required this.onOpenFullSettings,
    required this.onNotificationTap,
    required this.onLogoutConfirmed,
    required this.onNavTap,
  });

  final DriverOperationsController controller;
  final VoidCallback onWithdrawWallet;
  final VoidCallback onOpenFleet;
  final VoidCallback onOpenDocuments;
  final VoidCallback onOpenRatings;
  final VoidCallback onOpenHelp;
  final VoidCallback onOpenSos;
  final VoidCallback onOpenRefer;
  final VoidCallback onOpenFullSettings;
  final VoidCallback onNotificationTap;
  final VoidCallback onLogoutConfirmed;
  final ValueChanged<int> onNavTap;

  void _confirmLogout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('End Duty Shift & Logout?'),
          content: const Text(
            'Logging out will mark your status as Off-Duty. Ongoing job radar tracking will pause.',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Stay On Duty'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                onLogoutConfirmed();
              },
              child: const Text('Confirm Logout'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, _) {
        return DriverResponsiveScrollScaffold(
          appBar: DriverTabHeader(
            title: 'Profile & Settings',
            showOnlineDot: controller.isOnline,
            onNotificationTap: onNotificationTap,
            onProfileTap: onOpenFullSettings,
          ),
          bottomNavigationBar: DriverBottomNavBar(
            currentIndex: 3,
            onTap: onNavTap,
          ),
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          CircleAvatar(
                            radius: 26,
                            backgroundColor: DriverColors.primaryFixed,
                            child: Text(
                              'RK',
                              style: DriverTypography.headlineSm(
                                color: DriverColors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: DriverSpacing.s3),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  'Rajesh Kumar',
                                  style: DriverTypography.headlineSm(),
                                ),
                                Text(
                                  'Partner ID: #DRV-88219 • Joined Oct 2022',
                                  style: DriverTypography.bodyMd(),
                                ),
                              ],
                            ),
                          ),
                          const DriverTagChip(
                            label: 'Verified',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                            icon: Icons.verified_rounded,
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s2,
                        children: const <Widget>[
                          DriverTagChip(
                            label: '4.92 (1,480+ Trips)',
                            icon: Icons.star_rounded,
                          ),
                          DriverTagChip(
                            label: 'Platinum Transporter',
                            backgroundColor: DriverColors.amberSoft,
                            textColor: DriverColors.amberText,
                            icon: Icons.workspace_premium_rounded,
                          ),
                        ],
                      ),
                      const Divider(height: DriverSpacing.s4),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  'Available Balance',
                                  style: DriverTypography.labelSm(),
                                ),
                                Text(
                                  '₹4,820.00',
                                  style: DriverTypography.headlineMd(
                                    color: DriverColors.emeraldText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            onPressed: onWithdrawWallet,
                            child: const Text('Withdraw'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  onTap: onOpenFullSettings,
                  color: DriverColors.surfaceContainerLow,
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.local_shipping_rounded,
                        color: DriverColors.primary,
                      ),
                      const SizedBox(width: DriverSpacing.s3),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              controller.primaryVehicleIndex == 0
                                  ? 'Tata Ace Gold • KA-01-AK-4829'
                                  : 'Bolero Maxi • KA-04-MB-1288',
                              style: DriverTypography.labelLg(),
                            ),
                            Text(
                              'Nav: ${controller.preferredNavApp} • Floating Radar ${controller.floatingBubbleEnabled ? 'On' : 'Off'}',
                              style: DriverTypography.bodyMd(),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: <Widget>[
                      _ProfileMenuRow(
                        icon: Icons.local_shipping_outlined,
                        title: 'My Vehicles & Fleet',
                        subtitle: '2 Vehicles registered (1 Active)',
                        onTap: onOpenFleet,
                      ),
                      const Divider(height: 1),
                      _ProfileMenuRow(
                        icon: Icons.assignment_turned_in_outlined,
                        title: 'Driver KYC & Documents',
                        subtitle: 'DL, RC, Aadhaar • Insurance renew in 45d',
                        onTap: onOpenDocuments,
                      ),
                      const Divider(height: 1),
                      _ProfileMenuRow(
                        icon: Icons.account_balance_outlined,
                        title: 'Bank Account & Payouts',
                        subtitle: 'HDFC Bank •• 9104 • Instant IMPS Active',
                        onTap: onWithdrawWallet,
                      ),
                      const Divider(height: 1),
                      _ProfileMenuRow(
                        icon: Icons.star_outline_rounded,
                        title: 'Ratings, Scorecard & Reviews',
                        subtitle: '4.92 Rating • 98.5% On-Time SLA',
                        onTap: onOpenRatings,
                      ),
                      const Divider(height: 1),
                      _ProfileMenuRow(
                        icon: Icons.card_giftcard_rounded,
                        title: 'Refer & Earn ₹2,000',
                        subtitle: 'Code: RAJESH882 • 7 drivers referred',
                        onTap: onOpenRefer,
                      ),
                      const Divider(height: 1),
                      _ProfileMenuRow(
                        icon: Icons.sos_rounded,
                        title: 'Emergency SOS & Safety Contacts',
                        subtitle: '2 Emergency Contacts configured',
                        iconColor: DriverColors.sosCrimson,
                        onTap: onOpenSos,
                      ),
                      const Divider(height: 1),
                      _ProfileMenuRow(
                        icon: Icons.help_outline_rounded,
                        title: 'Help Center & Ticket Support',
                        subtitle: '24/7 Transporter Dispatch Desk',
                        onTap: onOpenHelp,
                      ),
                      const Divider(height: 1),
                      _ProfileMenuRow(
                        icon: Icons.tune_rounded,
                        title: 'Terminal & Hardware Preferences',
                        subtitle: 'Language, Sunlight Boost, Offline Cache',
                        onTap: onOpenFullSettings,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s4),
                OutlinedButton.icon(
                  onPressed: () => _confirmLogout(context),
                  icon: const Icon(
                    Icons.logout_rounded,
                    color: DriverColors.error,
                  ),
                  label: Text(
                    'Log Out from Driver Terminal',
                    style: DriverTypography.labelLg(color: DriverColors.error),
                  ),
                ),
                const SizedBox(height: DriverSpacing.s2),
                Text(
                  'v4.12.8 (Build 942) • Device Node: BLR-HUB-42',
                  style: DriverTypography.labelSm(),
                  textAlign: TextAlign.center,
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _ProfileMenuRow extends StatelessWidget {
  const _ProfileMenuRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.iconColor = DriverColors.primary,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: DriverTypography.labelLg()),
      subtitle: Text(subtitle, style: DriverTypography.bodyMd()),
      trailing: const Icon(Icons.chevron_right_rounded),
    );
  }
}
