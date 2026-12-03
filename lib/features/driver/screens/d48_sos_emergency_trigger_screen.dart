import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D48 — SOS Emergency Trigger (Live Armed Sequence).
class D48SosEmergencyTriggerScreen extends StatefulWidget {
  const D48SosEmergencyTriggerScreen({
    super.key,
    required this.controller,
    required this.onAbortReturn,
    required this.onHelpTap,
    required this.onProfileTap,
  });

  final DriverOperationsController controller;
  final VoidCallback onAbortReturn;
  final VoidCallback onHelpTap;
  final VoidCallback onProfileTap;

  @override
  State<D48SosEmergencyTriggerScreen> createState() =>
      _D48SosEmergencyTriggerScreenState();
}

class _D48SosEmergencyTriggerScreenState
    extends State<D48SosEmergencyTriggerScreen> {
  bool _dashcamBufferLocked = true;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (BuildContext context, _) {
        return DriverResponsiveScrollScaffold(
          appBar: DriverSubpageHeader(
            title: 'SOS Emergency Trigger',
            subtitle: 'Priority-0 Dispatch Protocol Active',
            showSos: false,
            showHelp: true,
            onBack: widget.onAbortReturn,
            onHelpTap: widget.onHelpTap,
            onProfileTap: widget.onProfileTap,
          ),
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverSurfaceCard(
                  color: DriverColors.sosCrimson,
                  borderColor: Colors.transparent,
                  child: Column(
                    children: <Widget>[
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s2,
                        alignment: WrapAlignment.center,
                        children: const <Widget>[
                          DriverTagChip(
                            label: 'AES-256 Link Active',
                            backgroundColor: Colors.white,
                            textColor: DriverColors.sosText,
                          ),
                          DriverTagChip(
                            label: 'LOCKED IN 10s',
                            backgroundColor: DriverColors.amberSoft,
                            textColor: DriverColors.amberText,
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Text(
                        'Outer Ring Road, Mahadevapura, Bengaluru',
                        style: DriverTypography.headlineSm(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Lat 12.9854° N, Lon 77.7128° E • Acc. ±3m (Locked GPS)',
                        style: DriverTypography.bodyMd(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: DriverSpacing.s4),
                      ElevatedButton(
                        onPressed: widget.controller.sosTriggered
                            ? widget.controller.abortSos
                            : widget.controller.triggerSos,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: DriverColors.sosCrimson,
                          minimumSize: const Size(double.infinity, 52),
                        ),
                        child: Text(
                          widget.controller.sosTriggered
                              ? 'ABORT DISPATCH SEQUENCE'
                              : 'PRESS TO TRIGGER SOS BROADCAST',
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
                      Text(
                        'In-Cab Stealth & Telemetry Modes',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: widget.controller.silentPanicMode,
                        onChanged: widget.controller.toggleSilentPanic,
                        title: const Text('Silent Panic Mode'),
                        subtitle: const Text(
                          'Sends telemetry with screen dark & no cab siren',
                        ),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _dashcamBufferLocked,
                        onChanged: (bool v) =>
                            setState(() => _dashcamBufferLocked = v),
                        title: const Text('Dashcam Black-Box Buffer'),
                        subtitle: const Text(
                          'Lock and cloud-stream last 15 mins audio/video',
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
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Automated Alert Relays',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                          const DriverTagChip(
                            label: '2 Staged',
                            backgroundColor: DriverColors.emeraldSoft,
                            textColor: DriverColors.emeraldText,
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      const Text(
                        '• Sunita Kumar (Spouse) • +91 98451 ••••• • SMS Staged',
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
}
