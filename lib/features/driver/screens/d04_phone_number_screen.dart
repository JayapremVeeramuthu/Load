import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../controllers/driver_auth_controller.dart';
import '../fixtures/driver_auth_fixtures.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_theme.dart';

/// D04 - Phone Number Login Screen (Stitch ID: 17407c6245bf49bda797f73dc078e0d3).
class D04PhoneNumberScreen extends StatefulWidget {
  const D04PhoneNumberScreen({
    super.key,
    required this.controller,
    this.onOtpSent,
  });

  final DriverAuthController controller;
  final VoidCallback? onOtpSent;

  @override
  State<D04PhoneNumberScreen> createState() => _D04PhoneNumberScreenState();
}

class _D04PhoneNumberScreenState extends State<D04PhoneNumberScreen> {
  late final TextEditingController _phoneController;
  late final FocusNode _phoneFocusNode;
  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController(
      text: widget.controller.phoneNumber,
    );
    _phoneFocusNode = FocusNode();
    _termsRecognizer = TapGestureRecognizer()
      ..onTap = () => _showInfoSheet(
        title: 'Terms of Service',
        body:
            'FreightGo Driver Portal access is reserved for registered fleet '
            'partners and commercial drivers. By continuing, you agree to '
            'follow route manifest guidelines and safety checks.',
      );
    _privacyRecognizer = TapGestureRecognizer()
      ..onTap = () => _showInfoSheet(
        title: 'Privacy Policy',
        body:
            'Your mobile number and verification details are used for '
            'driver sign-in, dispatch manifest access, and trip alerts.',
      );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocusNode.dispose();
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

  Future<void> _handleSendOtp() async {
    FocusScope.of(context).unfocus();
    final ok = await widget.controller.sendOtp();
    if (!mounted) return;
    if (ok) widget.onOtpSent?.call();
  }

  void _showCountryPicker() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: DriverColors.surfaceContainerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(DriverSpacing.radiusCard),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(DriverSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Select Country Code',
                  style: DriverTypography.headlineSm(),
                ),
                const SizedBox(height: DriverSpacing.sm),
                ...DriverAuthFixtures.countryCodes.map((country) {
                  final selected =
                      country.dialCode ==
                      widget.controller.selectedCountry.dialCode;
                  return ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        DriverSpacing.radiusXl,
                      ),
                    ),
                    selected: selected,
                    selectedTileColor: DriverColors.primaryFixed.withValues(
                      alpha: 0.5,
                    ),
                    leading: Text(
                      country.dialCode,
                      style: DriverTypography.headlineSm(
                        color: DriverColors.primaryContainer,
                      ),
                    ),
                    title: Text(
                      country.countryName,
                      style: DriverTypography.bodyMd(
                        color: DriverColors.onSurface,
                      ),
                    ),
                    trailing: selected
                        ? const Icon(
                            Icons.check_circle_rounded,
                            color: DriverColors.primaryContainer,
                          )
                        : null,
                    onTap: () {
                      widget.controller.setCountry(country);
                      _phoneController.text = widget.controller.phoneNumber;
                      _phoneController.selection = TextSelection.collapsed(
                        offset: _phoneController.text.length,
                      );
                      Navigator.of(context).pop();
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showInfoSheet({required String title, required String body}) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: DriverColors.surfaceContainerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(DriverSpacing.radiusCard),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(DriverSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: DriverTypography.headlineMd()),
                const SizedBox(height: DriverSpacing.sm),
                Text(body, style: DriverTypography.bodyMd()),
                const SizedBox(height: DriverSpacing.lg),
                DriverActionButton(
                  label: 'Close',
                  trailingIcon: null,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final country = widget.controller.selectedCountry;
        final digits = widget.controller.phoneNumber;
        final isPhoneValid = digits.length == country.expectedLength;
        final isChecked = widget.controller.acceptedTerms;
        final canSubmit =
            isPhoneValid && isChecked && !widget.controller.isBusy;

        return DriverResponsiveScrollScaffold(
          backgroundColor: DriverColors.surface,
          padding: const EdgeInsets.symmetric(
            horizontal: DriverSpacing.md,
            vertical: DriverSpacing.md,
          ),
          builder: (context, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // Top Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Flexible(
                      child: DriverStatusPill(
                        label: 'Fleet Driver Portal',
                        dotColor: DriverColors.primaryContainer,
                        textColor: DriverColors.primaryContainer,
                        borderColor: DriverColors.outlineVariant.withValues(
                          alpha: 0.30,
                        ),
                      ),
                    ),
                    const SizedBox(width: DriverSpacing.sm),
                    Material(
                      color: DriverColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(9999),
                      child: InkWell(
                        onTap: () => _showInfoSheet(
                          title: 'Driver Login Help',
                          body:
                              'Enter your ${country.expectedLength}-digit registered '
                              'mobile number to receive a 6-digit SMS OTP. Contact '
                              'your fleet coordinator if your number is unassigned.',
                        ),
                        borderRadius: BorderRadius.circular(9999),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 36),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                const Icon(
                                  Icons.help_outline_rounded,
                                  size: 18,
                                  color: DriverColors.onSurfaceVariant,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Help',
                                  style: DriverTypography.labelMd(
                                    color: DriverColors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: DriverSpacing.lg),

                // Purple Hero Dispatch Banner (exact Stitch D04_1740)
                ClipRRect(
                  borderRadius: BorderRadius.circular(DriverSpacing.radiusCard),
                  child: Container(
                    height: 144,
                    width: double.infinity,
                    color: DriverColors.primaryContainer,
                    child: Stack(
                      fit: StackFit.expand,
                      children: <Widget>[
                        const Opacity(
                          opacity: 0.85,
                          child: DriverStitchNetworkArtwork(
                            imageUrl: DriverAuthFixtures.d04BannerImageUrl,
                            isBanner: true,
                          ),
                        ),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: <Color>[
                                DriverColors.primary.withValues(alpha: 0.95),
                                DriverColors.primary.withValues(alpha: 0.50),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(DriverSpacing.md),
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Row(
                              children: <Widget>[
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: DriverColors.primaryContainer,
                                    borderRadius: BorderRadius.circular(
                                      DriverSpacing.radiusXl,
                                    ),
                                    border: Border.all(
                                      color: DriverColors.primaryFixedDim
                                          .withValues(alpha: 0.30),
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.local_shipping_rounded,
                                    size: 20,
                                    color: DriverColors.onPrimary,
                                  ),
                                ),
                                const SizedBox(width: DriverSpacing.sm),
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        'READY FOR DISPATCH',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: DriverTypography.labelSm(
                                          color: DriverColors.primaryFixedDim,
                                        ).copyWith(letterSpacing: 0.8),
                                      ),
                                      Text(
                                        'Sign in to view your manifest',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: DriverTypography.headlineSm(
                                          color: DriverColors.onPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: DriverSpacing.lg),

                // Headline
                Text(
                  'Enter your mobile number',
                  style: DriverTypography.displayLgMobile(),
                ),
                const SizedBox(height: DriverSpacing.sm),
                Text(
                  'We will send a 6-digit OTP to verify your account',
                  style: DriverTypography.bodyMd(),
                ),
                const SizedBox(height: DriverSpacing.lg),

                // Input Card
                Container(
                  padding: const EdgeInsets.all(DriverSpacing.md),
                  decoration: BoxDecoration(
                    color: DriverColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(
                      DriverSpacing.radiusCard,
                    ),
                    border: Border.all(
                      color: DriverColors.outlineVariant.withValues(
                        alpha: 0.30,
                      ),
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: DriverColors.onSurface.withValues(alpha: 0.04),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Mobile Number',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: DriverTypography.labelMd(
                                color: DriverColors.onSurface,
                              ),
                            ),
                          ),
                          const SizedBox(width: DriverSpacing.sm),
                          Text(
                            '${digits.length} / ${country.expectedLength}',
                            style: DriverTypography.labelSm().copyWith(
                              fontFeatures: DriverTypography.tabularFigures,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.md),
                      Row(
                        children: <Widget>[
                          Material(
                            color: DriverColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(
                              DriverSpacing.radiusXl,
                            ),
                            child: InkWell(
                              onTap: _showCountryPicker,
                              borderRadius: BorderRadius.circular(
                                DriverSpacing.radiusXl,
                              ),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  minHeight: DriverSpacing.minTouchHeight,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: DriverSpacing.md,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      Text(
                                        country.dialCode,
                                        style: DriverTypography.headlineSm(
                                          color: DriverColors.primaryContainer,
                                        ).copyWith(fontWeight: FontWeight.w700),
                                      ),
                                      const SizedBox(width: DriverSpacing.xs),
                                      const Icon(
                                        Icons.expand_more_rounded,
                                        size: 20,
                                        color: DriverColors.primaryContainer,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: DriverSpacing.sm),
                          Expanded(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                minHeight: DriverSpacing.minTouchHeight,
                              ),
                              child: TextField(
                                key: const Key('driver_phone_input'),
                                controller: _phoneController,
                                focusNode: _phoneFocusNode,
                                keyboardType: TextInputType.phone,
                                textInputAction: TextInputAction.done,
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(
                                    country.expectedLength,
                                  ),
                                ],
                                onChanged: widget.controller.setPhoneNumber,
                                onSubmitted: (_) {
                                  if (canSubmit) _handleSendOtp();
                                },
                                style:
                                    DriverTypography.headlineSm(
                                      color: DriverColors.onSurface,
                                    ).copyWith(
                                      fontFeatures:
                                          DriverTypography.tabularFigures,
                                    ),
                                decoration: InputDecoration(
                                  hintText: '98765 43210',
                                  hintStyle: DriverTypography.headlineSm(
                                    color: DriverColors.outline,
                                  ),
                                  filled: true,
                                  fillColor: DriverColors.surfaceContainerLow,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: DriverSpacing.md,
                                    vertical: 16,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      DriverSpacing.radiusXl,
                                    ),
                                    borderSide: BorderSide.none,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      DriverSpacing.radiusXl,
                                    ),
                                    borderSide: const BorderSide(
                                      color: DriverColors.primaryContainer,
                                      width: 2,
                                    ),
                                  ),
                                  suffixIcon: AnimatedOpacity(
                                    duration: const Duration(milliseconds: 160),
                                    opacity: isPhoneValid ? 1.0 : 0.0,
                                    child: const Icon(
                                      Icons.check_circle_rounded,
                                      color: DriverColors.primaryContainer,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: DriverSpacing.md),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: DriverColors.surfaceContainerLow.withValues(
                            alpha: 0.80,
                          ),
                          borderRadius: BorderRadius.circular(
                            DriverSpacing.radiusXl,
                          ),
                          border: Border.all(
                            color: DriverColors.outlineVariant.withValues(
                              alpha: 0.20,
                            ),
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            const Icon(
                              Icons.verified_user_outlined,
                              size: 18,
                              color: DriverColors.primaryContainer,
                            ),
                            const SizedBox(width: DriverSpacing.sm),
                            Expanded(
                              child: Text(
                                'Registered driver number required for route access',
                                style: DriverTypography.labelSm(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: DriverSpacing.md),

                // Terms Checkbox
                InkWell(
                  onTap: () => widget.controller.setAcceptedTerms(!isChecked),
                  borderRadius: BorderRadius.circular(DriverSpacing.radiusCard),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: DriverSpacing.minTouchHeight,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: DriverSpacing.xs,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          SizedBox(
                            key: const Key('driver_terms_checkbox'),
                            width: 48,
                            height: 48,
                            child: Center(
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: isChecked
                                      ? DriverColors.primaryContainer
                                      : DriverColors.surfaceContainerHigh,
                                  borderRadius: BorderRadius.circular(
                                    DriverSpacing.radiusXl,
                                  ),
                                ),
                                child: isChecked
                                    ? const Icon(
                                        Icons.check_rounded,
                                        size: 16,
                                        color: DriverColors.onPrimary,
                                      )
                                    : null,
                              ),
                            ),
                          ),
                          const SizedBox(width: DriverSpacing.xs),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Text.rich(
                                TextSpan(
                                  text: 'I agree to the ',
                                  style: DriverTypography.bodyMd(),
                                  children: <InlineSpan>[
                                    TextSpan(
                                      text: 'Terms of Service',
                                      recognizer: _termsRecognizer,
                                      style:
                                          DriverTypography.labelLg(
                                            color:
                                                DriverColors.primaryContainer,
                                          ).copyWith(
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor: DriverColors
                                                .primaryContainer
                                                .withValues(alpha: 0.35),
                                          ),
                                    ),
                                    const TextSpan(text: ' and '),
                                    TextSpan(
                                      text: 'Privacy Policy',
                                      recognizer: _privacyRecognizer,
                                      style:
                                          DriverTypography.labelLg(
                                            color:
                                                DriverColors.primaryContainer,
                                          ).copyWith(
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor: DriverColors
                                                .primaryContainer
                                                .withValues(alpha: 0.35),
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                if (widget.controller.errorMessage != null) ...<Widget>[
                  const SizedBox(height: DriverSpacing.sm),
                  DriverErrorBanner(
                    message: widget.controller.errorMessage!,
                    onDismiss: widget.controller.clearError,
                  ),
                ],

                const SizedBox(height: DriverSpacing.md),

                // Purple Send OTP CTA (exact Stitch D04_1740)
                DriverActionButton(
                  key: const Key('driver_send_otp_btn'),
                  label: 'Send OTP',
                  backgroundColor: DriverColors.primaryContainer,
                  foregroundColor: DriverColors.onPrimary,
                  isLoading: widget.controller.isBusy,
                  loadingLabel: 'Sending OTP...',
                  disabledOpacity: 0.4,
                  onPressed: canSubmit ? _handleSendOtp : null,
                ),
                const SizedBox(height: DriverSpacing.sm),
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 16),
                  child: Text(
                    widget.controller.statusMessage ?? '',
                    textAlign: TextAlign.center,
                    style: DriverTypography.labelSm(
                      color: DriverColors.primaryContainer,
                    ),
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
