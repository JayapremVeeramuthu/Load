import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:loadlink/core/routing/app_routes.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';
import 'package:loadlink/features/customer/constants/customer_strings.dart';
import 'package:loadlink/features/customer/constants/customer_typography.dart';
import 'package:loadlink/features/customer/fixtures/customer_onboarding_fixtures.dart';
import 'package:loadlink/features/customer/models/customer_auth_models.dart';
import 'package:loadlink/features/customer/presentation/controllers/customer_onboarding_controller.dart';
import 'package:loadlink/features/customer/presentation/widgets/customer_primary_button.dart';
import 'package:loadlink/features/customer/presentation/widgets/customer_stack_header.dart';

/// U04 - Phone Number Entry (Stitch ID: ca6bf90b02ca46caa5fd155c75624e78).
class CustomerPhoneNumberEntryPage extends StatefulWidget {
  const CustomerPhoneNumberEntryPage({
    super.key,
    required this.controller,
    this.onSubmitPhone,
  });

  final CustomerOnboardingController controller;
  final VoidCallback? onSubmitPhone;

  @override
  State<CustomerPhoneNumberEntryPage> createState() =>
      _CustomerPhoneNumberEntryPageState();
}

class _CustomerPhoneNumberEntryPageState
    extends State<CustomerPhoneNumberEntryPage> {
  late final TextEditingController _phoneTextController;
  bool _isSending = false;

  @override
  void initState() {
    super.initState();
    _phoneTextController = TextEditingController(
      text: widget.controller.formattedPhoneDigits,
    );
  }

  @override
  void dispose() {
    _phoneTextController.dispose();
    super.dispose();
  }

  void _syncTextFromController() {
    final formatted = widget.controller.formattedPhoneDigits;
    if (_phoneTextController.text != formatted) {
      _phoneTextController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  void _handlePhoneChange(String value) {
    widget.controller.updatePhoneInput(value);
    _syncTextFromController();
  }

  void _handleUseDemoNumber() {
    widget.controller.fillDemoPhoneNumber();
    _syncTextFromController();
  }

  void _handleClear() {
    widget.controller.clearPhoneInput();
    _syncTextFromController();
  }

  Future<void> _handleGetOtp() async {
    if (!widget.controller.isPhoneValid || _isSending) return;
    FocusScope.of(context).unfocus();
    setState(() => _isSending = true);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Dispatching 6-digit OTP code to ${widget.controller.displayPhoneWithDialCode}',
          ),
          duration: const Duration(seconds: 2),
        ),
      );

    await Future<void>.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;
    setState(() => _isSending = false);

    if (widget.onSubmitPhone != null) {
      widget.onSubmitPhone!();
      return;
    }
    Navigator.of(context).pushNamed(AppRoutes.customerOtpVerify);
  }

  void _showAssistanceDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: CustomerColors.surfacePanel,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: const BoxDecoration(
                          color: CustomerColors.primaryFixed,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.support_agent_rounded,
                          size: 18,
                          color: CustomerColors.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Login Assistance',
                        style: CustomerTypography.headlineSm(
                          color: CustomerColors.onSurface,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    icon: const Icon(Icons.close_rounded, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Corporate billing, GST manifests, or having trouble receiving an SMS OTP code? Contact 24/7 Priority Logistics Dispatch desk:',
                style: CustomerTypography.bodySm(
                  color: CustomerColors.textMuted,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: CustomerColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'FLEET HELPLINE',
                      style: CustomerTypography.labelSm(
                        color: CustomerColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '1800-419-8800',
                      style: CustomerTypography.headlineSm(
                        color: CustomerColors.primary,
                      ),
                    ),
                    Text(
                      'Toll-free across all transport hubs',
                      style: CustomerTypography.labelSm(
                        color: CustomerColors.textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 44,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: CustomerColors.primary,
                    foregroundColor: CustomerColors.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Understood'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCountryPicker() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: CustomerColors.surfacePanel,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final cc in CustomerOnboardingFixtures.countryCodes)
                ListTile(
                  leading: Text(
                    cc.shortCode,
                    style: CustomerTypography.labelMd(
                      color: CustomerColors.primary,
                    ),
                  ),
                  title: Text(cc.countryName),
                  trailing: Text(
                    cc.dialCode,
                    style: CustomerTypography.labelMd(
                      color: CustomerColors.onSurface,
                    ),
                  ),
                  onTap: () {
                    widget.controller.setCountryCode(cc);
                    Navigator.of(ctx).pop();
                  },
                ),
            ],
          ),
        ),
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
              const CustomerStackHeader(title: CustomerStrings.phoneEntryTitle),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildUtilityRow(),
                      const SizedBox(height: 10),
                      _buildHeroCard(),
                      const SizedBox(height: 16),
                      _buildAccountTypeSection(ctrl),
                      const SizedBox(height: 14),
                      _buildOperationalBanner(),
                      const SizedBox(height: 14),
                      _buildPhoneInputSection(ctrl),
                      const SizedBox(height: 16),
                      _buildWhatsappOptInCard(ctrl),
                      const SizedBox(height: 16),
                      _buildNetworkStatusCard(),
                      const SizedBox(height: 18),
                      CustomerPrimaryButton(
                        label: _isSending
                            ? 'SENDING OTP...'
                            : CustomerStrings.getOtpCode,
                        enabled: ctrl.isPhoneValid,
                        isLoading: _isSending,
                        backgroundColor: CustomerColors.primaryContainer,
                        onPressed: _handleGetOtp,
                      ),
                      const SizedBox(height: 14),
                      _buildTermsFootnote(context),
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

  Widget _buildUtilityRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: CustomerColors.tertiaryFixedDim,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  CustomerStrings.secureVerification,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CustomerTypography.labelSm(
                    color: CustomerColors.textMuted,
                    letterSpacing: 0.9,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: _showAssistanceDialog,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: CustomerColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.help_outline_rounded,
                  size: 18,
                  color: CustomerColors.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  CustomerStrings.assistance,
                  style: CustomerTypography.labelSm(
                    color: CustomerColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CustomerColors.surfacePanel,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: CustomerColors.primaryFixed,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.lock_person_outlined,
              size: 26,
              color: CustomerColors.primary,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  CustomerStrings.enterMobileTitle,
                  style: CustomerTypography.headlineMd(
                    color: CustomerColors.onSurface,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  CustomerStrings.enterMobileSubtitle,
                  style: CustomerTypography.bodySm(
                    color: CustomerColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountTypeSection(CustomerOnboardingController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4),
          child: Text(
            CustomerStrings.selectAccountType,
            style: CustomerTypography.labelSm(
              color: CustomerColors.textMuted,
              letterSpacing: 0.9,
            ),
          ),
        ),
        const SizedBox(height: 8),
        _AccountTypeRadioCard(
          title: 'Personal / Household',
          subtitle: 'Furniture, house shifting, individual parcels',
          trailingIcon: Icons.home_work_outlined,
          selected: ctrl.accountType == CustomerAccountType.personal,
          onTap: () => ctrl.setAccountType(CustomerAccountType.personal),
        ),
        const SizedBox(height: 10),
        _AccountTypeRadioCard(
          title: 'Business & Commercial',
          subtitle: 'GST billing, factory dispatches, wholesale cargo',
          badge: 'B2B Priority',
          trailingIcon: Icons.local_shipping_outlined,
          selected: ctrl.accountType == CustomerAccountType.business,
          onTap: () => ctrl.setAccountType(CustomerAccountType.business),
        ),
      ],
    );
  }

  Widget _buildOperationalBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CustomerColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: CustomerColors.surfacePanel,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.verified_user_outlined,
              size: 22,
              color: CustomerColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Executive Dispatch Auth',
                  style: CustomerTypography.labelMd(
                    color: CustomerColors.onSurface,
                  ),
                ),
                Text(
                  'End-to-end encrypted manifests',
                  style: CustomerTypography.bodySm(
                    color: CustomerColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: CustomerColors.surfacePanel,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: CustomerColors.tertiaryFixedDim,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'Tier-1 Fleet',
                  style: CustomerTypography.labelSm(
                    color: CustomerColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneInputSection(CustomerOnboardingController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                'Active Mobile Phone',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CustomerTypography.labelMd(
                  color: CustomerColors.textMuted,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${ctrl.rawPhoneDigits.length} / 10 digits',
              style: CustomerTypography.labelSm(
                color: CustomerColors.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 12),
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
          child: Row(
            children: [
              InkWell(
                onTap: _showCountryPicker,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: CustomerColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const _IndiaFlagIcon(),
                      const SizedBox(width: 8),
                      Text(
                        ctrl.countryCode.dialCode,
                        style: CustomerTypography.labelMd(
                          color: CustomerColors.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.expand_more_rounded,
                        size: 18,
                        color: CustomerColors.textMuted,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: 1,
                height: 24,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                color: CustomerColors.surfaceContainerHigh,
              ),
              Expanded(
                child: TextField(
                  key: const Key('customer_phone_input'),
                  controller: _phoneTextController,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9\s]')),
                    LengthLimitingTextInputFormatter(11),
                  ],
                  onChanged: _handlePhoneChange,
                  style: CustomerTypography.headlineSm(
                    color: CustomerColors.onSurface,
                  ).copyWith(letterSpacing: 0.8),
                  decoration: InputDecoration(
                    hintText: '98450 12345',
                    hintStyle: CustomerTypography.headlineSm(
                      color: CustomerColors.outlineVariant,
                    ),
                    border: InputBorder.none,
                    isCollapsed: true,
                  ),
                ),
              ),
              if (ctrl.rawPhoneDigits.isNotEmpty)
                Semantics(
                  button: true,
                  label: 'Clear entered phone number',
                  child: InkWell(
                    onTap: _handleClear,
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: CustomerColors.surfaceContainer,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: CustomerColors.textMuted,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Format: 5 digits + 5 digits',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CustomerTypography.labelSm(
                    color: CustomerColors.textMuted,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: _handleUseDemoNumber,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  minimumSize: const Size(44, 32),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  CustomerStrings.useDemoFleetNumber,
                  style: CustomerTypography.labelSm(
                    color: CustomerColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWhatsappOptInCard(CustomerOnboardingController ctrl) {
    return InkWell(
      onTap: () => ctrl.setWhatsappOptIn(!ctrl.whatsappOptIn),
      borderRadius: BorderRadius.circular(12),
      child: Container(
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 24,
              height: 24,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                color: ctrl.whatsappOptIn
                    ? CustomerColors.tertiaryContainer
                    : CustomerColors.surfaceContainer,
                borderRadius: BorderRadius.circular(6),
              ),
              child: ctrl.whatsappOptIn
                  ? const Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: CustomerColors.onTertiary,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        'Send booking receipts & driver contact',
                        style: CustomerTypography.labelMd(
                          color: CustomerColors.onSurface,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: CustomerColors.whatsAppBg,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.chat_bubble_outline_rounded,
                              size: 13,
                              color: CustomerColors.whatsAppFg,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'WhatsApp',
                              style: CustomerTypography.labelSm(
                                color: CustomerColors.whatsAppFg,
                              ).copyWith(fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Receive live GPS cargo tracking links, e-waybill PDF receipts, and driver contact directly on WhatsApp.',
                    style: CustomerTypography.bodySm(
                      color: CustomerColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNetworkStatusCard() {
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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'CARGO NETWORK STATUS',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CustomerTypography.labelSm(
                    color: CustomerColors.textMuted,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: CustomerColors.tertiaryFixedDim,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        '99.8% On-Time Delivery',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: CustomerTypography.labelSm(
                          color: CustomerColors.tertiaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(
              CustomerOnboardingFixtures.networkStatusMetrics.length,
              (index) {
                final item =
                    CustomerOnboardingFixtures.networkStatusMetrics[index];
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.only(
                      left: index == 0 ? 0 : 4,
                      right: index == 2 ? 0 : 4,
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 6,
                    ),
                    decoration: BoxDecoration(
                      color: CustomerColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Text(
                          item.value,
                          style: CustomerTypography.headlineSm(
                            color: CustomerColors.primary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.label,
                          textAlign: TextAlign.center,
                          style: CustomerTypography.labelSm(
                            color: CustomerColors.textMuted,
                          ).copyWith(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsFootnote(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            'By continuing, you agree to FleetPulse’s ',
            style: CustomerTypography.bodySm(color: CustomerColors.textMuted),
          ),
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Terms of Service: All transport is governed under carrier logistics protocol 2025.',
                    ),
                  ),
                );
            },
            child: Text(
              'Terms of Service',
              style: CustomerTypography.bodySm(
                color: CustomerColors.primary,
                fontWeight: FontWeight.w600,
              ).copyWith(decoration: TextDecoration.underline),
            ),
          ),
          Text(
            ' & ',
            style: CustomerTypography.bodySm(color: CustomerColors.textMuted),
          ),
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Commercial Cargo Privacy Policy: Manifests and telemetry are protected via 256-bit AES encryption.',
                    ),
                  ),
                );
            },
            child: Text(
              'Commercial Cargo Privacy Policy.',
              style: CustomerTypography.bodySm(
                color: CustomerColors.primary,
                fontWeight: FontWeight.w600,
              ).copyWith(decoration: TextDecoration.underline),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountTypeRadioCard extends StatelessWidget {
  const _AccountTypeRadioCard({
    required this.title,
    required this.subtitle,
    required this.trailingIcon,
    required this.selected,
    required this.onTap,
    this.badge,
  });

  final String title;
  final String subtitle;
  final IconData trailingIcon;
  final bool selected;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? Color.lerp(
              CustomerColors.surfacePanel,
              CustomerColors.primaryFixed,
              0.22,
            )
          : CustomerColors.surfacePanel,
      borderRadius: BorderRadius.circular(12),
      elevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.05),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 20,
                height: 20,
                margin: const EdgeInsets.only(top: 2),
                decoration: BoxDecoration(
                  color: selected
                      ? CustomerColors.primary
                      : CustomerColors.surfaceContainer,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: selected
                    ? Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: CustomerColors.onPrimary,
                          shape: BoxShape.circle,
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  title,
                                  style: CustomerTypography.headlineSm(
                                    color: CustomerColors.onSurface,
                                  ),
                                ),
                              ),
                              if (badge != null) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: CustomerColors.primaryContainer,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    badge!,
                                    style: CustomerTypography.labelSm(
                                      color: CustomerColors.primaryFixed,
                                    ).copyWith(fontSize: 11),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          trailingIcon,
                          size: 20,
                          color: selected
                              ? CustomerColors.primary
                              : CustomerColors.textMuted,
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: CustomerTypography.bodySm(
                        color: CustomerColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IndiaFlagIcon extends StatelessWidget {
  const _IndiaFlagIcon();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(2),
      child: SizedBox(
        width: 20,
        height: 14,
        child: Column(
          children: [
            Expanded(child: Container(color: const Color(0xFFFF9933))),
            Expanded(
              child: Container(
                color: Colors.white,
                alignment: Alignment.center,
                child: Container(
                  width: 4,
                  height: 4,
                  decoration: const BoxDecoration(
                    color: Color(0xFF000080),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            Expanded(child: Container(color: const Color(0xFF138808))),
          ],
        ),
      ),
    );
  }
}
