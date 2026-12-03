import 'package:flutter/material.dart';

import '../controllers/driver_onboarding_controller.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_shared_chrome.dart';
import '../widgets/driver_theme.dart';

/// D17 - Bank & Payout Screen (Stitch ID: 4aa4e43927b14bce91b1531c8274690c).
class D17BankPayoutScreen extends StatefulWidget {
  const D17BankPayoutScreen({
    super.key,
    required this.controller,
    this.onContinue,
    this.onBack,
  });

  final DriverOnboardingController controller;
  final VoidCallback? onContinue;
  final VoidCallback? onBack;

  @override
  State<D17BankPayoutScreen> createState() => _D17BankPayoutScreenState();
}

class _D17BankPayoutScreenState extends State<D17BankPayoutScreen> {
  late final TextEditingController _holderCtrl;
  late final TextEditingController _acctCtrl;
  late final TextEditingController _confirmCtrl;
  late final TextEditingController _ifscCtrl;
  late final TextEditingController _upiCtrl;

  @override
  void initState() {
    super.initState();
    final c = widget.controller;
    _holderCtrl = TextEditingController(text: c.accountHolder);
    _acctCtrl = TextEditingController(text: c.accountNumber);
    _confirmCtrl = TextEditingController(text: c.confirmAccountNumber);
    _ifscCtrl = TextEditingController(text: c.ifscCode);
    _upiCtrl = TextEditingController(text: c.upiId);
  }

  @override
  void dispose() {
    _holderCtrl.dispose();
    _acctCtrl.dispose();
    _confirmCtrl.dispose();
    _ifscCtrl.dispose();
    _upiCtrl.dispose();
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
                  title: 'Bank & Payout Details',
                  onBack: widget.onBack,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const <Widget>[
                    Flexible(
                      child: DriverTagChip(
                        label: 'Step 7 of 8 • Payout Settlement',
                        backgroundColor: DriverColors.primaryFixed,
                        textColor: DriverColors.primary,
                      ),
                    ),
                    SizedBox(width: 8),
                    DriverTagChip(
                      icon: Icons.cloud_done_outlined,
                      label: 'Draft Saved',
                      backgroundColor: DriverColors.emeraldSoft,
                      textColor: DriverColors.emeraldText,
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'Bank & Payout Details',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: 6),
                Text(
                  'Add your verified bank account or UPI ID for direct daily trip settlement and weekly performance incentives.',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  color: DriverColors.emeraldSoft,
                  borderColor: DriverColors.emerald.withValues(alpha: 0.35),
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
                                  Icons.verified_rounded,
                                  color: DriverColors.emeraldText,
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    'Instant Penny-Drop Active',
                                    style: DriverTypography.headlineSm(
                                      color: DriverColors.emeraldText,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const DriverTagChip(
                              label: '₹1.00 Test',
                              backgroundColor: Colors.white,
                              textColor: DriverColors.emeraldText,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Automated real-time beneficiary name match directly through NPCI and RBI-licensed payment gateways.',
                        style: DriverTypography.labelMd(
                          color: DriverColors.emeraldText,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                DriverSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      TextField(
                        controller: _holderCtrl,
                        decoration: InputDecoration(
                          labelText: 'Account Holder Name',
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
                      TextField(
                        controller: _acctCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Bank Account Number',
                          hintText: 'Enter bank account number',
                          filled: true,
                          fillColor: DriverColors.surfaceContainerLow,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _confirmCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Re-enter Bank Account Number',
                          hintText: 'Re-enter bank account number',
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
                      TextField(
                        controller: _ifscCtrl,
                        textCapitalization: TextCapitalization.characters,
                        decoration: InputDecoration(
                          labelText: 'IFSC Code',
                          hintText: 'e.g. SBIN0000456',
                          filled: true,
                          fillColor: DriverColors.surfaceContainerLow,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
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
                              Icons.account_balance_rounded,
                              color: DriverColors.primaryContainer,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    'HDFC Bank Limited • RTGS / NEFT',
                                    style: DriverTypography.labelLg(),
                                  ),
                                  Text(
                                    'Peenya Industrial Area Branch, Bengaluru • 560058',
                                    style: DriverTypography.labelSm(),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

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
                              'UPI ID (Optional for On-Demand)',
                              style: DriverTypography.headlineSm(),
                            ),
                            const DriverTagChip(
                              icon: Icons.bolt_rounded,
                              label: '15-Min Instant',
                              backgroundColor: DriverColors.primaryFixed,
                              textColor: DriverColors.primary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: TextField(
                              controller: _upiCtrl,
                              decoration: InputDecoration(
                                hintText: 'ravikumar@okaxis or 9876543210@upi',
                                filled: true,
                                fillColor: DriverColors.surfaceContainerLow,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton(
                            onPressed: c.verifyUpi,
                            child: Text(c.upiVerified ? 'Verified' : 'Verify'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: DriverColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: <Widget>[
                            const Icon(
                              Icons.document_scanner_outlined,
                              color: DriverColors.primaryContainer,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    'passbook_scan_page1.jpg',
                                    style: DriverTypography.labelMd(
                                      color: DriverColors.onSurface,
                                    ),
                                  ),
                                  Text(
                                    '1.4 MB • Legible',
                                    style: DriverTypography.labelSm(),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.lg),

                DriverActionButton(
                  label: 'Verify Account & Continue',
                  onPressed: () {
                    c.markStepCompleted(7);
                    widget.onContinue?.call();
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
