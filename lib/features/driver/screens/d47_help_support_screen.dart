import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D47 — Help & Support Topics & Statutory Grievance Policy.
class D47HelpSupportScreen extends StatelessWidget {
  const D47HelpSupportScreen({
    super.key,
    required this.onBack,
    required this.onSosTap,
    required this.onProfileTap,
    required this.onRaiseTicket,
  });

  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onProfileTap;
  final VoidCallback onRaiseTicket;

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      appBar: DriverSubpageHeader(
        title: 'Help & Support',
        subtitle: 'Help & Documentation • 24/7 Priority',
        onBack: onBack,
        onSosTap: onSosTap,
        onProfileTap: onProfileTap,
      ),
      builder: (BuildContext context, BoxConstraints constraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            DriverSurfaceCard(
              color: DriverColors.sosSoft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Urgent Issue on an Active Trip?',
                    style: DriverTypography.headlineSm(
                      color: DriverColors.sosText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Toll-Free Dispatch: 1800-419-8800 • Immediate Fleet Command link.',
                    style: DriverTypography.bodyMd(color: DriverColors.sosText),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  OutlinedButton.icon(
                    onPressed: onSosTap,
                    icon: const Icon(
                      Icons.crisis_alert_rounded,
                      color: DriverColors.sosCrimson,
                    ),
                    label: const Text('Open Safety SOS Console'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverSurfaceCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: const <Widget>[
                  ExpansionTile(
                    title: Text('Fare, Wallet & Instant Withdrawals'),
                    subtitle: Text('TDS deduction, IMPS settlement time'),
                    childrenPadding: EdgeInsets.all(DriverSpacing.s4),
                    children: <Widget>[
                      Text(
                        'Instant IMPS transfers settle within 15-45 minutes. 1% TDS applies under Sec 194C when PAN is seeded (20% without PAN).',
                      ),
                    ],
                  ),
                  Divider(height: 1),
                  ExpansionTile(
                    title: Text('Trip Execution, POD & Waiting Charges'),
                    subtitle: Text(
                      'Handshake OTP, waybill stamp, detention fees',
                    ),
                    childrenPadding: EdgeInsets.all(DriverSpacing.s4),
                    children: <Widget>[
                      Text(
                        'Free turnaround window is 90 mins at terminal docks. ₹120/hr applies automatically after 90 mins when geo-telemetry is active.',
                      ),
                    ],
                  ),
                  Divider(height: 1),
                  ExpansionTile(
                    title: Text('Vehicle & KYC Compliance'),
                    subtitle: Text('RC transfer, insurance renewal, fitness'),
                    childrenPadding: EdgeInsets.all(DriverSpacing.s4),
                    children: <Widget>[
                      Text(
                        'Commercial Goods Vehicle Fitness (Form 38) and PUC renewal must be uploaded 7 days before expiry to avoid allocation freeze.',
                      ),
                    ],
                  ),
                  Divider(height: 1),
                  ExpansionTile(
                    title: Text('Quests, Multipliers & Partner Tiers'),
                    subtitle: Text(
                      'Bonus rules, SLA dispute, commission waiver',
                    ),
                    childrenPadding: EdgeInsets.all(DriverSpacing.s4),
                    children: <Widget>[
                      Text(
                        'Gold and Platinum partners receive zero commission deductions on outbound return legs and priority docking lanes.',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverActionButton(
              label: 'Raise New Support Ticket',
              onPressed: onRaiseTicket,
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverSurfaceCard(
              color: DriverColors.surfaceContainerLow,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Statutory Grievance Redressal Cell',
                    style: DriverTypography.labelLg(),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Nodal Officer: Rajeshwar Sen (AVP - Compliance)\nEmail: grievance-transporter@fleetops.in\nResponse SLA: Resolution within 36 business hours',
                    style: DriverTypography.bodyMd(),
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
