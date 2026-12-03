import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D37 — Trip Detail Receipt.
class D37TripDetailReceiptScreen extends StatefulWidget {
  const D37TripDetailReceiptScreen({
    super.key,
    this.waybillId = '#WB-9042-KA',
    required this.onBack,
    required this.onHelpTap,
    required this.onProfileTap,
    required this.onDisputeSubmitted,
  });

  final String waybillId;
  final VoidCallback onBack;
  final VoidCallback onHelpTap;
  final VoidCallback onProfileTap;
  final VoidCallback onDisputeSubmitted;

  @override
  State<D37TripDetailReceiptScreen> createState() =>
      _D37TripDetailReceiptScreenState();
}

class _D37TripDetailReceiptScreenState
    extends State<D37TripDetailReceiptScreen> {
  String _disputeReason = 'FASTag toll deduction mismatch';

  void _openDisputeSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext ctx) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(DriverSpacing.s5),
          child: StatefulBuilder(
            builder: (BuildContext c, StateSetter setModal) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    'Report Fare Discrepancy (${widget.waybillId})',
                    style: DriverTypography.headlineSm(),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Text(
                    'Dispatch operations will review telemetry logs within 15 minutes.',
                    style: DriverTypography.bodyMd(),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  ...<String>[
                    'FASTag toll deduction mismatch',
                    'Weight bonus slab discrepancy',
                    'Dock wait time calculation error',
                  ].map((String reason) {
                    final bool selected = _disputeReason == reason;
                    return ListTile(
                      onTap: () => setModal(() => _disputeReason = reason),
                      leading: Icon(
                        selected
                            ? Icons.radio_button_checked_rounded
                            : Icons.radio_button_unchecked_rounded,
                        color: DriverColors.primary,
                      ),
                      title: Text(reason, style: DriverTypography.bodyMd()),
                    );
                  }),
                  const SizedBox(height: DriverSpacing.s3),
                  DriverActionButton(
                    label: 'Submit Ticket',
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      widget.onDisputeSubmitted();
                    },
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      appBar: DriverSubpageHeader(
        title: 'Trip Detail Receipt',
        subtitle: widget.waybillId,
        showSos: false,
        showHelp: true,
        onBack: widget.onBack,
        onHelpTap: widget.onHelpTap,
        onProfileTap: widget.onProfileTap,
      ),
      builder: (BuildContext context, BoxConstraints constraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            DriverSurfaceCard(
              color: DriverColors.primaryFixed.withValues(alpha: 0.35),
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
                        const DriverTagChip(
                          label: 'Trip Completed & Settled',
                          backgroundColor: DriverColors.emeraldSoft,
                          textColor: DriverColors.emeraldText,
                          icon: Icons.check_circle_rounded,
                        ),
                        Text(
                          widget.waybillId,
                          style: DriverTypography.labelLg(
                            color: DriverColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  Text(
                    '₹1,336.50',
                    style: DriverTypography.displayLgMobile(
                      color: DriverColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Thursday, 24 Oct 2024 · 10:28 AM to 11:42 AM (1h 14m)',
                    style: DriverTypography.bodyMd(),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  Wrap(
                    spacing: DriverSpacing.s2,
                    runSpacing: DriverSpacing.s2,
                    children: const <Widget>[
                      DriverTagChip(label: 'Distance: 29.4 km'),
                      DriverTagChip(label: 'Tata Ace · KA-01-AK-4829'),
                      DriverTagChip(label: 'On-Time (99.8%)'),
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
                  Text('Transit Route', style: DriverTypography.headlineSm()),
                  const SizedBox(height: DriverSpacing.s3),
                  const _TimelineStop(
                    title: 'Origin · Pickup (Bay 4B)',
                    place: 'ABC Logistics Hub, Peenya Industrial Area',
                    time: 'In: 09:28 AM • Depart: 10:28 AM',
                    color: DriverColors.primary,
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  const _TimelineStop(
                    title: 'Destination · Delivered (Tower Delta)',
                    place: 'Kalyani Tech Park, Whitefield EPIP Zone',
                    time: 'Arrived: 11:32 AM • Signed: 11:42 AM',
                    color: DriverColors.emerald,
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
                          'Consignee & POD Verification',
                          style: DriverTypography.headlineSm(),
                        ),
                        const DriverTagChip(
                          label: 'Verified',
                          backgroundColor: DriverColors.emeraldSoft,
                          textColor: DriverColors.emeraldText,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Text(
                    'Rajesh Sharma • Inward Logistics Lead · Kalyani Tech',
                    style: DriverTypography.labelLg(),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Handshake OTP ● 8429 • Dock Cargo Verified • Signed at 11:42 AM IST',
                    style: DriverTypography.bodyMd(),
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
                          'Fare Receipt Breakdown',
                          style: DriverTypography.headlineSm(),
                        ),
                        const DriverTagChip(label: 'GST Compliant'),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  const _ReceiptRow('Base Transit Fare (29.2 km)', '₹850.00'),
                  const _ReceiptRow(
                    'Weight Slab Allowance (550 kg)',
                    '+₹220.00',
                  ),
                  const _ReceiptRow('Fast Turnaround Dock Bonus', '+₹130.00'),
                  const _ReceiptRow(
                    'FASTag Toll Pass-Through (#T892)',
                    '₹50.00',
                  ),
                  const _ReceiptRow('Consignee Customer Tip', '+₹100.00'),
                  const Divider(height: DriverSpacing.s3),
                  const _ReceiptRow('Gross Trip Earnings', '₹1,350.00'),
                  const _ReceiptRow(
                    'Platform Service Fee (0% Promo)',
                    '-₹0.00',
                  ),
                  const _ReceiptRow('Transporter TDS (1% Sec 194C)', '-₹13.50'),
                  const Divider(height: DriverSpacing.s3),
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text(
                          'Net Credited to Driver Wallet',
                          style: DriverTypography.headlineSm(),
                        ),
                        Text(
                          '₹1,336.50',
                          style: DriverTypography.headlineSm(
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
            OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Tax Invoice PDF saved to downloads'),
                  ),
                );
              },
              icon: const Icon(Icons.picture_as_pdf_rounded),
              label: const Text('Download Official Tax Invoice (PDF)'),
            ),
            const SizedBox(height: DriverSpacing.s2),
            TextButton.icon(
              onPressed: _openDisputeSheet,
              icon: const Icon(
                Icons.report_problem_outlined,
                color: DriverColors.error,
              ),
              label: Text(
                'Report Fare Discrepancy or Toll Issue',
                style: DriverTypography.labelLg(color: DriverColors.error),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _TimelineStop extends StatelessWidget {
  const _TimelineStop({
    required this.title,
    required this.place,
    required this.time,
    required this.color,
  });

  final String title;
  final String place;
  final String time;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Icon(Icons.radio_button_checked_rounded, color: color, size: 18),
        const SizedBox(width: DriverSpacing.s2),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: DriverTypography.labelLg()),
              Text(place, style: DriverTypography.bodyMd()),
              Text(time, style: DriverTypography.labelSm()),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  const _ReceiptRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          spacing: 8,
          runSpacing: 2,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            Text(label, style: DriverTypography.bodyMd()),
            Text(value, style: DriverTypography.labelLg()),
          ],
        ),
      ),
    );
  }
}
