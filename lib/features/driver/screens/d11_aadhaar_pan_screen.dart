import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D11 - Aadhaar & PAN Verification Screen (Stitch ID: 83d24c41587a49dbb2303136b26407bf).
class D11AadhaarPanScreen extends StatefulWidget {
  const D11AadhaarPanScreen({
    super.key,
    required this.controller,
    this.onContinue,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final VoidCallback? onContinue;
  final VoidCallback? onBack;

  @override
  State<D11AadhaarPanScreen> createState() => _D11AadhaarPanScreenState();
}

class _D11AadhaarPanScreenState extends State<D11AadhaarPanScreen> {
  late final TextEditingController _aadhaarCtrl;
  late final TextEditingController _panCtrl;

  @override
  void initState() {
    super.initState();
    _aadhaarCtrl = TextEditingController(text: widget.controller.aadhaarNumber);
    _panCtrl = TextEditingController(text: widget.controller.panNumber);
  }

  @override
  void dispose() {
    _aadhaarCtrl.dispose();
    _panCtrl.dispose();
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
                  title: 'Aadhaar & PAN KYC',
                  onBack: widget.onBack,
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: DriverTagChip(
                    icon: Icons.verified_user_outlined,
                    label: 'STEP 3 OF 8 • GOVT IDENTITY KYC',
                    backgroundColor: DriverColors.primaryFixed,
                    textColor: DriverColors.primary,
                  ),
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Aadhaar & PAN Verification',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: 6),
                Text(
                  'Required for tax compliance, direct trip earnings settlement, and UIDAI security verification.',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.md),

                // DigiLocker Fast-Track Banner
                Container(
                  padding: const EdgeInsets.all(DriverSpacing.md),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: <Color>[
                        DriverColors.primaryContainer,
                        DriverColors.primary,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(
                      DriverSpacing.radiusCard,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Expanded(
                            child: Text(
                              'Fast-Track with DigiLocker',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const DriverTagChip(
                            label: 'RECOMMENDED',
                            backgroundColor: DriverColors.secondaryAmber,
                            textColor: DriverColors.onSecondaryFixed,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Instant 1-minute verification • No physical document scan needed',
                        style: DriverTypography.labelMd(
                          color: DriverColors.primaryFixedDim,
                        ),
                      ),
                      const SizedBox(height: 12),
                      DriverActionButton(
                        label: c.digilockerVerified
                            ? 'DigiLocker Verified'
                            : 'Verify via DigiLocker OTP',
                        backgroundColor: Colors.white,
                        foregroundColor: DriverColors.primary,
                        trailingIcon: c.digilockerVerified
                            ? Icons.check_circle_rounded
                            : Icons.cloud_sync_outlined,
                        onPressed: c.verifyKycIdentity,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Aadhaar Card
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
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                const Icon(
                                  Icons.badge_outlined,
                                  color: DriverColors.primaryContainer,
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        'Aadhaar Card',
                                        style: DriverTypography.headlineSm(),
                                      ),
                                      Text(
                                        'UIDAI Official Authentication',
                                        style: DriverTypography.labelSm(),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const DriverTagChip(
                              label: 'Direct Sync',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Aadhaar Card Number',
                        style: DriverTypography.labelMd(
                          color: DriverColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _aadhaarCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: DriverColors.surfaceContainerLow,
                          suffixIcon: const Icon(
                            Icons.check_circle_rounded,
                            color: DriverColors.emerald,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Physical Card Photos (Audit Trail)',
                        style: DriverTypography.labelMd(
                          color: DriverColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: const <Widget>[
                          Expanded(
                            child: _ScanBox(
                              title: 'Front Side',
                              status: 'Corner OK',
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: _ScanBox(
                              title: 'Back Side',
                              status: 'Corner OK',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Income Tax PAN Card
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
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                const Icon(
                                  Icons.account_balance_outlined,
                                  color: DriverColors.primaryContainer,
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        'Income Tax PAN',
                                        style: DriverTypography.headlineSm(),
                                      ),
                                      Text(
                                        'Direct Tax & TDS Compliant',
                                        style: DriverTypography.labelSm(),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const DriverTagChip(
                              label: 'NSDL Validated',
                              backgroundColor: DriverColors.emeraldSoft,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _panCtrl,
                        textCapitalization: TextCapitalization.characters,
                        decoration: InputDecoration(
                          labelText: 'PAN Card Number',
                          filled: true,
                          fillColor: DriverColors.surfaceContainerLow,
                          suffixIcon: const Icon(
                            Icons.check_circle_rounded,
                            color: DriverColors.emerald,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const DriverTagChip(
                        icon: Icons.verified_rounded,
                        label: 'Name matched: Ravi Kumar (100% match)',
                        backgroundColor: DriverColors.emeraldSoft,
                        textColor: DriverColors.emeraldText,
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: DriverColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: <Widget>[
                            const Icon(
                              Icons.description_outlined,
                              color: DriverColors.primaryContainer,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    'pan_front_original.jpg',
                                    style: DriverTypography.labelMd(
                                      color: DriverColors.onSurface,
                                    ),
                                  ),
                                  Text(
                                    'Uploaded (Clear & Glare-free)',
                                    style: DriverTypography.labelSm(),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.visibility_outlined,
                              color: DriverColors.primaryContainer,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.sm),

                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: c.aadhaarConsent,
                  activeColor: DriverColors.primaryContainer,
                  onChanged: (v) => c.toggleAadhaarConsent(v ?? true),
                  title: Text(
                    'I authorize FreightGo to verify my Aadhaar credentials via UIDAI DigiLocker gateway in compliance with the IT Act 2000.',
                    style: DriverTypography.labelMd(),
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverActionButton(
                  label: 'Verify & Continue',
                  onPressed: c.aadhaarConsent
                      ? () {
                          c.verifyKycIdentity();
                          widget.onContinue?.call();
                        }
                      : null,
                ),
                const SizedBox(height: 8),
                Text(
                  'ISO 27001 Certified • Takes less than 30 seconds',
                  textAlign: TextAlign.center,
                  style: DriverTypography.labelSm(),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _ScanBox extends StatelessWidget {
  const _ScanBox({required this.title, required this.status});

  final String title;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: DriverColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: DriverColors.borderSubtle),
      ),
      child: Column(
        children: <Widget>[
          const Icon(Icons.crop_free_rounded, color: DriverColors.emerald),
          const SizedBox(height: 4),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: DriverTypography.labelMd(color: DriverColors.onSurface),
          ),
          Text(
            status,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: DriverTypography.labelSm(color: DriverColors.emeraldText),
          ),
        ],
      ),
    );
  }
}
