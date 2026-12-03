import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

class _TripRecord {
  const _TripRecord({
    required this.id,
    required this.badge,
    required this.time,
    required this.amount,
    required this.pickup,
    required this.drop,
    required this.cargo,
    required this.distance,
    required this.category,
  });

  final String id;
  final String badge;
  final String time;
  final String amount;
  final String pickup;
  final String drop;
  final String cargo;
  final String distance;
  final String category;
}

const List<_TripRecord> _kTrips = <_TripRecord>[
  _TripRecord(
    id: '#WB-9042-KA',
    badge: 'Paid · Instant',
    time: 'Today, 11:42 AM',
    amount: '₹1,350.00',
    pickup: 'Peenya Ind. Area Dock 4B (10:28 AM)',
    drop: 'Kalyani Tech Park, Whitefield (11:42 AM)',
    cargo: '12 Crates (550 kg) · Tata Ace • Includes ₹100 Tip',
    distance: '29.2 km · 1h 14m',
    category: 'Completed',
  ),
  _TripRecord(
    id: '#WB-8831-TN',
    badge: 'Paid',
    time: 'Yesterday, 04:30 PM',
    amount: '₹1,620.00',
    pickup: 'Yeshwanthpur APMC Yard (02:55 PM)',
    drop: 'Electronic City Phase 1 (04:30 PM)',
    cargo: '24 Sacks (720 kg) · Bolero Maxi • +₹150 Surge',
    distance: '34.0 km · 1h 35m',
    category: 'Incentive Trips',
  ),
  _TripRecord(
    id: '#WB-8702-KA',
    badge: 'Paid',
    time: 'Yesterday, 11:15 AM',
    amount: '₹1,180.00',
    pickup: 'Rajajinagar Industrial Town (10:05 AM)',
    drop: 'Bommasandra Industrial Area (11:15 AM)',
    cargo: 'Machine Spares (420 kg) · Tata Ace',
    distance: '28.5 km · 1h 10m',
    category: 'Completed',
  ),
  _TripRecord(
    id: '#WB-8544-KA',
    badge: 'Disputed / Adjusted',
    time: 'Wed, Oct 22, 06:15 PM',
    amount: '₹1,950.00',
    pickup: 'Nelamangala Toll Hub (04:30 PM)',
    drop: 'K.R. Puram Railway Goods Shed (06:15 PM)',
    cargo: 'Palletized Electronics (680 kg) • ₹500 Milestone',
    distance: '38.8 km · 1h 45m',
    category: 'Disputed / Adjusted',
  ),
];

/// D36 — Trip History List (Orders tab).
class D36TripHistoryListScreen extends StatelessWidget {
  const D36TripHistoryListScreen({
    super.key,
    required this.controller,
    required this.onTripTap,
    required this.onNotificationTap,
    required this.onProfileTap,
    required this.onNavTap,
  });

  final DriverOperationsController controller;
  final ValueChanged<String> onTripTap;
  final VoidCallback onNotificationTap;
  final VoidCallback onProfileTap;
  final ValueChanged<int> onNavTap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, _) {
        final String filter = controller.tripHistoryFilter;
        final String query = controller.tripSearchQuery.trim().toLowerCase();
        final List<_TripRecord> visible = _kTrips.where((_TripRecord t) {
          final bool matchFilter =
              filter == 'All Trips' || t.category == filter;
          final bool matchQuery =
              query.isEmpty ||
              t.id.toLowerCase().contains(query) ||
              t.pickup.toLowerCase().contains(query) ||
              t.drop.toLowerCase().contains(query);
          return matchFilter && matchQuery;
        }).toList();

        return DriverResponsiveScrollScaffold(
          appBar: DriverTabHeader(
            title: 'Trip History',
            showOnlineDot: controller.isOnline,
            onNotificationTap: onNotificationTap,
            onProfileTap: onProfileTap,
          ),
          bottomNavigationBar: DriverBottomNavBar(
            currentIndex: 1,
            onTap: onNavTap,
          ),
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextField(
                  onChanged: controller.setTripSearch,
                  decoration: const InputDecoration(
                    hintText: 'Search waybill ID or warehouse...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children:
                        const <String>[
                          'All Trips',
                          'Completed',
                          'Incentive Trips',
                          'Disputed / Adjusted',
                        ].map((String item) {
                          final bool selected = filter == item;
                          return Padding(
                            padding: const EdgeInsets.only(
                              right: DriverSpacing.s2,
                            ),
                            child: ChoiceChip(
                              label: Text(item),
                              selected: selected,
                              onSelected: (_) => controller.setTripFilter(item),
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
                DriverSurfaceCard(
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
                            Text(
                              'Week 43 • Oct 20 - Oct 26, 2024',
                              style: DriverTypography.labelLg(
                                color: DriverColors.primary,
                              ),
                            ),
                            const DriverTagChip(
                              label: '100% On-Time',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: <Widget>[
                            Text(
                              '₹14,850 Net Earned',
                              style: DriverTypography.headlineMd(),
                            ),
                            Text(
                              '24 Trips • 482 km',
                              style: DriverTypography.labelMd(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                ...visible.map((_TripRecord t) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: DriverSpacing.s3),
                    child: DriverSurfaceCard(
                      onTap: () => onTripTap(t.id),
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
                                  t.id,
                                  style: DriverTypography.headlineSm(),
                                ),
                                Text(
                                  t.amount,
                                  style: DriverTypography.headlineSm(
                                    color: DriverColors.emeraldText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            spacing: DriverSpacing.s2,
                            runSpacing: DriverSpacing.s1,
                            children: <Widget>[
                              DriverTagChip(
                                label: t.badge,
                                backgroundColor: DriverColors.emeraldSoft,
                                textColor: DriverColors.emeraldText,
                              ),
                              Text(t.time, style: DriverTypography.labelSm()),
                            ],
                          ),
                          const SizedBox(height: DriverSpacing.s2),
                          Text(
                            'From: ${t.pickup}',
                            style: DriverTypography.bodyMd(),
                          ),
                          Text(
                            'To: ${t.drop}',
                            style: DriverTypography.bodyMd(),
                          ),
                          const SizedBox(height: DriverSpacing.s2),
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  '${t.cargo} • ${t.distance}',
                                  style: DriverTypography.labelSm(),
                                ),
                              ),
                              const Icon(
                                Icons.chevron_right_rounded,
                                color: DriverColors.primary,
                              ),
                            ],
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
