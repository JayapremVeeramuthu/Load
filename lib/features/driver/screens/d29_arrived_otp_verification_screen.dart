import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../controllers/driver_operations_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D29 - Arrived & OTP Verification Screen (Stitch ID: 293378c3767a4a7bb14c5d4171fb1514).
class D29ArrivedOtpVerificationScreen extends StatefulWidget {
  const D29ArrivedOtpVerificationScreen({
    super.key,
    required this.controller,
    this.onStartLoading,
    this.onOpenSos,
    this.onBack,
  });

  final DriverOperationsController controller;
  final VoidCallback? onStartLoading;
  final VoidCallback? onOpenSos;
  final VoidCallback? onBack;

  @override
  State<D29ArrivedOtpVerificationScreen> createState() =>
      _D29ArrivedOtpVerificationScreenState();
}

class _D29ArrivedOtpVerificationScreenState
    extends State<D29ArrivedOtpVerificationScreen> {
  final TextEditingController _pinCtrl = TextEditingController(text: '4829');

  @override
  void dispose() {
    _pinCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      builder: (context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            DriverSubpageHeader(
              title: 'Waypoint Delivery Details',
              subtitle: 'Trip Status',
              onBack: widget.onBack,
              onSosTap: widget.onOpenSos,
            ),

            // Dock Check-In Verified Banner
            DriverSurfaceCard(
              color: DriverColors.emeraldSoft,
              borderColor: DriverColors.emerald.withValues(alpha: 0.35),
              child: Row(
                children: <Widget>[
                  const Icon(
                    Icons.check_circle_rounded,
                    color: DriverColors.emeraldText,
                    size: 28,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Dock Bay 4B • Arrived 09:28 AM',
                          style: DriverTypography.headlineSm(
                            color: DriverColors.emeraldText,
                          ),
                        ),
                        Text(
                          'Dock Check-In Verified • 2 mins ahead of target window',
                          style: DriverTypography.labelMd(
                            color: DriverColors.emeraldText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Warehouse Dock Procedure
            DriverSurfaceCard(
              color: DriverColors.surfaceContainerLow,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Icon(
                    Icons.warehouse_outlined,
                    color: DriverColors.primaryContainer,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Warehouse Dock Procedure',
                          style: DriverTypography.headlineSm(),
                        ),
                        Text(
                          'Reverse into Bay 4B. Turn off engine & set chocks. Pallet Jack #04 & crew assigned for side-gate access.',
                          style: DriverTypography.labelMd(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Shipper Handshake OTP Card
            DriverSurfaceCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(
                        Icons.verified_user_outlined,
                        color: DriverColors.primaryContainer,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Shipper Handshake OTP',
                          style: DriverTypography.headlineSm(),
                        ),
                      ),
                      const DriverTagChip(
                        label: 'Mandatory',
                        backgroundColor: DriverColors.amberSoft,
                        textColor: DriverColors.amberText,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Request the 4-digit cargo handover PIN from the dock officer to release security locks and begin loading.',
                    style: DriverTypography.labelMd(),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _pinCtrl,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                    style: DriverTypography.headlineLg().copyWith(
                      letterSpacing: 14,
                      fontFeatures: DriverTypography.tabularFigures,
                    ),
                    decoration: InputDecoration(
                      hintText: '••••',
                      filled: true,
                      fillColor: DriverColors.surfaceContainerLow,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: <Widget>[
                      const Icon(
                        Icons.badge_outlined,
                        size: 18,
                        color: DriverColors.primaryContainer,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Consignor Supervisor: Kishore Gowda',
                          style: DriverTypography.labelMd(
                            color: DriverColors.onSurface,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.call_outlined, size: 16),
                        label: const Text('Call'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Cargo & Waybill Spec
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
                          'Cargo & Waybill Spec',
                          style: DriverTypography.headlineSm(),
                        ),
                        const DriverTagChip(label: 'High Value'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Origin: ABC Logistics Hub, Dock Bay 4B\n'
                    'Destination: Kalyani Tech Park, Tower Delta, Whitefield\n'
                    'Payload: 12 Crates • 550 kg (Strapped) • Forklift 4B Ready',
                    style: DriverTypography.labelMd(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DriverSpacing.lg),

            DriverActionButton(
              label: 'VERIFY OTP & START LOADING',
              trailingIcon: Icons.lock_open_rounded,
              onPressed: () {
                widget.controller.shipperHandshakeOtp = _pinCtrl.text;
                widget.onStartLoading?.call();
              },
            ),
          ],
        );
      },
    );
  }
}
