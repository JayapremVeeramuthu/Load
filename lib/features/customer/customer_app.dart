import 'package:flutter/material.dart';
import 'package:loadlink/core/routing/app_routes.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';
import 'package:loadlink/features/customer/presentation/controllers/customer_onboarding_controller.dart';
import 'package:loadlink/features/customer/presentation/pages/u01_customer_splash_page.dart';
import 'package:loadlink/features/customer/presentation/pages/u02_language_selection_page.dart';
import 'package:loadlink/features/customer/presentation/pages/u04_phone_number_entry_page.dart';
import 'package:loadlink/features/customer/presentation/pages/u05_otp_verification_page.dart';
import 'package:loadlink/features/customer/presentation/pages/u06_account_profile_setup_page.dart';

/// Standalone Customer App shell for isolated Customer module execution.
/// Run independently via: `flutter run -t lib/main_customer.dart`
class CustomerApp extends StatefulWidget {
  const CustomerApp({
    super.key,
    this.initialRoute = AppRoutes.customerSplash,
    this.enableSplashAutoAdvance = true,
  });

  final String initialRoute;
  final bool enableSplashAutoAdvance;

  @override
  State<CustomerApp> createState() => _CustomerAppState();
}

class _CustomerAppState extends State<CustomerApp> {
  late final CustomerOnboardingController _onboardingController;

  @override
  void initState() {
    super.initState();
    _onboardingController = CustomerOnboardingController();
  }

  @override
  void dispose() {
    _onboardingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LoadLink Customer',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: CustomerColors.surface,
        colorScheme: ColorScheme.fromSeed(
          seedColor: CustomerColors.primary,
          primary: CustomerColors.primary,
          secondary: CustomerColors.secondaryContainer,
          tertiary: CustomerColors.tertiaryContainer,
          surface: CustomerColors.surface,
        ),
      ),
      initialRoute: widget.initialRoute,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.customerLanguage:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => CustomerLanguageSelectionPage(
                controller: _onboardingController,
              ),
            );
          case AppRoutes.customerLogin:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => CustomerPhoneNumberEntryPage(
                controller: _onboardingController,
              ),
            );
          case AppRoutes.customerOtpVerify:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => CustomerOtpVerificationPage(
                controller: _onboardingController,
              ),
            );
          case AppRoutes.customerProfileSetup:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => CustomerAccountProfileSetupPage(
                controller: _onboardingController,
              ),
            );
          case AppRoutes.customerSplash:
          default:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => CustomerSplashPage(
                enableAutoAdvance: widget.enableSplashAutoAdvance,
              ),
            );
        }
      },
    );
  }
}
