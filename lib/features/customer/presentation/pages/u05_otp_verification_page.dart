import 'package:flutter/material.dart';
import 'package:loadlink/core/routing/app_routes.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';
import 'package:loadlink/features/customer/constants/customer_strings.dart';
import 'package:loadlink/features/customer/constants/customer_typography.dart';
import 'package:loadlink/features/customer/presentation/controllers/customer_onboarding_controller.dart';
import 'package:loadlink/features/customer/presentation/widgets/customer_numeric_keypad.dart';
import 'package:loadlink/features/customer/presentation/widgets/customer_primary_button.dart';
import 'package:loadlink/features/customer/presentation/widgets/customer_stack_header.dart';

/// U05 - OTP Verification (Stitch ID: 6f9a84eb0cfd42b6976d532594c8a7ea).
class CustomerOtpVerificationPage extends StatefulWidget {
  const CustomerOtpVerificationPage({
    super.key,
    required this.controller,
    this.enableTimer = true,
    this.onVerified,
  });

  final CustomerOnboardingController controller;
  final bool enableTimer;
  final VoidCallback? onVerified;

  @override
  State<CustomerOtpVerificationPage> createState() =>
      _CustomerOtpVerificationPageState();
}

class _CustomerOtpVerificationPageState
    extends State<CustomerOtpVerificationPage> {
  @override
  void initState() {
    super.initState();
    if (widget.enableTimer) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.controller.startOtpCountdown(seconds: 24);
        }
      });
    }
  }

  @override
  void dispose() {
    widget.controller.stopOtpCountdown();
    super.dispose();
  }

  void _handleVerify() {
    if (!widget.controller.isOtpComplete) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Please enter the 6-digit verification code.'),
          ),
        );
      return;
    }

    if (widget.onVerified != null) {
      widget.onVerified!();
      return;
    }
    Navigator.of(context).pushNamed(AppRoutes.customerProfileSetup);
  }

  void _handleChangeNumber() {
    Navigator.of(context).maybePop();
  }

  void _showChannelFeedback(String channel) {
    if (widget.enableTimer) {
      widget.controller.startOtpCountdown(seconds: 24);
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Demo: Verification code dispatched via $channel to ${widget.controller.displayPhoneWithDialCode}',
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
              const CustomerStackHeader(title: CustomerStrings.otpTitle),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildTopContextRow(),
                      const SizedBox(height: 16),
                      _buildHeadingSection(ctrl),
                      const SizedBox(height: 20),
                      _buildAutoReadBanner(),
                      const SizedBox(height: 20),
                      _buildOtpBoxes(ctrl.otpDigits),
                      const SizedBox(height: 20),
                      _buildResendAndChannelsCard(ctrl),
                      const SizedBox(height: 20),
                      CustomerPrimaryButton(
                        label: CustomerStrings.verifyAndContinue,
                        backgroundColor: CustomerColors.primary,
                        onPressed: _handleVerify,
                      ),
                      const SizedBox(height: 20),
                      CustomerNumericKeypad(
                        onDigitTap: ctrl.appendOtpDigit,
                        onBackspaceTap: ctrl.backspaceOtpDigit,
                        onBiometricTap: () => ctrl.setOtpDigits('582419'),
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

  Widget _buildTopContextRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: CustomerColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: CustomerColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    CustomerStrings.highSecurityGate,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CustomerTypography.labelSm(
                      color: CustomerColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: _handleChangeNumber,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  CustomerStrings.changeNumber,
                  style: CustomerTypography.labelMd(
                    color: CustomerColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.edit_note_rounded,
                  size: 18,
                  color: CustomerColors.primary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeadingSection(CustomerOnboardingController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: CustomerColors.primaryFixed,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 4,
              ),
            ],
          ),
          child: const Icon(
            Icons.mark_email_read_outlined,
            size: 26,
            color: CustomerColors.primary,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          CustomerStrings.verifyYourMobile,
          style: CustomerTypography.displayLgMobile(
            color: CustomerColors.onSurface,
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              CustomerStrings.enterSixDigitCode,
              style: CustomerTypography.bodyMd(color: CustomerColors.textMuted),
            ),
            InkWell(
              onTap: _handleChangeNumber,
              borderRadius: BorderRadius.circular(6),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: CustomerColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      ctrl.displayPhoneWithDialCode,
                      style: CustomerTypography.labelMd(
                        color: CustomerColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.edit_outlined,
                      size: 16,
                      color: CustomerColors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAutoReadBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CustomerColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: CustomerColors.surfacePanel,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 4,
                ),
              ],
            ),
            alignment: Alignment.center,
            child: const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: CustomerColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  CustomerStrings.detectingOtp,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CustomerTypography.labelSm(
                    color: CustomerColors.onSurface,
                  ),
                ),
                Text(
                  CustomerStrings.listeningToken,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CustomerTypography.bodySm(
                    color: CustomerColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.sensors_rounded,
            size: 20,
            color: CustomerColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildOtpBoxes(String otpDigits) {
    final int activeIndex = otpDigits.length;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(6, (index) {
        final bool hasDigit = index < otpDigits.length;
        final bool isActive = index == activeIndex;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : 4,
              right: index == 5 ? 0 : 4,
            ),
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                color: hasDigit
                    ? CustomerColors.surfacePanel
                    : isActive
                    ? CustomerColors.primaryFixed
                    : CustomerColors.surfaceContainerHigh.withValues(
                        alpha: 0.65,
                      ),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: isActive ? 0.08 : 0.04,
                    ),
                    blurRadius: isActive ? 8 : 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: hasDigit
                  ? Text(
                      otpDigits[index],
                      style: CustomerTypography.headlineMd(
                        color: CustomerColors.textPrimary,
                      ),
                    )
                  : isActive
                  ? Container(
                      width: 2,
                      height: 24,
                      decoration: BoxDecoration(
                        color: CustomerColors.primary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    )
                  : Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: CustomerColors.outlineVariant,
                        shape: BoxShape.circle,
                      ),
                    ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildResendAndChannelsCard(CustomerOnboardingController ctrl) {
    final bool canResend = ctrl.resendSeconds == 0;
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
                child: Row(
                  children: [
                    const Icon(
                      Icons.timer_outlined,
                      size: 18,
                      color: CustomerColors.textMuted,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Resend OTP in',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: CustomerTypography.bodySm(
                          color: CustomerColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: canResend ? () => _showChannelFeedback('SMS') : null,
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: CustomerColors.primaryFixed,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    canResend ? 'Resend Now' : ctrl.formattedResendTimer,
                    style: CustomerTypography.labelSm(
                      color: CustomerColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _ChannelTile(
            icon: Icons.chat_bubble_outline_rounded,
            iconBg: CustomerColors.tertiaryFixed,
            iconColor: CustomerColors.onTertiaryFixed,
            label: 'Get OTP via WhatsApp',
            onTap: () => _showChannelFeedback('WhatsApp'),
          ),
          const SizedBox(height: 8),
          _ChannelTile(
            icon: Icons.call_outlined,
            iconBg: CustomerColors.surfaceContainerHigh,
            iconColor: CustomerColors.primary,
            label: 'Call me with verification code',
            onTap: () => _showChannelFeedback('Voice Call'),
          ),
        ],
      ),
    );
  }
}

class _ChannelTile extends StatelessWidget {
  const _ChannelTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: CustomerColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          height: 44,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: iconBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 14, color: iconColor),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CustomerTypography.labelMd(
                      color: CustomerColors.onSurface,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: CustomerColors.textMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
