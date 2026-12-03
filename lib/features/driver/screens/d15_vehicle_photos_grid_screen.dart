import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D15 - Vehicle Photos Grid Screen (Stitch ID: de891fd24e6745e8a7cc14cacbfd24ea).
class D15VehiclePhotosGridScreen extends StatelessWidget {
  const D15VehiclePhotosGridScreen({
    super.key,
    required this.controller,
    this.onContinue,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final VoidCallback? onContinue;
  final VoidCallback? onBack;

  static const List<({String title, String sub})> _slots =
      <({String title, String sub})>[
        (title: '1. Front View', sub: 'With visible number plate'),
        (title: '2. Back View', sub: 'Tailgate & plate'),
        (title: '3. Left Side Profile', sub: 'Full driver flank view'),
        (title: '4. Right Side Profile', sub: 'Full passenger flank view'),
        (title: '5. Cargo Bed', sub: 'Required • Empty interior'),
        (title: '6. Dashboard', sub: 'Required • Odometer readout'),
      ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final count = controller.capturedVehiclePhotos.length;

        return DriverResponsiveScrollScaffold(
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverOnboardingHeader(
                  title: 'Vehicle Inspection Photos',
                  onBack: onBack,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: DriverTagChip(
                    icon: Icons.photo_camera_outlined,
                    label: 'VEHICLE SETUP • STEP 3 OF 3',
                    backgroundColor: DriverColors.primaryFixed,
                    textColor: DriverColors.primary,
                  ),
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Vehicle inspection photos',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: 6),
                Text(
                  'Upload 6 mandatory photos of your truck in daylight. Ensure number plates and cargo bed are clean and clearly visible.',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  color: DriverColors.surfaceContainerLow,
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.verified_user_outlined,
                        color: DriverColors.primaryContainer,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Upload Status: $count of 6 Photos Uploaded',
                          style: DriverTypography.labelLg(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _slots.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, index) {
                    final slot = _slots[index];
                    final uploaded = controller.capturedVehiclePhotos.contains(
                      index,
                    );
                    return DriverSurfaceCard(
                      onTap: () => controller.captureVehiclePhoto(index),
                      color: uploaded
                          ? DriverColors.emeraldSoft
                          : DriverColors.surfaceContainerLowest,
                      borderColor: uploaded
                          ? DriverColors.emerald
                          : DriverColors.borderSubtle,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Icon(
                            uploaded
                                ? Icons.check_circle_rounded
                                : Icons.add_a_photo_outlined,
                            size: 28,
                            color: uploaded
                                ? DriverColors.emeraldText
                                : DriverColors.primaryContainer,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            slot.title,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: DriverTypography.labelMd(
                              color: DriverColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            uploaded ? 'Clear' : slot.sub,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: DriverTypography.labelSm(
                              color: uploaded
                                  ? DriverColors.emeraldText
                                  : DriverColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Photo Quality Checklist',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '• Tip 1: Good daylight, avoid heavy shadows or glare.\n'
                        '• Tip 2: Full truck body must fit inside the guidelines.\n'
                        '• Tip 3: Blurry photos are flagged by AI quality check.',
                        style: DriverTypography.labelMd(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.lg),

                DriverActionButton(
                  label: 'Upload Remaining & Proceed',
                  onPressed: () {
                    for (int i = 0; i < 6; i++) {
                      controller.captureVehiclePhoto(i);
                    }
                    onContinue?.call();
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}
