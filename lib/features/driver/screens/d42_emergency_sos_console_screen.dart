import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

const List<String> _kSosSituations = <String>[
  'Road Accident / Collision',
  'Cargo Hijack / Theft Threat',
  'Vehicle Breakdown / Engine Fire',
  'Medical Emergency',
  'Unsafe Route / Roadblock',
];

/// D42 — Emergency SOS Console.
class D42EmergencySosConsoleScreen extends StatelessWidget {
  const D42EmergencySosConsoleScreen({
    super.key,
    required this.controller,
    required this.onBack,
    required this.onHelpTap,
    required this.onProfileTap,
    required this.onOpenLiveTrigger,
  });

  final DriverOperationsController controller;
  final VoidCallback onBack;
  final VoidCallback onHelpTap;
  final VoidCallback onProfileTap;
  final VoidCallback onOpenLiveTrigger;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, _) {
        return DriverResponsiveScrollScaffold(
          appBar: DriverSubpageHeader(
            title: 'Emergency SOS Console',
            subtitle: 'Priority-0 Protocol • Level 1 Dispatch',
            showSos: false,
            showHelp: true,
            onBack: onBack,
            onHelpTap: onHelpTap,
            onProfileTap: onProfileTap,
          ),
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (controller.sosTriggered) ...<Widget>[
                  DriverSurfaceCard(
                    color: DriverColors.sosSoft,
                    borderColor: DriverColors.sosCrimson,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            const Icon(
                              Icons.crisis_alert_rounded,
                              color: DriverColors.sosCrimson,
                            ),
                            const SizedBox(width: DriverSpacing.s2),
                            Expanded(
                              child: Text(
                                'SOS ALERT ARMED • 10s to broadcast',
                                style: DriverTypography.headlineSm(
                                  color: DriverColors.sosText,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Broadcasting distress packets to Central Logistics Command and Dial 112 Dispatch.',
                          style: DriverTypography.bodyMd(
                            color: DriverColors.sosText,
                          ),
                        ),
                        const SizedBox(height: DriverSpacing.s3),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: OutlinedButton(
                                onPressed: controller.abortSos,
                                child: const Text('CANCEL SOS DISPATCH'),
                              ),
                            ),
                            const SizedBox(width: DriverSpacing.s2),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: onOpenLiveTrigger,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: DriverColors.sosCrimson,
                                  foregroundColor: Colors.white,
                                ),
                                child: const Text('Live Broadcast HUD'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                ],
                DriverSurfaceCard(
                  color: DriverColors.navyPrimary,
                  borderColor: Colors.transparent,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s2,
                        children: const <Widget>[
                          DriverTagChip(
                            label: 'Live GPS Telematics • 1.2s',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                            icon: Icons.satellite_alt_rounded,
                          ),
                          DriverTagChip(
                            label: 'AES-256 Encrypted',
                            backgroundColor:
                                DriverColors.surfaceContainerLowest,
                            textColor: DriverColors.navyPrimary,
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Text(
                        'Outer Ring Rd, Near Mahadevapura Flyover',
                        style: DriverTypography.headlineSm(color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '12.9854° N, 77.7128° E • Accuracy: ±3m Locked',
                        style: DriverTypography.bodyMd(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s4),
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            controller.triggerSos();
                            onOpenLiveTrigger();
                          },
                          onLongPress: () {
                            controller.triggerSos();
                            onOpenLiveTrigger();
                          },
                          child: Container(
                            width: 148,
                            height: 148,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: DriverColors.sosCrimson,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.35),
                                width: 6,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Text(
                                  'SOS',
                                  style: DriverTypography.displayLgMobile(
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'HOLD 3 SEC',
                                  style: DriverTypography.labelSm(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Text(
                        'Accidental press? You have a 10-second cancel window before external sirens & law enforcement dispatch lock.',
                        style: DriverTypography.bodyMd(
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                Text(
                  'Direct Emergency Hotlines (1-Tap)',
                  style: DriverTypography.headlineSm(),
                ),
                const SizedBox(height: DriverSpacing.s2),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _HotlineCard(
                        code: '112',
                        label: 'Police Emergency',
                        onTap: () => _notifyCall(context, 'Police 112'),
                      ),
                    ),
                    const SizedBox(width: DriverSpacing.s2),
                    Expanded(
                      child: _HotlineCard(
                        code: '24/7',
                        label: 'Fleet Command',
                        onTap: () => _notifyCall(context, 'Fleet Command Desk'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.s2),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _HotlineCard(
                        code: '108',
                        label: 'Ambulance & Med',
                        onTap: () => _notifyCall(context, 'Ambulance 108'),
                      ),
                    ),
                    const SizedBox(width: DriverSpacing.s2),
                    Expanded(
                      child: _HotlineCard(
                        code: '1033',
                        label: 'Towing & Recovery',
                        onTap: () => _notifyCall(context, 'Towing 1033'),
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
                        'Categorize Situation (Optional)',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s2,
                        children: _kSosSituations.map((String reason) {
                          final bool selected =
                              controller.selectedSosReason == reason;
                          return ChoiceChip(
                            label: Text(reason),
                            selected: selected,
                            onSelected: (_) =>
                                controller.selectSosReason(reason),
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
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: controller.silentPanicMode,
                        onChanged: controller.toggleSilentPanic,
                        title: Text(
                          'Silent Panic Mode',
                          style: DriverTypography.labelLg(),
                        ),
                        subtitle: Text(
                          'Dispatches alerts with screen dark and no sirens',
                          style: DriverTypography.bodyMd(),
                        ),
                      ),
                      const Divider(),
                      Text(
                        'Automated SOS Contacts (Armed)',
                        style: DriverTypography.labelLg(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      const Text(
                        '• Sunita Kumar (Spouse) • +91 98451 ••••• • SMS Ready',
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '• Kishore Gowda (Supervisor) • +91 94480 ••••• • Relay Ready',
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

  void _notifyCall(BuildContext context, String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Patching priority call to $label...')),
    );
  }
}

class _HotlineCard extends StatelessWidget {
  const _HotlineCard({
    required this.code,
    required this.label,
    required this.onTap,
  });

  final String code;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(DriverSpacing.s3),
      child: Wrap(
        spacing: DriverSpacing.s2,
        runSpacing: 6,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: DriverColors.sosSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              code,
              style: DriverTypography.labelLg(color: DriverColors.sosText),
            ),
          ),
          Text(
            label,
            style: DriverTypography.labelMd(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
