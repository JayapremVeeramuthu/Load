import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D40 — Driver Ratings, Scorecard and Feedback.
class D40RatingsScorecardScreen extends StatelessWidget {
  const D40RatingsScorecardScreen({
    super.key,
    required this.onBack,
    required this.onSosTap,
    required this.onHelpTap,
    required this.onProfileTap,
    required this.onViewAllFeedback,
    required this.onDisputeRating,
  });

  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onHelpTap;
  final VoidCallback onProfileTap;
  final VoidCallback onViewAllFeedback;
  final VoidCallback onDisputeRating;

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      appBar: DriverSubpageHeader(
        title: 'Ratings & Scorecard',
        subtitle: 'Platinum Transporter Status',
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
                    label: 'Top 5% rated • Bengaluru Metropolitan',
                    backgroundColor: DriverColors.amberSoft,
                    textColor: DriverColors.amberText,
                    icon: Icons.military_tech_rounded,
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.end,
                    children: <Widget>[
                      Text(
                        '4.92',
                        style: DriverTypography.displayLgMobile(
                          color: Colors.white,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          '/ 5.0',
                          style: DriverTypography.headlineSm(
                            color: DriverColors.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Based on 428 ratings in the last 90 days',
                    style: DriverTypography.bodyMd(
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            Text(
              'Core Operating Metrics (Last 30 Days)',
              style: DriverTypography.headlineSm(),
            ),
            const SizedBox(height: DriverSpacing.s2),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints box) {
                if (box.maxWidth < 330) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: const <Widget>[
                      _ScoreMetricBox(
                        title: 'Acceptance',
                        value: '96.4%',
                        badge: 'Excellent',
                      ),
                      SizedBox(height: DriverSpacing.s2),
                      _ScoreMetricBox(
                        title: 'On-Time',
                        value: '98.5%',
                        badge: 'Optimal',
                      ),
                      SizedBox(height: DriverSpacing.s2),
                      _ScoreMetricBox(
                        title: 'Completion',
                        value: '99.1%',
                        badge: 'Superb',
                      ),
                    ],
                  );
                }
                return Row(
                  children: const <Widget>[
                    Expanded(
                      child: _ScoreMetricBox(
                        title: 'Acceptance',
                        value: '96.4%',
                        badge: 'Excellent',
                      ),
                    ),
                    SizedBox(width: DriverSpacing.s2),
                    Expanded(
                      child: _ScoreMetricBox(
                        title: 'On-Time',
                        value: '98.5%',
                        badge: 'Optimal',
                      ),
                    ),
                    SizedBox(width: DriverSpacing.s2),
                    Expanded(
                      child: _ScoreMetricBox(
                        title: 'Completion',
                        value: '99.1%',
                        badge: 'Superb',
                      ),
                    ),
                  ],
                );
              },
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
                          'Driver Compliments',
                          style: DriverTypography.headlineSm(),
                        ),
                        const DriverTagChip(label: '440 Received'),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Wrap(
                    spacing: DriverSpacing.s2,
                    runSpacing: DriverSpacing.s2,
                    children: const <Widget>[
                      DriverTagChip(
                        label: 'Fast Dock Turnaround (142)',
                        icon: Icons.timer_rounded,
                      ),
                      DriverTagChip(
                        label: 'Careful Cargo Handling (118)',
                        icon: Icons.verified_rounded,
                      ),
                      DriverTagChip(
                        label: 'Punctual & Reliable (96)',
                        icon: Icons.schedule_rounded,
                      ),
                      DriverTagChip(
                        label: 'Polite & Professional (84)',
                        icon: Icons.sentiment_very_satisfied_rounded,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                Text(
                  'Consignee & Shipper Reviews',
                  style: DriverTypography.headlineSm(),
                ),
                TextButton(
                  onPressed: onViewAllFeedback,
                  child: const Text('View All'),
                ),
              ],
            ),
            const _ReviewCard(
              initials: 'RS',
              name: 'Rajesh Sharma',
              company: 'Kalyani Tech Park',
              rating: '5.0',
              review:
                  '“Fast & very careful handling. Unloaded at Dock 4 with clean signature. Extremely cooperative during bay inspection.”',
              meta: 'Trip #WB-9042-KA • Yesterday',
            ),
            const SizedBox(height: DriverSpacing.s2),
            const _ReviewCard(
              initials: 'AM',
              name: 'Anand Murthy',
              company: 'Peenya Industrial Corp',
              rating: '5.0',
              review:
                  '“Arrived 10 minutes early. Secured palletized goods with heavy tarpaulin without asking. Recommended transporter.”',
              meta: 'Trip #WB-8831-TN • 3 days ago',
            ),
            const SizedBox(height: DriverSpacing.s2),
            const _ReviewCard(
              initials: 'SK',
              name: 'Suresh K.',
              company: 'APMC Yard',
              rating: '4.0',
              review:
                  '“Cargo in great condition. Minor traffic delay near toll junction but communicated ahead via phone.”',
              meta: 'Trip #WB-8702-KA • Oct 22',
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverSurfaceCard(
              color: DriverColors.surfaceContainerLow,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(
                        Icons.lightbulb_outline_rounded,
                        color: DriverColors.primary,
                      ),
                      const SizedBox(width: DriverSpacing.s2),
                      Expanded(
                        child: Text(
                          'Pro Partner Tips',
                          style: DriverTypography.labelLg(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '• Keep Handshake OTP ready at dropoff to save up to 6 minutes of dock wait time.\n• Take high-res POD waybill photos to speed up instant wallet settlement.',
                    style: DriverTypography.bodyMd(),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  OutlinedButton(
                    onPressed: onDisputeRating,
                    child: const Text('Dispute an Unfair Rating with Support'),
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

class _ScoreMetricBox extends StatelessWidget {
  const _ScoreMetricBox({
    required this.title,
    required this.value,
    required this.badge,
  });

  final String title;
  final String value;
  final String badge;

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
          const SizedBox(height: 4),
          DriverTagChip(
            label: badge,
            backgroundColor: DriverColors.emeraldSoft,
            textColor: DriverColors.emeraldText,
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.initials,
    required this.name,
    required this.company,
    required this.rating,
    required this.review,
    required this.meta,
  });

  final String initials;
  final String name;
  final String company;
  final String rating;
  final String review;
  final String meta;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              CircleAvatar(
                radius: 18,
                backgroundColor: DriverColors.primaryFixed,
                child: Text(
                  initials,
                  style: DriverTypography.labelMd(color: DriverColors.primary),
                ),
              ),
              const SizedBox(width: DriverSpacing.s2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(name, style: DriverTypography.labelLg()),
                    Text(company, style: DriverTypography.labelSm()),
                  ],
                ),
              ),
              const Icon(
                Icons.star_rounded,
                color: DriverColors.secondaryAmber,
                size: 16,
              ),
              const SizedBox(width: 2),
              Text(rating, style: DriverTypography.labelLg()),
            ],
          ),
          const SizedBox(height: DriverSpacing.s2),
          Text(review, style: DriverTypography.bodyMd()),
          const SizedBox(height: 4),
          Text(meta, style: DriverTypography.labelSm()),
        ],
      ),
    );
  }
}
