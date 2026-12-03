import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../controllers/driver_auth_controller.dart';
import '../fixtures/driver_auth_fixtures.dart';
import '../widgets/driver_components.dart';
import '../widgets/driver_theme.dart';

/// D05 - OTP Verify Screen (Stitch ID: 61f0bc89bef1453bb729525d3d784996).
class D05OtpVerifyScreen extends StatefulWidget {
  const D05OtpVerifyScreen({
    super.key,
    required this.controller,
    this.onBack,
    this.onEditNumber,
    this.onVerified,
  });

  final DriverAuthController controller;
  final VoidCallback? onBack;
  final VoidCallback? onEditNumber;
  final VoidCallback? onVerified;

  @override
  State<D05OtpVerifyScreen> createState() => _D05OtpVerifyScreenState();
}

class _D05OtpVerifyScreenState extends State<D05OtpVerifyScreen> {
  static const int _otpLength = 6;

  late final List<TextEditingController> _digitControllers;
  late final List<FocusNode> _focusNodes;
  Timer? _countdownTimer;
  int _secondsRemaining = DriverAuthFixtures.defaultResendSeconds;
  bool _verifiedBadge = false;

  @override
  void initState() {
    super.initState();
    _digitControllers = List<TextEditingController>.generate(
      _otpLength,
      (_) => TextEditingController(),
    );
    _focusNodes = List<FocusNode>.generate(
      _otpLength,
      (index) =>
          FocusNode(onKeyEvent: (_, event) => _handleKeyEvent(index, event)),
    );
    _startTimer(DriverAuthFixtures.defaultResendSeconds);
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    for (final c in _digitControllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _startTimer(int initialSeconds) {
    _countdownTimer?.cancel();
    setState(() => _secondsRemaining = initialSeconds);
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() => _secondsRemaining = 0);
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  KeyEventResult _handleKeyEvent(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        _digitControllers[index].text.isEmpty &&
        index > 0) {
      _focusNodes[index - 1].requestFocus();
      _digitControllers[index - 1].clear();
      setState(() {});
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _onDigitChanged(int index, String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.length > 2) {
      for (int i = 0; i < _otpLength; i++) {
        _digitControllers[i].text = i < digits.length ? digits[i] : '';
      }
      final nextIndex = digits.length >= _otpLength
          ? _otpLength - 1
          : digits.length;
      _focusNodes[nextIndex].requestFocus();
      widget.controller.clearError();
      setState(() {});
      return;
    }

    final singleDigit = digits.isEmpty
        ? ''
        : digits.substring(digits.length - 1);
    _digitControllers[index].text = singleDigit;
    _digitControllers[index].selection = TextSelection.collapsed(
      offset: singleDigit.length,
    );

    if (singleDigit.isNotEmpty && index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    }
    widget.controller.clearError();
    setState(() {});
  }

  String get _currentOtp => _digitControllers.map((c) => c.text.trim()).join();

  String get _formattedCountdown {
    final secs = _secondsRemaining.clamp(0, 59);
    final padded = secs < 10 ? '0$secs' : '$secs';
    return '00:$padded';
  }

  Future<void> _handleResend() async {
    final ok = await widget.controller.resendOtp();
    if (!mounted) return;
    if (ok) _startTimer(DriverAuthFixtures.defaultResendSeconds);
  }

  Future<void> _handleVerify() async {
    FocusScope.of(context).unfocus();
    final ok = await widget.controller.verifyOtp(_currentOtp);
    if (!mounted) return;
    if (ok) {
      setState(() => _verifiedBadge = true);
      widget.onVerified?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final phoneText = widget.controller.phoneNumber.isEmpty
            ? '+91 98765 43210'
            : widget.controller.formattedPhoneDisplay;

        return DriverResponsiveScrollScaffold(
          backgroundColor: DriverColors.surface,
          padding: const EdgeInsets.fromLTRB(
            DriverSpacing.md,
            DriverSpacing.sm,
            DriverSpacing.md,
            DriverSpacing.lg,
          ),
          builder: (context, _) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // Top Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: DriverSpacing.xs,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Material(
                            color: DriverColors.surfaceContainerLowest,
                            borderRadius: BorderRadius.circular(
                              DriverSpacing.radiusCard,
                            ),
                            elevation: 1,
                            shadowColor: DriverColors.onSurface.withValues(
                              alpha: 0.06,
                            ),
                            child: InkWell(
                              key: const Key('driver_otp_back_btn'),
                              onTap:
                                  widget.onBack ??
                                  () => Navigator.of(context).maybePop(),
                              borderRadius: BorderRadius.circular(
                                DriverSpacing.radiusCard,
                              ),
                              child: const SizedBox(
                                width: 48,
                                height: 48,
                                child: Icon(
                                  Icons.arrow_back_rounded,
                                  color: DriverColors.primary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: DriverSpacing.sm),
                          const Flexible(
                            child: DriverStatusPill(
                              label: 'Driver Portal',
                              dotColor: DriverColors.emerald,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: DriverSpacing.md),

                    // Secure Login Header Card (exact Stitch D05_61f0)
                    Container(
                      padding: const EdgeInsets.all(DriverSpacing.lg),
                      decoration: BoxDecoration(
                        color: DriverColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(
                          DriverSpacing.radiusCard,
                        ),
                        border: Border.all(color: DriverColors.borderSubtle),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: DriverColors.onSurface.withValues(
                              alpha: 0.04,
                            ),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: DriverColors.primaryContainer,
                                  borderRadius: BorderRadius.circular(
                                    DriverSpacing.radiusCard,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.verified_user_rounded,
                                  size: 24,
                                  color: DriverColors.onPrimary,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      'SECURE LOGIN',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: DriverTypography.labelSm(
                                        color: DriverColors.primaryContainer,
                                      ).copyWith(letterSpacing: 0.8),
                                    ),
                                    Text(
                                      'Verify your number',
                                      style: DriverTypography.headlineLg(),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: DriverSpacing.md),
                          Text.rich(
                            TextSpan(
                              text: 'Enter 6-digit OTP sent to ',
                              style: DriverTypography.bodyMd(),
                              children: <InlineSpan>[
                                TextSpan(
                                  text: phoneText,
                                  style: DriverTypography.labelLg().copyWith(
                                    fontFeatures:
                                        DriverTypography.tabularFigures,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: DriverSpacing.xs),
                          InkWell(
                            key: const Key('driver_edit_number_btn'),
                            onTap:
                                widget.onEditNumber ??
                                widget.onBack ??
                                () => Navigator.of(context).maybePop(),
                            borderRadius: BorderRadius.circular(
                              DriverSpacing.radiusXl,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 6,
                                horizontal: 2,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  const Icon(
                                    Icons.edit_rounded,
                                    size: 16,
                                    color: DriverColors.primaryContainer,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      'Edit number',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: DriverTypography.labelMd(
                                        color: DriverColors.primaryContainer,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: DriverSpacing.lg),

                    // 6-Digit OTP Card
                    Container(
                      padding: const EdgeInsets.all(DriverSpacing.lg),
                      decoration: BoxDecoration(
                        color: DriverColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(
                          DriverSpacing.radiusCard,
                        ),
                        border: Border.all(color: DriverColors.borderSubtle),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: DriverColors.onSurface.withValues(
                              alpha: 0.04,
                            ),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'One-Time Password',
                            style: DriverTypography.labelMd(),
                          ),
                          const SizedBox(height: DriverSpacing.md),
                          Row(
                            children: List<Widget>.generate(_otpLength, (
                              index,
                            ) {
                              final isLast = index == _otpLength - 1;
                              return Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    right: isLast ? 0 : 8,
                                  ),
                                  child: _OtpDigitBox(
                                    key: Key('driver_otp_box_$index'),
                                    controller: _digitControllers[index],
                                    focusNode: _focusNodes[index],
                                    onChanged: (value) =>
                                        _onDigitChanged(index, value),
                                  ),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: DriverSpacing.lg),
                          Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: DriverSpacing.sm,
                            runSpacing: DriverSpacing.sm,
                            children: <Widget>[
                              if (_secondsRemaining > 0)
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    const Icon(
                                      Icons.schedule_rounded,
                                      size: 18,
                                      color: DriverColors.primaryContainer,
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text.rich(
                                        TextSpan(
                                          text: 'Resend OTP in ',
                                          style: DriverTypography.labelMd(),
                                          children: <InlineSpan>[
                                            TextSpan(
                                              text: _formattedCountdown,
                                              style:
                                                  DriverTypography.labelMd(
                                                    color:
                                                        DriverColors.onSurface,
                                                  ).copyWith(
                                                    fontFeatures:
                                                        DriverTypography
                                                            .tabularFigures,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              else
                                Material(
                                  color: DriverColors.primaryFixed,
                                  borderRadius: BorderRadius.circular(
                                    DriverSpacing.radiusXl,
                                  ),
                                  child: InkWell(
                                    key: const Key('driver_resend_otp_btn'),
                                    onTap: widget.controller.isBusy
                                        ? null
                                        : _handleResend,
                                    borderRadius: BorderRadius.circular(
                                      DriverSpacing.radiusXl,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: <Widget>[
                                          const Icon(
                                            Icons.refresh_rounded,
                                            size: 16,
                                            color: DriverColors.primary,
                                          ),
                                          const SizedBox(width: 6),
                                          Flexible(
                                            child: Text(
                                              'Resend OTP',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: DriverTypography.labelMd(
                                                color: DriverColors.primary,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: DriverSpacing.lg),

                    // SMS Banner
                    Container(
                      padding: const EdgeInsets.all(DriverSpacing.md),
                      decoration: BoxDecoration(
                        color: DriverColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(
                          DriverSpacing.radiusCard,
                        ),
                        border: Border.all(color: DriverColors.borderSubtle),
                      ),
                      child: Row(
                        children: <Widget>[
                          const Icon(
                            Icons.sms_outlined,
                            size: 20,
                            color: DriverColors.primaryContainer,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Auto-reading SMS for faster cab dispatch. Keep this screen open.',
                              style: DriverTypography.bodyMd(),
                            ),
                          ),
                        ],
                      ),
                    ),

                    if (widget.controller.errorMessage != null) ...<Widget>[
                      const SizedBox(height: DriverSpacing.md),
                      DriverErrorBanner(
                        message: widget.controller.errorMessage!,
                        onDismiss: widget.controller.clearError,
                      ),
                    ],
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: DriverSpacing.xl),
                  child: DriverActionButton(
                    key: const Key('driver_verify_otp_btn'),
                    label: _verifiedBadge ? 'Verified' : 'Verify & Continue',
                    backgroundColor: DriverColors.primaryContainer,
                    foregroundColor: DriverColors.onPrimary,
                    trailingIcon: _verifiedBadge
                        ? Icons.check_circle_rounded
                        : Icons.arrow_forward_rounded,
                    isLoading: widget.controller.isBusy,
                    loadingLabel: 'Verifying...',
                    onPressed: _handleVerify,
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

class _OtpDigitBox extends StatefulWidget {
  const _OtpDigitBox({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  @override
  State<_OtpDigitBox> createState() => _OtpDigitBoxState();
}

class _OtpDigitBoxState extends State<_OtpDigitBox> {
  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChange);
    super.dispose();
  }

  void _onFocusChange() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final hasFocus = widget.focusNode.hasFocus;

    return ConstrainedBox(
      constraints: const BoxConstraints(
        minHeight: DriverSpacing.minTouchHeight,
      ),
      child: TextField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly,
        ],
        onChanged: widget.onChanged,
        style: DriverTypography.headlineMd(
          color: DriverColors.onSurface,
        ).copyWith(fontFeatures: DriverTypography.tabularFigures),
        decoration: InputDecoration(
          filled: true,
          fillColor: hasFocus
              ? DriverColors.surfaceContainerLowest
              : DriverColors.surfaceContainerLow,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(DriverSpacing.radiusXl),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(DriverSpacing.radiusXl),
            borderSide: const BorderSide(
              color: DriverColors.primaryContainer,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
