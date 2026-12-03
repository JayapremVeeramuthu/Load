import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

class _AlertEntry {
  const _AlertEntry({
    required this.title,
    required this.time,
    required this.body,
    required this.category,
    required this.ctaLabel,
    required this.group,
    this.isUrgent = false,
  });

  final String title;
  final String time;
  final String body;
  final String category;
  final String ctaLabel;
  final String group;
  final bool isUrgent;
}

const List<_AlertEntry> _kAlerts = <_AlertEntry>[
  _AlertEntry(
    title: 'Wallet Credited Instantly',
    time: 'Today • 11:43 AM',
    body:
        '₹1,350.00 credited instantly for completed trip #WB-9042-KA (including ₹100 customer tip).',
    category: 'Wallet & Payouts',
    ctaLabel: 'View Wallet',
    group: 'Today',
  ),
  _AlertEntry(
    title: 'Weekend Incentive Quest',
    time: 'Today • 11:45 AM',
    body:
        'You completed 26 of 30 trips! Only 4 trips left to unlock your ₹1,500 Weekend Bonus.',
    category: 'Job Offers',
    ctaLabel: 'View Quests',
    group: 'Today',
  ),
  _AlertEntry(
    title: 'High Demand Surge 1.3x',
    time: 'Today • 09:15 AM',
    body:
        'Surge 1.3x active in Whitefield EPIP zone. Extra ₹150 per haul guaranteed within 45 mins.',
    category: 'Job Offers',
    ctaLabel: 'Open Dispatch',
    group: 'Today',
  ),
  _AlertEntry(
    title: 'Compliance Document Alert',
    time: 'Yesterday • 04:30 PM',
    body:
        'PUC certificate for standby vehicle KA-04-MB-1288 expires in 4 days. Upload renewal to prevent duty lock.',
    category: 'Compliance',
    ctaLabel: 'Upload PUC',
    group: 'Yesterday',
    isUrgent: true,
  ),
  _AlertEntry(
    title: 'Support Desk Response',
    time: 'Yesterday • 02:10 PM',
    body:
        'Senior Agent Priya M. replied to Ticket #TCK-4921 regarding toll reimbursement claim at Hosur Plaza.',
    category: 'Safety',
    ctaLabel: 'Open Ticket',
    group: 'Yesterday',
  ),
];

/// D49 — Notifications Feed.
class D49NotificationsFeedScreen extends StatelessWidget {
  const D49NotificationsFeedScreen({
    super.key,
    required this.controller,
    required this.onBack,
    required this.onSosTap,
    required this.onHelpTap,
    required this.onProfileTap,
    required this.onOpenWallet,
    required this.onOpenQuests,
    required this.onOpenDocuments,
    required this.onOpenTickets,
  });

  final DriverOperationsController controller;
  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onHelpTap;
  final VoidCallback onProfileTap;
  final VoidCallback onOpenWallet;
  final VoidCallback onOpenQuests;
  final VoidCallback onOpenDocuments;
  final VoidCallback onOpenTickets;

  VoidCallback _resolveAction(String category) {
    switch (category) {
      case 'Wallet & Payouts':
        return onOpenWallet;
      case 'Job Offers':
        return onOpenQuests;
      case 'Compliance':
        return onOpenDocuments;
      default:
        return onOpenTickets;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, _) {
        final String filter = controller.notificationFilter;
        final List<_AlertEntry> visible = _kAlerts.where((_AlertEntry e) {
          if (filter == 'All') return true;
          return e.category == filter;
        }).toList();

        return DriverResponsiveScrollScaffold(
          appBar: DriverSubpageHeader(
            title: 'Notifications Feed',
            subtitle: '${controller.unreadNotifications} Unread Alerts',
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
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      'Activity Center',
                      style: DriverTypography.headlineSm(),
                    ),
                    TextButton.icon(
                      onPressed: controller.markAllNotificationsRead,
                      icon: const Icon(Icons.done_all_rounded, size: 18),
                      label: const Text('Mark all as read'),
                    ),
                  ],
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children:
                        const <String>[
                          'All',
                          'Job Offers',
                          'Wallet & Payouts',
                          'Compliance',
                          'Safety',
                        ].map((String item) {
                          final bool selected = filter == item;
                          return Padding(
                            padding: const EdgeInsets.only(
                              right: DriverSpacing.s2,
                            ),
                            child: ChoiceChip(
                              label: Text(item),
                              selected: selected,
                              onSelected: (_) =>
                                  controller.setNotificationFilter(item),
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
                if (visible.isEmpty)
                  DriverSurfaceCard(
                    child: Column(
                      children: <Widget>[
                        const Icon(
                          Icons.filter_list_off_rounded,
                          size: 36,
                          color: DriverColors.outline,
                        ),
                        const SizedBox(height: DriverSpacing.s2),
                        Text(
                          'No alerts found',
                          style: DriverTypography.headlineSm(),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "There are no updates in this category right now. You're completely up to date.",
                          style: DriverTypography.bodyMd(),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                else
                  ...visible.map((_AlertEntry entry) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: DriverSpacing.s2),
                      child: DriverSurfaceCard(
                        borderColor: entry.isUrgent
                            ? DriverColors.sosCrimson.withValues(alpha: 0.4)
                            : DriverColors.borderSubtle,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            SizedBox(
                              width: double.infinity,
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 4,
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: <Widget>[
                                  Text(
                                    entry.title,
                                    style: DriverTypography.labelLg(
                                      color: entry.isUrgent
                                          ? DriverColors.sosText
                                          : DriverColors.onSurface,
                                    ),
                                  ),
                                  Text(
                                    entry.time,
                                    style: DriverTypography.labelSm(),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(entry.body, style: DriverTypography.bodyMd()),
                            const SizedBox(height: DriverSpacing.s2),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton.icon(
                                onPressed: _resolveAction(entry.category),
                                icon: const Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 16,
                                ),
                                label: Text(entry.ctaLabel),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
              ],
            );
          },
        );
      },
    );
  }
}
