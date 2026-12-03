import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

class _FeedbackEntry {
  const _FeedbackEntry({
    required this.initials,
    required this.name,
    required this.place,
    required this.score,
    required this.quote,
    required this.waybill,
    required this.time,
    required this.badge,
  });

  final String initials;
  final String name;
  final String place;
  final String score;
  final String quote;
  final String waybill;
  final String time;
  final String badge;
}

const List<_FeedbackEntry> _kFeedback = <_FeedbackEntry>[
  _FeedbackEntry(
    initials: 'RS',
    name: 'Rajesh Sharma',
    place: 'Kalyani Tech Park, BLR',
    score: '5.0',
    quote:
        '“Fast & very careful handling. Unloaded at Dock 4 with clean signature.”',
    waybill: '#WB-9042-KA',
    time: 'Yesterday, 16:40',
    badge: 'Fast Dock Turnaround',
  ),
  _FeedbackEntry(
    initials: 'AM',
    name: 'Anand Murthy',
    place: 'Peenya Industrial Corp',
    score: '5.0',
    quote:
        '“Arrived 10 minutes early. Secured palletized goods with heavy tarpaulin without asking.”',
    waybill: '#WB-8831-TN',
    time: '3 days ago',
    badge: 'Careful Cargo Handling',
  ),
  _FeedbackEntry(
    initials: 'SK',
    name: 'Suresh K.',
    place: 'APMC Yard Gateway',
    score: '4.0',
    quote:
        '“Cargo in great condition. Minor traffic delay near toll junction but communicated ahead.”',
    waybill: '#WB-8702-KA',
    time: 'Oct 24, 11:15',
    badge: 'Punctual & Reliable',
  ),
];

/// D46 — Ratings & Feedback (Filterable Compliments & Telematics Audit).
class D46RatingsFeedbackScreen extends StatelessWidget {
  const D46RatingsFeedbackScreen({
    super.key,
    required this.controller,
    required this.onInitiateAudit,
    required this.onBack,
    required this.onSosTap,
    required this.onHelpTap,
    required this.onProfileTap,
  });

  final DriverOperationsController controller;
  final VoidCallback onInitiateAudit;
  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onHelpTap;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, _) {
        final String selected = controller.complimentFilter;
        final List<_FeedbackEntry> items = _kFeedback.where((_FeedbackEntry f) {
          return selected == 'All Badges' || f.badge == selected;
        }).toList();

        return DriverResponsiveScrollScaffold(
          appBar: DriverSubpageHeader(
            title: 'Ratings & Feedback',
            subtitle: 'Platinum Tier • 98.4% Positive',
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
                              '4.92 / 5.0',
                              style: DriverTypography.headlineLg(
                                color: DriverColors.primary,
                              ),
                            ),
                            const DriverTagChip(
                              label: 'Top 5% SLA',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '428 verified dock & consignee ratings (Last 90 Days)',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s2,
                        children: const <Widget>[
                          DriverTagChip(label: 'Acceptance 96.4%'),
                          DriverTagChip(label: 'On-Time 98.5%'),
                          DriverTagChip(label: 'Completion 99.1%'),
                          DriverTagChip(label: '0 Claims in 6m'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                Text(
                  'Consignee Compliments (Tap to filter)',
                  style: DriverTypography.headlineSm(),
                ),
                const SizedBox(height: DriverSpacing.s2),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children:
                        const <String>[
                          'All Badges',
                          'Fast Dock Turnaround',
                          'Careful Cargo Handling',
                          'Punctual & Reliable',
                        ].map((String tag) {
                          final bool active = selected == tag;
                          return Padding(
                            padding: const EdgeInsets.only(
                              right: DriverSpacing.s2,
                            ),
                            child: ChoiceChip(
                              label: Text(tag),
                              selected: active,
                              onSelected: (_) =>
                                  controller.setComplimentFilter(tag),
                              selectedColor: DriverColors.primary,
                              labelStyle: DriverTypography.labelMd(
                                color: active
                                    ? Colors.white
                                    : DriverColors.onSurface,
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                ...items.map((_FeedbackEntry item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: DriverSpacing.s2),
                    child: DriverSurfaceCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              CircleAvatar(
                                radius: 18,
                                backgroundColor: DriverColors.primaryFixed,
                                child: Text(
                                  item.initials,
                                  style: DriverTypography.labelMd(
                                    color: DriverColors.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: DriverSpacing.s2),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      item.name,
                                      style: DriverTypography.labelLg(),
                                    ),
                                    Text(
                                      item.place,
                                      style: DriverTypography.labelSm(),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.star_rounded,
                                size: 16,
                                color: DriverColors.secondaryAmber,
                              ),
                              Text(
                                item.score,
                                style: DriverTypography.labelLg(),
                              ),
                            ],
                          ),
                          const SizedBox(height: DriverSpacing.s2),
                          Text(item.quote, style: DriverTypography.bodyMd()),
                          const SizedBox(height: 6),
                          SizedBox(
                            width: double.infinity,
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: <Widget>[
                                Text(
                                  '${item.waybill} • ${item.time}',
                                  style: DriverTypography.labelSm(),
                                ),
                                DriverTagChip(label: item.badge),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  color: DriverColors.surfaceContainerLow,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Unfair Dock Rating?',
                        style: DriverTypography.labelLg(),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Received an unfair rating due to traffic or gate queue? Dispute with telematics audit.',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      DriverActionButton(
                        label: 'Initiate Telematics Audit',
                        onPressed: onInitiateAudit,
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
