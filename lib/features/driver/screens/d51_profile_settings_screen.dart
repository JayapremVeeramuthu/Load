import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D51 — Profile & Settings (Deep Hardware, Nav & Compliance Terminal Settings).
class D51ProfileSettingsScreen extends StatefulWidget {
  const D51ProfileSettingsScreen({
    super.key,
    required this.controller,
    required this.onBack,
    required this.onSwitchVehicle,
    required this.onNotificationTap,
    required this.onLogoutConfirmed,
    required this.onNavTap,
  });

  final DriverOperationsController controller;
  final VoidCallback onBack;
  final VoidCallback onSwitchVehicle;
  final VoidCallback onNotificationTap;
  final VoidCallback onLogoutConfirmed;
  final ValueChanged<int> onNavTap;

  @override
  State<D51ProfileSettingsScreen> createState() =>
      _D51ProfileSettingsScreenState();
}

class _D51ProfileSettingsScreenState extends State<D51ProfileSettingsScreen> {
  String _terminalLanguage = 'English';
  bool _sunlightBoost = false;
  bool _cacheCleared = false;

  void _openLanguageSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext ctx) {
        const List<String> langs = <String>[
          'English',
          'हिन्दी (Hindi)',
          'ಕನ್ನಡ (Kannada)',
          'தமிழ் (Tamil)',
          'తెలుగు (Telugu)',
        ];
        return SingleChildScrollView(
          padding: const EdgeInsets.all(DriverSpacing.s5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                'Select Terminal Language',
                style: DriverTypography.headlineSm(),
              ),
              const SizedBox(height: DriverSpacing.s2),
              ...langs.map((String lang) {
                return ListTile(
                  onTap: () {
                    setState(() => _terminalLanguage = lang);
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Preferences updated')),
                    );
                  },
                  title: Text(lang),
                  trailing: _terminalLanguage == lang
                      ? const Icon(
                          Icons.check_circle_rounded,
                          color: DriverColors.primary,
                        )
                      : null,
                );
              }),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (BuildContext context, _) {
        return DriverResponsiveScrollScaffold(
          appBar: DriverSubpageHeader(
            title: 'Terminal Preferences',
            subtitle: 'Rajesh Kumar • #DRV-88219',
            showSos: false,
            onBack: widget.onBack,
            onProfileTap: widget.onNotificationTap,
          ),
          bottomNavigationBar: DriverBottomNavBar(
            currentIndex: 3,
            onTap: widget.onNavTap,
          ),
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Duty & Operations (Field Mode)',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                          TextButton(
                            onPressed: widget.onSwitchVehicle,
                            child: const Text('Switch'),
                          ),
                        ],
                      ),
                      Text(
                        widget.controller.primaryVehicleIndex == 0
                            ? 'Tata Ace Gold (High-Deck) • Reg: KA-01-AK-4829'
                            : 'Mahindra Bolero Maxi • Reg: KA-04-MB-1288',
                        style: DriverTypography.bodyMd(),
                      ),
                      const Divider(height: DriverSpacing.s4),
                      Text(
                        'Preferred Turn-by-Turn Navigation',
                        style: DriverTypography.labelLg(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s2,
                        children:
                            const <String>[
                              'Google Maps',
                              'Waze',
                              'Apple Maps',
                            ].map((String nav) {
                              final bool selected =
                                  widget.controller.preferredNavApp == nav;
                              return ChoiceChip(
                                label: Text(nav),
                                selected: selected,
                                onSelected: (_) =>
                                    widget.controller.setPreferredNav(nav),
                                selectedColor: DriverColors.primary,
                                labelStyle: DriverTypography.labelMd(
                                  color: selected
                                      ? Colors.white
                                      : DriverColors.onSurface,
                                ),
                              );
                            }).toList(),
                      ),
                      const Divider(height: DriverSpacing.s4),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Offer Dispatch Alert'),
                        subtitle: const Text(
                          'High-Decibel Siren (Emergency Over-Ride)',
                        ),
                        trailing: TextButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Playing Alert Tone (105dB Dual Siren Horn)...',
                                ),
                              ),
                            );
                          },
                          child: const Text('Preview'),
                        ),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: widget.controller.floatingBubbleEnabled,
                        onChanged: widget.controller.toggleFloatingBubble,
                        title: const Text('Floating Dispatch Bubble'),
                        subtitle: const Text(
                          'Overlay order details on external map apps',
                        ),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: widget.controller.idleAutoOffline,
                        onChanged: widget.controller.toggleIdleAutoOffline,
                        title: const Text('Idle Auto-Offline'),
                        subtitle: const Text(
                          'Standby auto-off after 2h zero-movement',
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
                        'App Settings & Hardware Ergonomics',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.translate_rounded),
                        title: const Text('Terminal Language'),
                        subtitle: Text('$_terminalLanguage (Selected)'),
                        trailing: TextButton(
                          onPressed: _openLanguageSheet,
                          child: const Text('Change'),
                        ),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        secondary: const Icon(Icons.light_mode_rounded),
                        value: _sunlightBoost,
                        onChanged: (bool v) =>
                            setState(() => _sunlightBoost = v),
                        title: const Text('Direct Sunlight Boost'),
                        subtitle: const Text(
                          'Maximum field contrast & bold HUD lines',
                        ),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.cleaning_services_rounded),
                        title: const Text('Offline Route Cache'),
                        subtitle: Text(
                          _cacheCleared
                              ? '0.0 MB cleared'
                              : '42.4 MB allocated',
                        ),
                        trailing: TextButton(
                          onPressed: _cacheCleared
                              ? null
                              : () => setState(() => _cacheCleared = true),
                          child: Text(_cacheCleared ? 'Cleared' : 'Clear'),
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
                        'Legal & Compliance',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      const Text('• Transporter Agreement & Code of Conduct'),
                      const Text('• Cargo Safety & In-Transit Insurance'),
                      const Text('• Privacy Standards & Dispatch Telemetry'),
                      const SizedBox(height: DriverSpacing.s2),
                      Text(
                        'Logistics Mobile Console • v4.12.8 (Build 942) • Up to date',
                        style: DriverTypography.labelSm(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                OutlinedButton(
                  onPressed: widget.onLogoutConfirmed,
                  child: Text(
                    'Log Out from Driver Terminal',
                    style: DriverTypography.labelLg(color: DriverColors.error),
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
