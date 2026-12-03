import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

class _InspectionCheckItem {
  const _InspectionCheckItem({
    required this.index,
    required this.title,
    required this.badge,
    required this.subtitle,
  });

  final int index;
  final String title;
  final String badge;
  final String subtitle;
}

const List<_InspectionCheckItem> _kInspectionItems = <_InspectionCheckItem>[
  _InspectionCheckItem(
    index: 0,
    title: 'Cargo Units Count',
    badge: 'MATCHED',
    subtitle: '12 / 12 Crates Verified & Counted manually on deck.',
  ),
  _InspectionCheckItem(
    index: 1,
    title: 'Gross Weight Compliance',
    badge: 'CERTIFIED',
    subtitle:
        '550 kg weighed on dock scale (Within 750 kg legal vehicle limit).',
  ),
  _InspectionCheckItem(
    index: 2,
    title: 'Packaging & Crate Condition',
    badge: 'SECURE',
    subtitle:
        'Wooden crates intact, steel strapping taut, no visible rupture or tilt.',
  ),
  _InspectionCheckItem(
    index: 3,
    title: 'Weather & Water Protection',
    badge: 'SEALED',
    subtitle: 'Waterproof heavy tarpaulin tied down, corner-lapped, & sealed.',
  ),
  _InspectionCheckItem(
    index: 4,
    title: 'Cargo Ratchet & Lashing',
    badge: 'TIGHT',
    subtitle: 'Ratchet tie-down straps fastened to vehicle bed anchor hooks.',
  ),
];

/// D30 — Goods Inspection & Loading (Step 2 of 3).
class D30GoodsInspectionLoadingScreen extends StatefulWidget {
  const D30GoodsInspectionLoadingScreen({
    super.key,
    required this.controller,
    required this.onStartTripToDropoff,
    required this.onBack,
    required this.onSosTap,
    required this.onProfileTap,
  });

  final DriverOperationsController controller;
  final VoidCallback onStartTripToDropoff;
  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onProfileTap;

  @override
  State<D30GoodsInspectionLoadingScreen> createState() =>
      _D30GoodsInspectionLoadingScreenState();
}

class _D30GoodsInspectionLoadingScreenState
    extends State<D30GoodsInspectionLoadingScreen> {
  final TextEditingController _notesController = TextEditingController();
  bool _damagePhotoAdded = false;
  bool _affirmed = true;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (BuildContext context, _) {
        final int verifiedCount =
            widget.controller.checkedInspectionItems.length;
        final int photoCount = widget.controller.loadedPhotosCount;
        final bool canProceed =
            verifiedCount == _kInspectionItems.length &&
            photoCount >= 2 &&
            _affirmed;

        return DriverResponsiveScrollScaffold(
          appBar: DriverSubpageHeader(
            title: 'Pre-Transit Gate Check',
            subtitle: 'Step 2 of 3 • #WB-9042-KA',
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
                    label: 'Start Trip to Dropoff',
                    onPressed: canProceed ? widget.onStartTripToDropoff : null,
                    backgroundColor: DriverColors.primaryContainer,
                  ),
                  const SizedBox(height: DriverSpacing.s2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const Icon(
                        Icons.verified_rounded,
                        size: 16,
                        color: DriverColors.emerald,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          canProceed
                              ? 'Protocol Verified • Checklist updated'
                              : 'Complete all 5 checks & 2 photos to proceed',
                          style: DriverTypography.labelSm(
                            color: canProceed
                                ? DriverColors.emeraldText
                                : DriverColors.onSurfaceVariant,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          builder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DriverSurfaceCard(
                  color: DriverColors.amberSoft,
                  borderColor: DriverColors.secondaryAmber.withValues(
                    alpha: 0.5,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Icon(
                        Icons.verified_user_rounded,
                        color: DriverColors.amberText,
                        size: 20,
                      ),
                      const SizedBox(width: DriverSpacing.s3),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Protect Your Liability',
                              style: DriverTypography.labelLg(
                                color: DriverColors.amberText,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Inspect cargo carefully prior to gate exit. Accurate documentation safeguards you against unverified claims.',
                              style: DriverTypography.bodyMd(
                                color: DriverColors.onSecondaryFixed,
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
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  'CONSIGNMENT ID',
                                  style: DriverTypography.labelSm(),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '#WB-9042-KA',
                                  style: DriverTypography.headlineMd(),
                                ),
                              ],
                            ),
                            const DriverTagChip(
                              label: 'Tata Ace • KA-01-AK-4829',
                              backgroundColor: DriverColors.primaryFixed,
                              textColor: DriverColors.primary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: _MetricBox(
                              label: 'Declared Items',
                              value: '12 Crates',
                            ),
                          ),
                          const SizedBox(width: DriverSpacing.s3),
                          Expanded(
                            child: _MetricBox(
                              label: 'Net Cargo Mass',
                              value: '550 kg / 750 max',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s4),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      'Inspection Protocols',
                      style: DriverTypography.headlineSm(),
                    ),
                    DriverTagChip(
                      label: '$verifiedCount / 5 Verified',
                      backgroundColor: verifiedCount == 5
                          ? DriverColors.emeraldSoft
                          : DriverColors.amberSoft,
                      textColor: verifiedCount == 5
                          ? DriverColors.emeraldText
                          : DriverColors.amberText,
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.s2),
                ..._kInspectionItems.map((_InspectionCheckItem item) {
                  final bool isChecked = widget
                      .controller
                      .checkedInspectionItems
                      .contains(item.index);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: DriverSpacing.s2),
                    child: DriverSurfaceCard(
                      onTap: () =>
                          widget.controller.toggleInspectionItem(item.index),
                      padding: const EdgeInsets.all(DriverSpacing.s3),
                      borderColor: isChecked
                          ? DriverColors.emerald.withValues(alpha: 0.45)
                          : DriverColors.borderSubtle,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Icon(
                            isChecked
                                ? Icons.check_circle_rounded
                                : Icons.radio_button_unchecked_rounded,
                            color: isChecked
                                ? DriverColors.emerald
                                : DriverColors.outline,
                            size: 22,
                          ),
                          const SizedBox(width: DriverSpacing.s3),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                SizedBox(
                                  width: double.infinity,
                                  child: Wrap(
                                    spacing: 8,
                                    runSpacing: 4,
                                    alignment: WrapAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: <Widget>[
                                      Text(
                                        item.title,
                                        style: DriverTypography.labelLg(),
                                      ),
                                      DriverTagChip(
                                        label: item.badge,
                                        backgroundColor: isChecked
                                            ? DriverColors.emeraldSoft
                                            : DriverColors.surfaceContainerLow,
                                        textColor: isChecked
                                            ? DriverColors.emeraldText
                                            : DriverColors.onSurfaceVariant,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.subtitle,
                                  style: DriverTypography.bodyMd(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: DriverSpacing.s3),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      'Visual Proof of Load',
                      style: DriverTypography.headlineSm(),
                    ),
                    DriverTagChip(
                      label: '$photoCount / 2 Captured',
                      backgroundColor: photoCount >= 2
                          ? DriverColors.emeraldSoft
                          : DriverColors.amberSoft,
                      textColor: photoCount >= 2
                          ? DriverColors.emeraldText
                          : DriverColors.amberText,
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.s2),
                _PhotoCaptureTile(
                  title: '1. Loaded Truck Bed View',
                  subtitle:
                      'Shows stacked crates anchored to lower bed cleats.',
                  captured: photoCount >= 1,
                  onTap: widget.controller.captureLoadPhoto,
                ),
                const SizedBox(height: DriverSpacing.s2),
                _PhotoCaptureTile(
                  title: '2. Tarpaulin Cover & Seal',
                  subtitle: 'Weather seal wrap photo for transit compliance.',
                  captured: photoCount >= 2,
                  onTap: widget.controller.captureLoadPhoto,
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.assignment_late_outlined,
                            color: DriverColors.primary,
                            size: 18,
                          ),
                          const SizedBox(width: DriverSpacing.s2),
                          Expanded(
                            child: Text(
                              'Pre-Existing Damage / Observations',
                              style: DriverTypography.labelLg(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Text(
                        'Notice any dents, stains, or worn crate seals?',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      OutlinedButton.icon(
                        onPressed: () => setState(
                          () => _damagePhotoAdded = !_damagePhotoAdded,
                        ),
                        icon: Icon(
                          _damagePhotoAdded
                              ? Icons.check_circle_rounded
                              : Icons.add_a_photo_outlined,
                          size: 18,
                        ),
                        label: Text(
                          _damagePhotoAdded
                              ? 'Damage Observation Photo Attached'
                              : 'Upload Damage Photo (Optional)',
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      TextField(
                        controller: _notesController,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Driver Loading Notes',
                          hintText: 'Add optional crate seal notes...',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  onTap: () => setState(() => _affirmed = !_affirmed),
                  color: DriverColors.surfaceContainerLow,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Checkbox(
                        value: _affirmed,
                        onChanged: (bool? v) =>
                            setState(() => _affirmed = v ?? false),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Final Driver Affirmation',
                              style: DriverTypography.labelLg(),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'I confirm cargo is securely loaded in Tata Ace (KA-01-AK-4829) in accordance with statutory transport safety & maximum axle load regulations.',
                              style: DriverTypography.bodyMd(),
                            ),
                          ],
                        ),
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

class _MetricBox extends StatelessWidget {
  const _MetricBox({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DriverSpacing.s3),
      decoration: BoxDecoration(
        color: DriverColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(label, style: DriverTypography.labelSm()),
          const SizedBox(height: 2),
          Text(value, style: DriverTypography.labelLg()),
        ],
      ),
    );
  }
}

class _PhotoCaptureTile extends StatelessWidget {
  const _PhotoCaptureTile({
    required this.title,
    required this.subtitle,
    required this.captured,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool captured;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DriverSurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(DriverSpacing.s3),
      borderColor: captured
          ? DriverColors.emerald.withValues(alpha: 0.5)
          : DriverColors.borderSubtle,
      child: Row(
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: captured
                  ? DriverColors.emeraldSoft
                  : DriverColors.primaryFixed,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              captured
                  ? Icons.flip_camera_ios_rounded
                  : Icons.photo_camera_rounded,
              color: captured ? DriverColors.emerald : DriverColors.primary,
            ),
          ),
          const SizedBox(width: DriverSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: DriverTypography.labelLg()),
                const SizedBox(height: 2),
                Text(subtitle, style: DriverTypography.bodyMd()),
              ],
            ),
          ),
          const SizedBox(width: DriverSpacing.s2),
          DriverTagChip(
            label: captured ? 'Captured' : 'Capture',
            backgroundColor: captured
                ? DriverColors.emeraldSoft
                : DriverColors.primaryFixed,
            textColor: captured
                ? DriverColors.emeraldText
                : DriverColors.primary,
          ),
        ],
      ),
    );
  }
}
