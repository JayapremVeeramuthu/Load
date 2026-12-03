import 'package:flutter/material.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/widgets/driver_components.dart';
import 'package:loadlink/features/driver/widgets/driver_shared_chrome.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

/// D32 — Proof of Delivery (POD) Step 3 of 3.
class D32ProofOfDeliveryScreen extends StatefulWidget {
  const D32ProofOfDeliveryScreen({
    super.key,
    required this.controller,
    required this.onCompleteDelivery,
    required this.onReportDispute,
    required this.onBack,
    required this.onSosTap,
    required this.onProfileTap,
  });

  final DriverOperationsController controller;
  final VoidCallback onCompleteDelivery;
  final VoidCallback onReportDispute;
  final VoidCallback onBack;
  final VoidCallback onSosTap;
  final VoidCallback onProfileTap;

  @override
  State<D32ProofOfDeliveryScreen> createState() =>
      _D32ProofOfDeliveryScreenState();
}

class _D32ProofOfDeliveryScreenState extends State<D32ProofOfDeliveryScreen> {
  final TextEditingController _otpController = TextEditingController(
    text: '8429',
  );
  final TextEditingController _notesController = TextEditingController();
  bool _intactConfirmed = true;
  bool _signatureRecorded = true;

  @override
  void initState() {
    super.initState();
    _otpController.text = widget.controller.consigneePodOtp.isEmpty
        ? '8429'
        : widget.controller.consigneePodOtp;
    widget.controller.updateConsigneeOtp(_otpController.text);
  }

  @override
  void dispose() {
    _otpController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (BuildContext context, _) {
        final bool canComplete =
            widget.controller.consigneePodOtp.trim().length == 4 &&
            widget.controller.podPhotosCount >= 2 &&
            _intactConfirmed &&
            _signatureRecorded;

        return DriverResponsiveScrollScaffold(
          appBar: DriverSubpageHeader(
            title: 'Proof of Delivery (POD)',
            subtitle: 'Step 3 of 3: Cargo Sign-Off',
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
                    label: 'CONFIRM DELIVERY & COMPLETE TRIP',
                    onPressed: canComplete ? widget.onCompleteDelivery : null,
                    backgroundColor: DriverColors.primaryContainer,
                  ),
                  const SizedBox(height: DriverSpacing.s1),
                  TextButton.icon(
                    onPressed: widget.onReportDispute,
                    icon: const Icon(
                      Icons.report_problem_outlined,
                      size: 16,
                      color: DriverColors.error,
                    ),
                    label: Text(
                      'Report Receiver Dispute / Exception',
                      style: DriverTypography.labelMd(
                        color: DriverColors.error,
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
                              label: 'VERIFIED',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                              icon: Icons.verified_user_rounded,
                            ),
                            DriverTagChip(
                              label: 'Arrived 11:32 AM (On Time)',
                              backgroundColor: DriverColors.surfaceContainerLow,
                              textColor: DriverColors.onSurface,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Text(
                        'Kalyani Tech Park · Bay 1',
                        style: DriverTypography.headlineSm(),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '#WB-9042-KA • Executive Secure • 12 / 12 Crates Unloaded & Inspected',
                        style: DriverTypography.bodyMd(),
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
                              'Consignee Handshake OTP',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                          const DriverTagChip(
                            label: 'MANDATORY',
                            backgroundColor: DriverColors.amberSoft,
                            textColor: DriverColors.amberText,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Request the 4-digit cargo handover OTP from receiver Rajesh Sharma to confirm unsealed receipt.',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      TextField(
                        controller: _otpController,
                        keyboardType: TextInputType.number,
                        maxLength: 4,
                        onChanged: widget.controller.updateConsigneeOtp,
                        style: DriverTypography.headlineLg(),
                        decoration: const InputDecoration(
                          labelText: '4-Digit Handover OTP',
                          counterText: '',
                          prefixIcon: Icon(Icons.pin_outlined),
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      Wrap(
                        spacing: DriverSpacing.s2,
                        runSpacing: DriverSpacing.s1,
                        children: <Widget>[
                          TextButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Handshake OTP resent to Rajesh Sharma.',
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.replay_rounded, size: 16),
                            label: const Text('Resend OTP'),
                          ),
                          TextButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Calling Rajesh Sharma...'),
                                ),
                              );
                            },
                            icon: const Icon(Icons.call_rounded, size: 16),
                            label: const Text('Call Receiver'),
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
                          children: <Widget>[
                            Text(
                              'Visual Delivery Proof',
                              style: DriverTypography.headlineSm(),
                            ),
                            DriverTagChip(
                              label:
                                  '${widget.controller.podPhotosCount} of 2 Required',
                              backgroundColor:
                                  widget.controller.podPhotosCount >= 2
                                  ? DriverColors.emeraldSoft
                                  : DriverColors.amberSoft,
                              textColor: widget.controller.podPhotosCount >= 2
                                  ? DriverColors.emeraldText
                                  : DriverColors.amberText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: DriverSpacing.s3),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: _PodPhotoBox(
                              title: 'Dock Goods Unloaded',
                              captured: widget.controller.podPhotosCount >= 1,
                              onTap: widget.controller.capturePodPhoto,
                            ),
                          ),
                          const SizedBox(width: DriverSpacing.s3),
                          Expanded(
                            child: _PodPhotoBox(
                              title: 'Physical Waybill Copy',
                              captured: widget.controller.podPhotosCount >= 2,
                              onTap: widget.controller.capturePodPhoto,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.s3),
                DriverSurfaceCard(
                  onTap: () =>
                      setState(() => _intactConfirmed = !_intactConfirmed),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Condition & Shortage',
                              style: DriverTypography.labelLg(),
                            ),
                          ),
                          DriverTagChip(
                            label: _intactConfirmed ? 'INTACT' : 'CHECK',
                            backgroundColor: _intactConfirmed
                                ? DriverColors.emeraldSoft
                                : DriverColors.amberSoft,
                            textColor: _intactConfirmed
                                ? DriverColors.emeraldText
                                : DriverColors.amberText,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'All 12 Crates Received Intact • No external damage or package seal tampering',
                        style: DriverTypography.bodyMd(),
                      ),
                      const SizedBox(height: DriverSpacing.s2),
                      TextField(
                        controller: _notesController,
                        decoration: const InputDecoration(
                          labelText: 'Receiving Handover Notes',
                          hintText: 'Optional dock sign-off remarks...',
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
                              'Receiver Digital Signature',
                              style: DriverTypography.headlineSm(),
                            ),
                          ),
                          TextButton(
                            onPressed: () => setState(
                              () => _signatureRecorded = !_signatureRecorded,
                            ),
                            child: Text(_signatureRecorded ? 'Clear' : 'Sign'),
                          ),
                        ],
                      ),
                      Container(
                        constraints: const BoxConstraints(minHeight: 82),
                        width: double.infinity,
                        padding: const EdgeInsets.all(DriverSpacing.s3),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: DriverColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: DriverColors.borderSubtle),
                        ),
                        child: _signatureRecorded
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  const Icon(
                                    Icons.draw_rounded,
                                    color: DriverColors.primary,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Verified e-Signature • Rajesh Sharma (Inward Logistics Lead)',
                                    style: DriverTypography.labelMd(
                                      color: DriverColors.primary,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              )
                            : Text(
                                'Tap Sign above to capture receiver signature',
                                style: DriverTypography.bodyMd(),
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

class _PodPhotoBox extends StatelessWidget {
  const _PodPhotoBox({
    required this.title,
    required this.captured,
    required this.onTap,
  });

  final String title;
  final bool captured;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(DriverSpacing.s3),
        decoration: BoxDecoration(
          color: captured
              ? DriverColors.emeraldSoft
              : DriverColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: captured
                ? DriverColors.emerald.withValues(alpha: 0.5)
                : DriverColors.borderSubtle,
          ),
        ),
        child: Column(
          children: <Widget>[
            Icon(
              captured ? Icons.check_circle_rounded : Icons.camera_alt_rounded,
              color: captured ? DriverColors.emerald : DriverColors.primary,
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: DriverTypography.labelMd(),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              captured ? 'Retake Photo' : 'Capture',
              style: DriverTypography.labelSm(
                color: captured
                    ? DriverColors.emeraldText
                    : DriverColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
