import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D13 - Vehicle Registration (RC) Screen (Stitch ID: d66c94db264f45c99feb3c995a6c7700).
class D13VehicleRcScreen extends StatefulWidget {
  const D13VehicleRcScreen({
    super.key,
    required this.controller,
    this.onConfirmAndContinue,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final VoidCallback? onConfirmAndContinue;
  final VoidCallback? onBack;

  @override
  State<D13VehicleRcScreen> createState() => _D13VehicleRcScreenState();
}

class _D13VehicleRcScreenState extends State<D13VehicleRcScreen> {
  late final TextEditingController _plateCtrl;

  @override
  void initState() {
    super.initState();
    _plateCtrl = TextEditingController(text: widget.controller.rcPlateNumber);
  }

  @override
  void dispose() {
    _plateCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final c = widget.controller;

        return DriverResponsiveScrollScaffold(
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverOnboardingHeader(
                  title: 'Vehicle Registration (RC)',
                  onBack: widget.onBack,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const <Widget>[
                    Flexible(
                      child: DriverTagChip(
                        label: 'Step 5 of 8 • Vehicle Registration',
                        backgroundColor: DriverColors.primaryFixed,
                        textColor: DriverColors.primary,
                      ),
                    ),
                    SizedBox(width: 8),
                    DriverTagChip(
                      icon: Icons.cloud_done_outlined,
                      label: 'Synced',
                      backgroundColor: DriverColors.emeraldSoft,
                      textColor: DriverColors.emeraldText,
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Add your vehicle',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: 6),
                Text(
                  'Enter your commercial vehicle number to automatically fetch Vahan registry details.',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Plate Lookup Card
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
                              'Commercial Vehicle Plate',
                              style: DriverTypography.labelMd(
                                color: DriverColors.onSurface,
                              ),
                            ),
                            const DriverTagChip(
                              label: 'Fast Scan Available',
                              backgroundColor: DriverColors.primaryFixed,
                              textColor: DriverColors.primary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: <Widget>[
                          Container(
                            height: 52,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: DriverColors.navyContainer,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                'IND',
                                style: DriverTypography.labelMd(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _plateCtrl,
                              textCapitalization: TextCapitalization.characters,
                              style: DriverTypography.headlineSm(),
                              decoration: InputDecoration(
                                hintText: 'KA 01 AB 1234',
                                filled: true,
                                fillColor: DriverColors.surfaceContainerLow,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      DriverActionButton(
                        label: 'Fetch RC Details',
                        trailingIcon: Icons.bolt_rounded,
                        onPressed: () => c.fetchRc(_plateCtrl.text),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Vahan Portal Match Card
                if (c.rcFetched)
                  DriverSurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            const Icon(
                              Icons.verified_rounded,
                              color: DriverColors.emerald,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    'Vahan Portal Registry Match',
                                    style: DriverTypography.headlineSm(),
                                  ),
                                  Text(
                                    'MoRTH Govt of India Database verified',
                                    style: DriverTypography.labelSm(),
                                  ),
                                ],
                              ),
                            ),
                            const DriverTagChip(
                              label: 'Active',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                        const Divider(height: 24),
                        const _RcSpecRow(
                          icon: Icons.local_shipping_outlined,
                          label: 'Make & Model',
                          value: 'Tata Ace Gold Diesel (BS-VI Goods)',
                        ),
                        const _RcSpecRow(
                          icon: Icons.person_outline,
                          label: 'Registered Owner',
                          value: 'Ravi Kumar',
                        ),
                        const _RcSpecRow(
                          icon: Icons.calendar_today_outlined,
                          label: 'Reg Date & Age',
                          value: '14 Oct 2021 (Age: 3.5 yrs)',
                        ),
                        const _RcSpecRow(
                          icon: Icons.fingerprint_rounded,
                          label: 'Chassis / Engine',
                          value: 'MA1234****7890 • ENG987****3210',
                        ),
                        const _RcSpecRow(
                          icon: Icons.check_circle_outline,
                          label: 'Fitness Validity',
                          value: 'Valid till 13 Oct 2026',
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  color: DriverColors.surfaceContainerLow,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Currently marked: Driver is the Vehicle Owner',
                        style: DriverTypography.labelLg(),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'If leased or fleet-owned, a signed Owner NOC / Lease Agreement will be requested in next step.',
                        style: DriverTypography.labelMd(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.lg),

                DriverActionButton(
                  label: 'Confirm & Set Specs',
                  onPressed: widget.onConfirmAndContinue,
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _RcSpecRow extends StatelessWidget {
  const _RcSpecRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 18, color: DriverColors.primaryContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(label, style: DriverTypography.labelSm()),
                Text(
                  value,
                  style: DriverTypography.labelLg(
                    color: DriverColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
