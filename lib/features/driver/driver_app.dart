import 'package:flutter/material.dart';

import 'screens/d01_driver_splash_screen.dart';
import 'screens/d02_language_select_screen.dart';
import 'screens/d03_walkthrough_screen.dart';
import 'screens/d04_phone_number_screen.dart';
import 'screens/d05_otp_verify_screen.dart';
import 'services/driver_auth_service.dart';
import 'theme/driver_theme.dart';
import 'widgets/driver_components.dart';

/// Named route constants for the Driver Login & Verification flow (D01-D05).
class DriverRoutes {
  DriverRoutes._();

  static const String splash = '/driver/splash';
  static const String language = '/driver/language';
  static const String walkthrough = '/driver/walkthrough';
  static const String login = '/driver/login';
  static const String verifyOtp = '/driver/verify-otp';
}

/// Standalone Driver App shell covering D01 through D05.
///
/// Pure frontend with pluggable [DriverAuthHooks] for easy backend wiring:
/// ```dart
/// DriverApp(
///   hooks: DriverAuthHooks(
///     onSendOtp: (code, phone) async => ...,
///     onVerifyOtp: (code, phone, otp) async => ...,
///   ),
///   onAuthenticated: (controller) {
///     // Navigate to Driver Home / Onboarding
///   },
/// )
/// ```
class DriverApp extends StatefulWidget {
  const DriverApp({
    super.key,
    this.hooks,
    this.controller,
    this.initialRoute = DriverRoutes.splash,
    this.onAuthenticated,
    this.splashAutoAdvance = true,
  });

  final DriverAuthHooks? hooks;
  final DriverAuthController? controller;
  final String initialRoute;
  final void Function(DriverAuthController controller)? onAuthenticated;
  final bool splashAutoAdvance;

  @override
  State<DriverApp> createState() => _DriverAppState();
}

class _DriverAppState extends State<DriverApp> {
  late final DriverAuthController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller =
        widget.controller ?? DriverAuthController(hooks: widget.hooks);
  }

  @override
  void didUpdateWidget(covariant DriverApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.hooks != null && widget.hooks != oldWidget.hooks) {
      _controller.attachHooks(widget.hooks!);
    }
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case DriverRoutes.language:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => D02LanguageSelectScreen(
            controller: _controller,
            onContinue: () => Navigator.of(context).pushReplacementNamed(
              DriverRoutes.walkthrough,
            ),
          ),
        );
      case DriverRoutes.walkthrough:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => D03WalkthroughScreen(
            onSkip: () => Navigator.of(context).pushReplacementNamed(
              DriverRoutes.login,
            ),
            onFinished: () => Navigator.of(context).pushReplacementNamed(
              DriverRoutes.login,
            ),
          ),
        );
      case DriverRoutes.login:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => D04PhoneNumberScreen(
            controller: _controller,
            onOtpSent: () => Navigator.of(context).pushNamed(
              DriverRoutes.verifyOtp,
            ),
          ),
        );
      case DriverRoutes.verifyOtp:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => D05OtpVerifyScreen(
            controller: _controller,
            onBack: () => Navigator.of(context).maybePop(),
            onEditNumber: () => Navigator.of(context).maybePop(),
            onVerified: () {
              if (widget.onAuthenticated != null) {
                widget.onAuthenticated!(_controller);
                return;
              }
              Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => _DriverLoginSuccessView(
                    controller: _controller,
                    onSignOut: () {
                      _controller.resetVerification();
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        DriverRoutes.login,
                        (_) => false,
                      );
                    },
                  ),
                ),
              );
            },
          ),
        );
      case DriverRoutes.splash:
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => D01DriverSplashScreen(
            autoAdvance: widget.splashAutoAdvance,
            onCompleted: () => Navigator.of(context).pushReplacementNamed(
              DriverRoutes.language,
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FreightGo Driver',
      debugShowCheckedModeBanner: false,
      theme: DriverTheme.light,
      initialRoute: widget.initialRoute,
      onGenerateRoute: _onGenerateRoute,
    );
  }
}

class _DriverLoginSuccessView extends StatelessWidget {
  const _DriverLoginSuccessView({
    required this.controller,
    required this.onSignOut,
  });

  final DriverAuthController controller;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return DriverResponsiveScrollScaffold(
      builder: (context, _) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(DriverSpacing.lg),
              decoration: BoxDecoration(
                color: DriverColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(DriverSpacing.radiusXl),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: DriverColors.primary.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: <Widget>[
                  Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(
                      color: DriverColors.tertiaryFixed,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.verified_rounded,
                      size: 34,
                      color: DriverColors.onTertiaryFixed,
                    ),
                  ),
                  const SizedBox(height: DriverSpacing.md),
                  Text(
                    'Driver Verified',
                    textAlign: TextAlign.center,
                    style: DriverTypography.headlineLg,
                  ),
                  const SizedBox(height: DriverSpacing.xs),
                  Text(
                    'Signed in as ${controller.formattedPhoneDisplay} '
                    '(${controller.selectedLanguageCode.toUpperCase()})',
                    textAlign: TextAlign.center,
                    style: DriverTypography.bodyMd,
                  ),
                  const SizedBox(height: DriverSpacing.lg),
                  DriverPrimaryButton(
                    label: 'Back to Login',
                    trailingIcon: Icons.logout_rounded,
                    onPressed: onSignOut,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
