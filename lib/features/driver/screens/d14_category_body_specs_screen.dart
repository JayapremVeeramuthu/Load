import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D14 - Category & Body Specs Screen (Stitch ID: 707ab89ee61146c69343300da95c1b13).
class D14CategoryBodySpecsScreen extends StatelessWidget {
  const D14CategoryBodySpecsScreen({
    super.key,
    required this.controller,
    this.onContinue,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final VoidCallback? onContinue;
  final VoidCallback? onBack;

  static const List<({String title, String sub, IconData icon})> _classes =
      <({String title, String sub, IconData icon})>[
        (
          title: '3-Wheeler Goods',
          sub: 'Ape / Piaggio • Up to 500 kg',
          icon: Icons.electric_rickshaw_outlined,
        ),
        (
          title: 'Mini Truck',
          sub: 'Tata Ace / Mahindra Bolero • 750 kg - 1.2 Ton (~7ft)',
          icon: Icons.local_shipping_outlined,
        ),
        (
          title: 'Pickup / Tempo',
          sub: 'Tata 407 / Dost • 2.0 - 3.5 Ton (~9-10ft)',
          icon: Icons.rv_hookup_outlined,
        ),
        (
          title: 'Mid-Size Truck',
          sub: '14ft - 19ft Eicher / BharatBenz • 4 - 9 Ton',
          icon: Icons.fire_truck_outlined,
        ),
        (
          title: 'Heavy Lorry',
          sub: '10/12-Wheeler Taurus • 16 - 25 Ton',
          icon: Icons.precision_manufacturing_outlined,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return DriverResponsiveScrollScaffold(
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverOnboardingHeader(
                  title: 'Category & Body Specs',
                  onBack: onBack,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: DriverTagChip(
                    label: 'VEHICLE SETUP • STEP 2 OF 3',
                    backgroundColor: DriverColors.primaryFixed,
                    textColor: DriverColors.primary,
                  ),
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Category & Body Specs',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: 6),
                Text(
                  'Accurate dimensions and body style ensure you receive matching cargo loads and highest paying trips.',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.md),

                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      'Select Vehicle Class',
                      style: DriverTypography.headlineSm(),
                    ),
                    const DriverTagChip(
                      label: '1 Selected',
                      backgroundColor: DriverColors.primaryFixed,
                      textColor: DriverColors.primary,
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                ..._classes.map((item) {
                  final selected =
                      controller.selectedVehicleClass == item.title;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: DriverSurfaceCard(
                      onTap: () => controller.setVehicleClass(item.title),
                      borderColor: selected
                          ? DriverColors.primaryContainer
                          : DriverColors.borderSubtle,
                      borderWidth: selected ? 1.6 : 1.0,
                      child: Row(
                        children: <Widget>[
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: selected
                                  ? DriverColors.primaryFixed
                                  : DriverColors.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              item.icon,
                              color: DriverColors.primaryContainer,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  item.title,
                                  style: DriverTypography.headlineSm(),
                                ),
                                Text(
                                  item.sub,
                                  style: DriverTypography.labelMd(),
                                ),
                              ],
                            ),
                          ),
                          if (selected)
                            const Icon(
                              Icons.check_circle_rounded,
                              color: DriverColors.primaryContainer,
                            ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: DriverSpacing.md),

                Text('Body Style', style: DriverTypography.headlineSm()),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children:
                      <String>[
                        'Open Body',
                        'Closed Container',
                        'Tarpaulin High Deck',
                        'Flatbed',
                        'Reefer / Cold Storage',
                        'Tipper',
                      ].map((style) {
                        final active = controller.selectedBodyStyle == style;
                        return ChoiceChip(
                          label: Text(style),
                          selected: active,
                          selectedColor: DriverColors.primaryContainer,
                          labelStyle: DriverTypography.labelMd(
                            color: active
                                ? Colors.white
                                : DriverColors.onSurface,
                          ),
                          onSelected: (_) => controller.setBodyStyle(style),
                        );
                      }).toList(),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Deck Dimensions & Payload',
                        style: DriverTypography.headlineSm(),
                      ),
                      Text(
                        'Exact specs as approved in RC book',
                        style: DriverTypography.labelMd(),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: const <Widget>[
                          DriverTagChip(label: 'Max Payload: 750 kg'),
                          DriverTagChip(label: 'Length: 7.2 ft'),
                          DriverTagChip(label: 'Width: 4.9 ft'),
                          DriverTagChip(label: 'Height: 1.0 ft'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  color: DriverColors.emeraldSoft,
                  borderColor: DriverColors.emerald.withValues(alpha: 0.35),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.bolt_rounded,
                        color: DriverColors.emeraldText,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Priority Haul Match: ${controller.selectedVehicleClass} with ${controller.selectedBodyStyle} has 38 active bookings nearby!',
                          style: DriverTypography.labelMd(
                            color: DriverColors.emeraldText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.lg),

                DriverActionButton(
                  label: 'Save & Continue to Photos',
                  onPressed: onContinue,
                ),
              ],
            );
          },
        );
      },
    );
  }
}
