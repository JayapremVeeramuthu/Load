import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loadlink/core/routing/app_routes.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';
import 'package:loadlink/features/customer/constants/customer_strings.dart';
import 'package:loadlink/features/customer/constants/customer_typography.dart';
import 'package:loadlink/features/customer/fixtures/customer_onboarding_fixtures.dart';
import 'package:loadlink/features/customer/models/customer_auth_models.dart';
import 'package:loadlink/features/customer/presentation/controllers/customer_onboarding_controller.dart';
import 'package:loadlink/features/customer/presentation/widgets/customer_primary_button.dart';
import 'package:loadlink/features/customer/presentation/widgets/customer_profile_widgets.dart';
import 'package:loadlink/features/customer/presentation/widgets/customer_stack_header.dart';

/// U06 - Account Profile Setup (Stitch ID: ed8b398942e2409f9e951e95ccde89ae).
class CustomerAccountProfileSetupPage extends StatefulWidget {
  const CustomerAccountProfileSetupPage({
    super.key,
    required this.controller,
    this.onSetupCompleted,
  });

  final CustomerOnboardingController controller;
  final VoidCallback? onSetupCompleted;

  @override
  State<CustomerAccountProfileSetupPage> createState() =>
      _CustomerAccountProfileSetupPageState();
}

class _CustomerAccountProfileSetupPageState
    extends State<CustomerAccountProfileSetupPage> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _companyController;
  late final TextEditingController _gstinController;
  late final TextEditingController _promoController;

  @override
  void initState() {
    super.initState();
    final ctrl = widget.controller;
    _nameController = TextEditingController(text: ctrl.fullName);
    _emailController = TextEditingController(text: ctrl.email);
    _companyController = TextEditingController(text: ctrl.companyName);
    _gstinController = TextEditingController(text: ctrl.gstin);
    _promoController = TextEditingController(text: ctrl.promoCode);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _companyController.dispose();
    _gstinController.dispose();
    _promoController.dispose();
    super.dispose();
  }

  void _handleCompleteSetup() {
    FocusScope.of(context).unfocus();
    final error = widget.controller.validateProfileForm();
    if (error != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    showDialog<void>(
      context: context,
      builder: (ctx) => CustomerProfileSuccessModal(
        fullName: widget.controller.fullName,
        companyName: widget.controller.companyName,
        accountType: widget.controller.accountType,
        promoApplied: widget.controller.promoApplied,
        mandatoryDigitalSignature: widget.controller.mandatoryDigitalSignature,
        onContinue: () {
          Navigator.of(ctx).pop();
          if (widget.onSetupCompleted != null) {
            widget.onSetupCompleted!();
          } else {
            Navigator.of(context).pushNamedAndRemoveUntil(
              AppRoutes.customerSplash,
              (route) => false,
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final ctrl = widget.controller;
        return Scaffold(
          backgroundColor: CustomerColors.surface,
          body: Column(
            children: [
              const CustomerStackHeader(
                title: CustomerStrings.profileSetupTitle,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildProgressHeader(),
                      const SizedBox(height: 16),
                      _buildAvatarSection(ctrl),
                      const SizedBox(height: 18),
                      _buildPersonalCredentialsCard(ctrl),
                      const SizedBox(height: 20),
                      _buildClassificationSection(ctrl),
                      if (ctrl.accountType == CustomerAccountType.business) ...[
                        const SizedBox(height: 16),
                        _buildBusinessDetailsCard(ctrl),
                      ],
                      const SizedBox(height: 16),
                      _buildPromoCard(ctrl),
                      const SizedBox(height: 16),
                      _buildTrustRow(),
                      const SizedBox(height: 14),
                      CustomerPrimaryButton(
                        label: CustomerStrings.completeSetupCta,
                        backgroundColor: CustomerColors.primaryContainer,
                        onPressed: _handleCompleteSetup,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        CustomerStrings.profileCharterFootnote,
                        textAlign: TextAlign.center,
                        style: CustomerTypography.bodySm(
                          color: CustomerColors.textMuted,
                        ).copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProgressHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: CustomerColors.primaryFixed,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: CustomerColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    CustomerStrings.stepLabel,
                    style: CustomerTypography.labelSm(
                      color: CustomerColors.onPrimaryFixed,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              CustomerStrings.finalStep,
              style: CustomerTypography.labelSm(
                color: CustomerColors.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: const LinearProgressIndicator(
            value: 1.0,
            minHeight: 6,
            backgroundColor: CustomerColors.surfaceContainer,
            valueColor: AlwaysStoppedAnimation<Color>(
              CustomerColors.primaryContainer,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          CustomerStrings.setupYourProfile,
          style: CustomerTypography.headlineMd(color: CustomerColors.onSurface),
        ),
        const SizedBox(height: 2),
        Text(
          CustomerStrings.setupProfileSubtitle,
          style: CustomerTypography.bodySm(color: CustomerColors.textMuted),
        ),
      ],
    );
  }

  Widget _buildAvatarSection(CustomerOnboardingController ctrl) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                const SnackBar(
                  content: Text('Demo: Avatar upload selector opened'),
                ),
              );
          },
          child: SizedBox(
            width: 96,
            height: 96,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: CustomerColors.primaryFixed,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: CustomerColors.primary.withValues(alpha: 0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    ctrl.avatarInitials,
                    style: CustomerTypography.headlineLg(
                      color: CustomerColors.onPrimaryFixed,
                    ),
                  ),
                ),
                Positioned(
                  top: -2,
                  right: -2,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: CustomerColors.tertiaryFixed,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: CustomerColors.surface,
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      size: 10,
                      color: CustomerColors.onTertiaryFixed,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: CustomerColors.primaryContainer,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.16),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.photo_camera_outlined,
                      size: 16,
                      color: CustomerColors.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.add_a_photo_outlined,
              size: 14,
              color: CustomerColors.primaryContainer,
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                'Tap to personalize avatar',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CustomerTypography.labelSm(
                  color: CustomerColors.primaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPersonalCredentialsCard(CustomerOnboardingController ctrl) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CustomerColors.surfacePanel,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Full Legal Name',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CustomerTypography.labelMd(
                    color: CustomerColors.textMuted,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Verified via OTP',
                style: CustomerTypography.labelSm(
                  color: CustomerColors.primaryContainer,
                  fontWeight: FontWeight.w600,
                ).copyWith(fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 6),
          _StitchInputBox(
            fieldKey: const Key('profile_full_name_input'),
            controller: _nameController,
            icon: Icons.badge_outlined,
            hint: 'e.g., Rajesh Sharma',
            onChanged: ctrl.updateFullName,
          ),
          const SizedBox(height: 14),
          RichText(
            text: TextSpan(
              style: CustomerTypography.labelMd(
                color: CustomerColors.textMuted,
              ),
              children: [
                const TextSpan(text: 'Official Email '),
                TextSpan(
                  text: '(For e-way bills & GST invoices)',
                  style: CustomerTypography.labelMd(
                    color: CustomerColors.textMuted,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          _StitchInputBox(
            fieldKey: const Key('profile_email_input'),
            controller: _emailController,
            icon: Icons.mail_outline_rounded,
            hint: 'e.g., rajesh@enterprisefleet.in',
            keyboardType: TextInputType.emailAddress,
            onChanged: ctrl.updateEmail,
          ),
        ],
      ),
    );
  }

  Widget _buildClassificationSection(CustomerOnboardingController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Account Classification',
          style: CustomerTypography.labelMd(color: CustomerColors.textMuted),
        ),
        const SizedBox(height: 2),
        Text(
          'Tailors dispatch fleet options, credit limit, and GST tax credits.',
          style: CustomerTypography.bodySm(color: CustomerColors.textMuted),
        ),
        const SizedBox(height: 12),
        CustomerAccountClassificationCard(
          title: 'Individual / Home Shipper',
          description:
              'Occasional bookings, personal luggage, single furniture, or house moves.',
          icon: Icons.person_outline_rounded,
          tags: const ['Simple Receipts', 'UPI / Cash'],
          selected: ctrl.accountType == CustomerAccountType.personal,
          onTap: () => ctrl.setAccountType(CustomerAccountType.personal),
        ),
        const SizedBox(height: 12),
        CustomerAccountClassificationCard(
          title: 'Business / MSME / Trader',
          description:
              'B2B freight, full truckloads, 100% eligible for GST 18% Input Tax Credit.',
          icon: Icons.domain_rounded,
          tags: const ['Multi-truck Dispatch', 'Monthly Invoicing'],
          selected: ctrl.accountType == CustomerAccountType.business,
          recommended: true,
          onTap: () => ctrl.setAccountType(CustomerAccountType.business),
        ),
      ],
    );
  }

  Widget _buildBusinessDetailsCard(CustomerOnboardingController ctrl) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CustomerColors.surfacePanel,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(
                      Icons.corporate_fare_rounded,
                      size: 20,
                      color: CustomerColors.primaryContainer,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Registered Business Details',
                        style: CustomerTypography.headlineSm(
                          color: CustomerColors.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: CustomerColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Tax Compliant',
                  style: CustomerTypography.labelSm(
                    color: CustomerColors.onSecondaryContainer,
                  ).copyWith(fontSize: 11),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'Registered Entity / Trade Name',
            style: CustomerTypography.labelMd(color: CustomerColors.textMuted),
          ),
          const SizedBox(height: 6),
          _StitchInputBox(
            fieldKey: const Key('profile_company_input'),
            controller: _companyController,
            icon: Icons.storefront_outlined,
            hint: 'e.g., Apex Industrial Spares Ltd.',
            onChanged: ctrl.updateCompanyName,
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'GSTIN Identifier',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CustomerTypography.labelMd(
                    color: CustomerColors.textMuted,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Optional / Recommended',
                style: CustomerTypography.labelSm(
                  color: CustomerColors.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Container(
            height: 56,
            padding: const EdgeInsets.only(left: 14, right: 8),
            decoration: BoxDecoration(
              color: CustomerColors.surfaceCanvas,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.receipt_long_outlined,
                  size: 20,
                  color: CustomerColors.outline,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    key: const Key('profile_gstin_input'),
                    controller: _gstinController,
                    maxLength: 15,
                    textCapitalization: TextCapitalization.characters,
                    onChanged: ctrl.updateGstin,
                    style: GoogleFonts.manrope(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.8,
                      color: CustomerColors.textPrimary,
                    ),
                    decoration: InputDecoration(
                      counterText: '',
                      hintText: '29ABCDE1234F1Z5',
                      hintStyle: CustomerTypography.bodyMd(
                        color: CustomerColors.outline,
                      ),
                      border: InputBorder.none,
                      isCollapsed: true,
                    ),
                  ),
                ),
                InkWell(
                  key: const Key('profile_gstin_verify_btn'),
                  onTap: ctrl.verifyGstinMock,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: CustomerColors.tertiaryFixed,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.verified_outlined,
                          size: 15,
                          color: CustomerColors.onTertiaryFixed,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          ctrl.gstVerified ? 'Verified' : 'Verify',
                          style: CustomerTypography.labelSm(
                            color: CustomerColors.onTertiaryFixed,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (ctrl.gstError != null || ctrl.gstVerified) ...[
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  ctrl.gstError != null
                      ? Icons.error_outline_rounded
                      : Icons.check_circle_outline_rounded,
                  size: 15,
                  color: ctrl.gstError != null
                      ? CustomerColors.error
                      : CustomerColors.tertiary,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    ctrl.gstError ??
                        CustomerOnboardingFixtures.defaultGstVerifiedFeedback,
                    style: CustomerTypography.bodySm(
                      color: ctrl.gstError != null
                          ? CustomerColors.error
                          : CustomerColors.tertiary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: CustomerColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.draw_rounded,
                    size: 20,
                    color: CustomerColors.primaryContainer,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mandatory Digital e-Signature',
                        style: CustomerTypography.labelMd(
                          color: CustomerColors.onSurface,
                        ),
                      ),
                      Text(
                        'Receiver digital signature & geotagged photo required at drop-off.',
                        style: CustomerTypography.bodySm(
                          color: CustomerColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: ctrl.mandatoryDigitalSignature,
                  activeThumbColor: CustomerColors.surfacePanel,
                  activeTrackColor: CustomerColors.primaryContainer,
                  inactiveThumbColor: CustomerColors.surfacePanel,
                  inactiveTrackColor: CustomerColors.surfaceContainer,
                  onChanged: ctrl.setMandatoryDigitalSignature,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoCard(CustomerOnboardingController ctrl) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CustomerColors.surfacePanel,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(
                      Icons.local_offer_outlined,
                      size: 18,
                      color: CustomerColors.secondaryContainer,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'Referral or Promo Voucher',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: CustomerTypography.labelMd(
                          color: CustomerColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () {
                  _promoController.text =
                      CustomerOnboardingFixtures.defaultPromoCode;
                  ctrl.updatePromoCode(
                    CustomerOnboardingFixtures.defaultPromoCode,
                  );
                  ctrl.applyPromo();
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(64, 28),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'View Offers',
                  style: CustomerTypography.labelSm(
                    color: CustomerColors.primaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 56,
            padding: const EdgeInsets.only(left: 14, right: 8),
            decoration: BoxDecoration(
              color: CustomerColors.surfaceCanvas,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('profile_promo_input'),
                    controller: _promoController,
                    textCapitalization: TextCapitalization.characters,
                    onChanged: ctrl.updatePromoCode,
                    style: CustomerTypography.labelMd(
                      color: CustomerColors.textPrimary,
                      letterSpacing: 0.8,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Enter promo code',
                      hintStyle: CustomerTypography.bodyMd(
                        color: CustomerColors.outline,
                      ),
                      border: InputBorder.none,
                      isCollapsed: true,
                    ),
                  ),
                ),
                InkWell(
                  onTap: ctrl.applyPromo,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: CustomerColors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      ctrl.promoApplied ? 'Applied' : 'Apply',
                      style: CustomerTypography.labelMd(
                        color: ctrl.promoApplied
                            ? CustomerColors.primaryContainer
                            : CustomerColors.textMuted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (ctrl.promoApplied) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: CustomerColors.secondaryFixed,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle_outline_rounded,
                    size: 16,
                    color: CustomerColors.secondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: CustomerTypography.labelSm(
                          color: CustomerColors.onSecondaryFixed,
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                          TextSpan(
                            text: '${ctrl.promoCode} applied! ',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          const TextSpan(
                            text: '₹150 off first trip auto-credited',
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      _promoController.clear();
                      ctrl.removePromo();
                    },
                    child: const Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: CustomerColors.onSecondaryFixedVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTrustRow() {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      runSpacing: 4,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.lock_outline_rounded,
              size: 16,
              color: CustomerColors.tertiary,
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                '256-bit Bank Grade Encrypted',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CustomerTypography.labelSm(
                  color: CustomerColors.textMuted,
                ),
              ),
            ),
          ],
        ),
        Text(
          '•',
          style: CustomerTypography.labelSm(color: CustomerColors.textMuted),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.verified_user_outlined,
              size: 16,
              color: CustomerColors.tertiary,
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                'GSTN API Synced',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CustomerTypography.labelSm(
                  color: CustomerColors.textMuted,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StitchInputBox extends StatelessWidget {
  const _StitchInputBox({
    required this.fieldKey,
    required this.controller,
    required this.icon,
    required this.hint,
    required this.onChanged,
    this.keyboardType = TextInputType.text,
  });

  final Key fieldKey;
  final TextEditingController controller;
  final IconData icon;
  final String hint;
  final ValueChanged<String> onChanged;
  final TextInputType keyboardType;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: CustomerColors.surfaceCanvas,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: CustomerColors.outline),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              key: fieldKey,
              controller: controller,
              keyboardType: keyboardType,
              onChanged: onChanged,
              style: CustomerTypography.bodyMd(
                color: CustomerColors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: CustomerTypography.bodyMd(
                  color: CustomerColors.outline,
                ),
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
