import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D41 — Help Center & Support Tickets.
class D41HelpCenterTicketsScreen extends StatefulWidget {
  const D41HelpCenterTicketsScreen({
    super.key,
    required this.onBack,
    required this.onSosTap,
    required this.onProfileTap,
    required this.onOpenHelpGuide,
  });

  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onProfileTap;
  final VoidCallback onOpenHelpGuide;

  @override
  State<D41HelpCenterTicketsScreen> createState() =>
      _D41HelpCenterTicketsScreenState();
}

class _D41HelpCenterTicketsScreenState
    extends State<D41HelpCenterTicketsScreen> {
  String _selectedTopic = 'Fare & Toll Discrepancy';
  final TextEditingController _ticketController = TextEditingController();
  bool _ticketCreated = false;

  @override
  void dispose() {
    _ticketController.dispose();
    super.dispose();
  }

  void _openRaiseTicketSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext ctx) {
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            DriverSpacing.s5,
            DriverSpacing.s5,
            DriverSpacing.s5,
            MediaQuery.of(ctx).viewInsets.bottom + DriverSpacing.s5,
          ),
          child: StatefulBuilder(
            builder: (BuildContext c, StateSetter setModal) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    'Raise Support Ticket',
                    style: DriverTypography.headlineSm(),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Wrap(
                    spacing: DriverSpacing.s2,
                    runSpacing: DriverSpacing.s2,
                    children:
                        <String>[
                          'Fare & Toll Discrepancy',
                          'POD / Customer Unreachable',
                          'App Crash / Telemetry Glitch',
                          'Penalty Waiver Request',
                        ].map((String cat) {
                          final bool selected = _selectedTopic == cat;
                          return ChoiceChip(
                            label: Text(cat),
                            selected: selected,
                            onSelected: (_) =>
                                setModal(() => _selectedTopic = cat),
                          );
                        }).toList(),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  TextField(
                    controller: _ticketController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Describe the Problem',
                      hintText: 'Reference waybill #WB-9042-KA...',
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s4),
                  DriverActionButton(
                    label: 'Submit Ticket',
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      setState(() => _ticketCreated = true);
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
        title: 'Help Center & Tickets',
        subtitle: '24/7 Priority Dispatch Desk',
        onBack: widget.onBack,
        onSosTap: widget.onSosTap,
        onProfileTap: widget.onProfileTap,
      ),
      builder: (BuildContext context, BoxConstraints constraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (_ticketCreated) ...<Widget>[
              DriverSurfaceCard(
                color: DriverColors.emeraldSoft,
                child: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.check_circle_rounded,
                      color: DriverColors.emerald,
                    ),
                    const SizedBox(width: DriverSpacing.s2),
                    Expanded(
                      child: Text(
                        'Ticket #TCK-4988 created ($_selectedTopic). 15 min SLA started.',
                        style: DriverTypography.labelLg(
                          color: DriverColors.emeraldText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: DriverSpacing.s3),
            ],
            DriverSurfaceCard(
              color: DriverColors.sosSoft,
              borderColor: DriverColors.sosCrimson.withValues(alpha: 0.3),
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
                    'Round-the-clock priority dispatcher & physical rescue link.',
                    style: DriverTypography.bodyMd(color: DriverColors.sosText),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  Wrap(
                    spacing: DriverSpacing.s2,
                    runSpacing: DriverSpacing.s2,
                    children: <Widget>[
                      ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Calling Driver Support 1800-419-8800...',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.call_rounded, size: 16),
                        label: const Text('Call 1800-419-8800'),
                      ),
                      OutlinedButton.icon(
                        onPressed: widget.onSosTap,
                        icon: const Icon(
                          Icons.warning_rounded,
                          size: 16,
                          color: DriverColors.sosCrimson,
                        ),
                        label: const Text('Open Safety SOS Console'),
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
                      children: const <Widget>[
                        DriverTagChip(
                          label: 'Recent Trip Assist',
                          backgroundColor: DriverColors.primaryFixed,
                          textColor: DriverColors.primary,
                        ),
                        Text('#WB-9042-KA • ₹1,350'),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Text(
                    'Peenya Industrial Area → Whitefield Hub 4',
                    style: DriverTypography.labelLg(),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Wrap(
                    spacing: DriverSpacing.s2,
                    runSpacing: DriverSpacing.s2,
                    children:
                        <String>[
                          'Fare Discrepancy',
                          'Toll Not Reimbursed',
                          'Customer Dispute',
                          'Payment Pending',
                        ].map((String issue) {
                          return ActionChip(
                            label: Text(issue),
                            onPressed: () {
                              setState(() => _selectedTopic = issue);
                              _openRaiseTicketSheet();
                            },
                          );
                        }).toList(),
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
                          'My Support Tickets (1 Active)',
                          style: DriverTypography.headlineSm(),
                        ),
                        const DriverTagChip(
                          label: 'In Progress',
                          backgroundColor: DriverColors.amberSoft,
                          textColor: DriverColors.amberText,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Text(
                    '#TCK-4921 • FASTag Toll Pass-Through Reimbursement',
                    style: DriverTypography.labelLg(),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Trip Ref: #WB-8831-TN • Agent Priya M (Senior Desk) • Today, 10:15 AM',
                    style: DriverTypography.labelSm(),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '"Toll plaza receipt verified. Reimbursing ₹45 directly to wallet within 2 hours."',
                    style: DriverTypography.bodyMd(),
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  OutlinedButton(
                    onPressed: _openRaiseTicketSheet,
                    child: const Text('Raise New Support Ticket'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverSurfaceCard(
              onTap: widget.onOpenHelpGuide,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          'Self-Serve Help Guides & Policy FAQ',
                          style: DriverTypography.headlineSm(),
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '• Fare & Wallet Payments (TDS Form 16A, FASTag sync)\n• Trip Execution & POD (OTP bypass, dock refusal)\n• Account, Quests & Grievance Officer Details',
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
