import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D31 — Dropoff Navigation HUD.
class D31DropoffNavigationScreen extends StatefulWidget {
  const D31DropoffNavigationScreen({
    super.key,
    required this.onArrivedAtDropoff,
    required this.onReportIncident,
    required this.onBack,
    required this.onSosTap,
    required this.onProfileTap,
  });

  final VoidCallback onArrivedAtDropoff;
  final VoidCallback onReportIncident;
  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onProfileTap;

  @override
  State<D31DropoffNavigationScreen> createState() =>
      _D31DropoffNavigationScreenState();
}

class _D31DropoffNavigationScreenState
    extends State<D31DropoffNavigationScreen> {
  bool _voiceMuted = false;

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      appBar: DriverSubpageHeader(
        title: 'Dropoff Navigation',
        subtitle: 'En Route • Kalyani Tech Park',
        onBack: widget.onBack,
        onSosTap: widget.onSosTap,
        onProfileTap: widget.onProfileTap,
      ),
      stickyBottomBar: Container(
        decoration: const BoxDecoration(
          color: DriverColors.surfaceContainerLowest,
          border: Border(top: BorderSide(color: DriverColors.borderSubtle)),
        ),
        padding: const EdgeInsets.fromLTRB(
          DriverSpacing.s4,
          DriverSpacing.s3,
          DriverSpacing.s4,
          DriverSpacing.s4,
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              DriverActionButton(
                label: 'ARRIVED AT DROPOFF BAY',
                onPressed: widget.onArrivedAtDropoff,
                backgroundColor: DriverColors.emerald,
              ),
              const SizedBox(height: DriverSpacing.s2),
              TextButton.icon(
                onPressed: widget.onReportIncident,
                icon: const Icon(
                  Icons.traffic_rounded,
                  size: 18,
                  color: DriverColors.amberText,
                ),
                label: Text(
                  'Report Traffic Incident / Route Delay',
                  style: DriverTypography.labelLg(
                    color: DriverColors.amberText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      builder: (BuildContext context, BoxConstraints constraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(DriverSpacing.s4),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: <Color>[
                    DriverColors.primary,
                    DriverColors.primaryContainer,
                  ],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.turn_slight_left_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: DriverSpacing.s3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: <Widget>[
                            Text(
                              'In 1.2 km • SLIGHT LEFT',
                              style: DriverTypography.headlineSm(
                                color: Colors.white,
                              ),
                            ),
                            const DriverTagChip(
                              label: 'RTK HIGH',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Outer Ring Rd / Whitefield Main Rd • Keep Left for EPIP Flyover Exit',
                          style: DriverTypography.bodyMd(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() => _voiceMuted = !_voiceMuted),
                    icon: Icon(
                      _voiceMuted
                          ? Icons.volume_off_rounded
                          : Icons.volume_up_rounded,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverRouteMapPreview(
              height: 210,
              overlayTopLeft: const DriverTagChip(
                label: '48 km/h • Limit 60',
                backgroundColor: DriverColors.navyPrimary,
                textColor: Colors.white,
                icon: Icons.speed_rounded,
              ),
              overlayTopRight: const DriverTagChip(
                label: '32 mins · 21.8 km',
                backgroundColor: DriverColors.surfaceContainerLowest,
                textColor: DriverColors.onSurface,
                icon: Icons.schedule_rounded,
              ),
              overlayBottom: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      'Est. 11:35 AM IST • Gate 2 · Bay 1',
                      style: DriverTypography.labelMd(
                        color: DriverColors.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const DriverTagChip(
                    label: 'Radar 1.8km',
                    backgroundColor: DriverColors.amberSoft,
                    textColor: DriverColors.amberText,
                    icon: Icons.speed_rounded,
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            Wrap(
              spacing: DriverSpacing.s2,
              runSpacing: DriverSpacing.s2,
              children: const <Widget>[
                DriverTagChip(
                  label: 'FASTag Active • Hebbal Toll Paid ₹45',
                  backgroundColor: DriverColors.emeraldSoft,
                  textColor: DriverColors.emeraldText,
                  icon: Icons.toll_rounded,
                ),
                DriverTagChip(
                  label: 'Clear Transit Corridor',
                  backgroundColor: DriverColors.surfaceContainerLow,
                  textColor: DriverColors.onSurface,
                ),
              ],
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
                        const DriverTagChip(
                          label: 'EN ROUTE TO FINAL DROPOFF',
                          backgroundColor: DriverColors.primaryFixed,
                          textColor: DriverColors.primary,
                        ),
                        Text(
                          '11:15 – 11:45 AM',
                          style: DriverTypography.labelSm(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  Text(
                    'Kalyani Tech Park · Tower Delta',
                    style: DriverTypography.headlineSm(),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Priority Commercial Cargo Gate 2, EPIP Zone, Whitefield, Bengaluru - 560066',
                    style: DriverTypography.bodyMd(),
                  ),
                  const SizedBox(height: DriverSpacing.s3),
                  Container(
                    padding: const EdgeInsets.all(DriverSpacing.s3),
                    decoration: BoxDecoration(
                      color: DriverColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: <Widget>[
                        const Icon(
                          Icons.shield_rounded,
                          size: 18,
                          color: DriverColors.primary,
                        ),
                        const SizedBox(width: DriverSpacing.s2),
                        Expanded(
                          child: Text(
                            'Security Gate Pass: Pre-authorized on RFID. Proceed directly to Unloading Bay 1.',
                            style: DriverTypography.bodyMd(
                              color: DriverColors.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            DriverSurfaceCard(
              child: Row(
                children: <Widget>[
                  CircleAvatar(
                    backgroundColor: DriverColors.primaryFixed,
                    child: Text(
                      'RS',
                      style: DriverTypography.labelLg(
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
                          'Rajesh Sharma (Receiving Mgr)',
                          style: DriverTypography.labelLg(),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '"Gate 2 security notified of your arrival"',
                          style: DriverTypography.bodyMd(),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Dialing Receiving Mgr Rajesh Sharma...',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.call_rounded,
                      color: DriverColors.emerald,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.s3),
            Row(
              children: const <Widget>[
                Expanded(
                  child: _TelemetryChip(
                    icon: Icons.inventory_2_outlined,
                    label: 'Manifest',
                    value: 'WB-BLR-8921-X',
                  ),
                ),
                SizedBox(width: DriverSpacing.s2),
                Expanded(
                  child: _TelemetryChip(
                    icon: Icons.thermostat_rounded,
                    label: 'Cargo Pod',
                    value: '4.2°C Optimal',
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _TelemetryChip extends StatelessWidget {
  const _TelemetryChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      padding: const EdgeInsets.all(DriverSpacing.s3),
      child: Row(
        children: <Widget>[
          Icon(icon, size: 18, color: DriverColors.primary),
          const SizedBox(width: DriverSpacing.s2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(label, style: DriverTypography.labelSm()),
                Text(
                  value,
                  style: DriverTypography.labelMd(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
