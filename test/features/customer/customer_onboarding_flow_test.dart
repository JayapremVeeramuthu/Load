import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:loadlink/core/routing/app_routes.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';
import 'package:loadlink/features/customer/customer_app.dart';
import 'package:loadlink/features/customer/models/customer_auth_models.dart';
import 'package:loadlink/features/customer/presentation/controllers/customer_onboarding_controller.dart';
import 'package:loadlink/features/customer/presentation/pages/u01_customer_splash_page.dart';
import 'package:loadlink/features/customer/presentation/pages/u02_language_selection_page.dart';
import 'package:loadlink/features/customer/presentation/pages/u04_phone_number_entry_page.dart';
import 'package:loadlink/features/customer/presentation/pages/u05_otp_verification_page.dart';
import 'package:loadlink/features/customer/presentation/pages/u06_account_profile_setup_page.dart';

void main() {
  group('Customer U01, U02, U04–U06 Stitch UI & Navigation Flow', () {
    testWidgets('U01 Splash renders branding, SLA metrics and transitions', (
      WidgetTester tester,
    ) async {
      bool advanced = false;
      await tester.pumpWidget(
        MaterialApp(
          home: CustomerSplashPage(
            enableAutoAdvance: false,
            onContinue: () => advanced = true,
          ),
        ),
      );
      await tester.pump();

      expect(find.text('GPS NODE: LIVE'), findsOneWidget);
      expect(find.text('AES-256'), findsOneWidget);
      expect(find.text('EXPRESS LOGISTICS'), findsOneWidget);
      expect(
        find.text('Instant Trucks & Intercity Goods Delivery'),
        findsOneWidget,
      );
      expect(find.text('PICKUP SLA'), findsOneWidget);
      expect(find.text('RELIABILITY'), findsOneWidget);
      expect(find.text('FLEETS ON ROAD'), findsOneWidget);
      expect(find.text('v4.12.0 • Enterprise Edition'), findsOneWidget);

      await tester.tap(find.byType(CustomerSplashPage));
      await tester.pump();
      expect(advanced, isTrue);
    });

    testWidgets('U02 Language Selection toggles languages and localized CTA', (
      WidgetTester tester,
    ) async {
      final controller = CustomerOnboardingController();
      addTearDown(controller.dispose);
      bool continued = false;

      await tester.pumpWidget(
        MaterialApp(
          home: CustomerLanguageSelectionPage(
            controller: controller,
            onContinue: () => continued = true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Choose Language'), findsOneWidget);
      expect(find.text('Listen in English'), findsOneWidget);
      expect(find.text('CONTINUE / આગળ વધો'), findsOneWidget);

      await tester.tap(find.text('हिन्दी'));
      await tester.pumpAndSettle();
      expect(controller.selectedLanguageCode, 'hi');
      expect(find.text('हिंदी में सुनें'), findsOneWidget);
      expect(find.text('आगे बढ़ें / CONTINUE'), findsOneWidget);

      await tester.tap(find.text('आगे बढ़ें / CONTINUE'));
      await tester.pump();
      expect(continued, isTrue);
    });

    testWidgets(
      'U02 Skip navigates directly to U04 and obsolete U03 route is removed',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const CustomerApp(
            initialRoute: AppRoutes.customerLanguage,
            enableSplashAutoAdvance: false,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Choose Language'), findsOneWidget);
        await tester.tap(find.text('Skip'));
        await tester.pumpAndSettle();

        expect(find.text('Phone Number Entry'), findsOneWidget);
        expect(find.text('HAULVA'), findsNothing);
        expect(find.text('ON-DEMAND FLEET DOCKED'), findsNothing);
        expect(find.text('GET STARTED'), findsNothing);

        // Obsolete U03 route falls back to Splash, never rendering U03 UI
        await tester.pumpWidget(
          const CustomerApp(
            key: ValueKey('obsolete_u03_route_app'),
            initialRoute: '/customer/walkthrough',
            enableSplashAutoAdvance: false,
          ),
        );
        await tester.pump();
        expect(find.byType(CustomerSplashPage), findsOneWidget);
        expect(find.text('HAULVA'), findsNothing);
        expect(find.text('GET STARTED'), findsNothing);
      },
    );

    testWidgets('U04 Phone Number Entry validates 10 digits & demo fill', (
      WidgetTester tester,
    ) async {
      final controller = CustomerOnboardingController();
      addTearDown(controller.dispose);
      bool submitted = false;

      await tester.pumpWidget(
        MaterialApp(
          home: CustomerPhoneNumberEntryPage(
            controller: controller,
            onSubmitPhone: () => submitted = true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('0 / 10 digits'), findsOneWidget);
      expect(controller.isPhoneValid, isFalse);

      // Short invalid input keeps submit disabled
      await tester.enterText(
        find.byKey(const Key('customer_phone_input')),
        '98450',
      );
      await tester.pump();
      expect(find.text('5 / 10 digits'), findsOneWidget);
      expect(controller.isPhoneValid, isFalse);

      await tester.ensureVisible(find.text('GET OTP CODE'));
      await tester.tap(find.text('GET OTP CODE'));
      await tester.pump();
      expect(submitted, isFalse);

      // Switch account type
      await tester.ensureVisible(find.text('Personal / Household'));
      await tester.tap(find.text('Personal / Household'));
      await tester.pump();
      expect(controller.accountType, CustomerAccountType.personal);

      // Use Demo Fleet Number populates 10 digits and enables OTP submit
      await tester.ensureVisible(find.text('Use Demo Fleet Number'));
      await tester.tap(find.text('Use Demo Fleet Number'));
      await tester.pump();
      expect(find.text('10 / 10 digits'), findsOneWidget);
      expect(controller.isPhoneValid, isTrue);

      await tester.ensureVisible(find.text('GET OTP CODE'));
      await tester.tap(find.text('GET OTP CODE'));
      await tester.pump(const Duration(milliseconds: 350));
      expect(submitted, isTrue);
    });

    testWidgets('U05 OTP Verification validates 6 digits and supports keypad', (
      WidgetTester tester,
    ) async {
      final controller = CustomerOnboardingController()..fillDemoPhoneNumber();
      addTearDown(controller.dispose);
      bool verified = false;

      await tester.pumpWidget(
        MaterialApp(
          home: CustomerOtpVerificationPage(
            controller: controller,
            enableTimer: false,
            onVerified: () => verified = true,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));

      // Incomplete OTP shows validation message and does not proceed
      await tester.ensureVisible(find.text('VERIFY & CONTINUE'));
      await tester.tap(find.text('VERIFY & CONTINUE'));
      await tester.pump();
      expect(
        find.text('Please enter the 6-digit verification code.'),
        findsOneWidget,
      );
      expect(verified, isFalse);

      // Enter 6 digits via on-screen numeric keypad
      for (final d in ['5', '8', '2', '4', '1', '9']) {
        await tester.ensureVisible(find.text(d).last);
        await tester.tap(find.text(d).last);
        await tester.pump();
      }
      expect(controller.otpDigits, '582419');
      expect(controller.isOtpComplete, isTrue);

      // Backspace removes last digit, re-adding completes again
      await tester.ensureVisible(find.byIcon(Icons.backspace_outlined));
      await tester.tap(find.byIcon(Icons.backspace_outlined));
      await tester.pump();
      expect(controller.otpDigits, '58241');

      await tester.tap(find.text('9').last);
      await tester.pump();
      expect(controller.otpDigits, '582419');

      await tester.ensureVisible(find.text('VERIFY & CONTINUE'));
      await tester.tap(find.text('VERIFY & CONTINUE'));
      await tester.pump();
      expect(verified, isTrue);
    });

    testWidgets(
      'U06 Account Profile Setup validates required fields, GSTIN & shows modal',
      (WidgetTester tester) async {
        final controller = CustomerOnboardingController();
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            home: CustomerAccountProfileSetupPage(controller: controller),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('RS'), findsOneWidget);
        expect(find.text('Registered Business Details'), findsOneWidget);

        // Clear full name -> validation rejects empty name
        await tester.enterText(
          find.byKey(const Key('profile_full_name_input')),
          '',
        );
        await tester.pump();
        expect(find.text('CU'), findsOneWidget);

        await tester.ensureVisible(find.text('COMPLETE SETUP & START BOOKING'));
        await tester.tap(find.text('COMPLETE SETUP & START BOOKING'));
        await tester.pump();
        expect(find.text('Please enter your full legal name.'), findsOneWidget);

        // Restore valid name and test invalid GSTIN
        await tester.enterText(
          find.byKey(const Key('profile_full_name_input')),
          'Rajesh Sharma',
        );
        await tester.enterText(
          find.byKey(const Key('profile_gstin_input')),
          '29ABC',
        );
        await tester.pump();
        await Scrollable.ensureVisible(
          tester.element(find.byKey(const Key('profile_gstin_verify_btn'))),
          alignment: 0.5,
        );
        await tester.pump();
        await tester.tap(find.byKey(const Key('profile_gstin_verify_btn')));
        await tester.pump();
        expect(
          find.text('Enter 15-character valid GSTIN format'),
          findsOneWidget,
        );

        // Restore valid GSTIN and verify
        await tester.enterText(
          find.byKey(const Key('profile_gstin_input')),
          '29ABCDE1234F1Z5',
        );
        await tester.pump();
        await tester.tap(find.byKey(const Key('profile_gstin_verify_btn')));
        await tester.pump();
        expect(find.text('Verified'), findsOneWidget);

        // Switching to Individual hides Registered Business Details
        await tester.ensureVisible(find.text('Individual / Home Shipper'));
        await tester.tap(find.text('Individual / Home Shipper'));
        await tester.pump();
        expect(find.text('Registered Business Details'), findsNothing);

        // Switch back to Business and submit -> shows Account Initialized modal
        await tester.ensureVisible(find.text('Business / MSME / Trader'));
        await tester.tap(find.text('Business / MSME / Trader'));
        await tester.pump();

        await tester.ensureVisible(find.text('COMPLETE SETUP & START BOOKING'));
        await tester.tap(find.text('COMPLETE SETUP & START BOOKING'));
        await tester.pumpAndSettle();
        expect(find.text('Account Initialized!'), findsOneWidget);
        expect(find.text('B2B GST Verified'), findsOneWidget);
      },
    );

    testWidgets(
      'End-to-end CustomerApp navigation U01 -> U02 -> U04 -> U05 -> U06 and back',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const CustomerApp(
            initialRoute: AppRoutes.customerSplash,
            enableSplashAutoAdvance: false,
          ),
        );
        await tester.pump();

        // U01 -> U02
        await tester.tap(find.byType(CustomerSplashPage));
        await tester.pumpAndSettle();
        expect(find.text('Choose Language'), findsOneWidget);

        // U02 -> U04 (direct, U03 removed)
        await tester.tap(find.text('CONTINUE / આગળ વધો'));
        await tester.pumpAndSettle();
        expect(find.text('Phone Number Entry'), findsOneWidget);
        expect(find.text('HAULVA'), findsNothing);

        // U04 -> U05
        await tester.ensureVisible(find.text('Use Demo Fleet Number'));
        await tester.tap(find.text('Use Demo Fleet Number'));
        await tester.pump();
        await tester.ensureVisible(find.text('GET OTP CODE'));
        await tester.tap(find.text('GET OTP CODE'));
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text('Otp Verification'), findsOneWidget);

        // U05 -> U06
        for (final d in ['5', '8', '2', '4', '1', '9']) {
          await tester.ensureVisible(find.text(d).last);
          await tester.tap(find.text(d).last);
          await tester.pump();
        }
        await tester.ensureVisible(find.text('VERIFY & CONTINUE'));
        await tester.tap(find.text('VERIFY & CONTINUE'));
        await tester.pump(const Duration(milliseconds: 400));
        await tester.pumpAndSettle();
        expect(find.text('Account Profile Setup'), findsOneWidget);

        // Back navigation: U06 -> U05 -> U04 -> U02
        await tester.tap(
          find.descendant(
            of: find.byType(CustomerAccountProfileSetupPage),
            matching: find.byIcon(Icons.arrow_back_rounded),
          ),
        );
        for (int i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 60));
        }
        expect(find.text('Otp Verification'), findsOneWidget);

        await tester.tap(
          find.descendant(
            of: find.byType(CustomerOtpVerificationPage),
            matching: find.byIcon(Icons.arrow_back_rounded),
          ),
        );
        for (int i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 60));
        }
        await tester.pumpAndSettle();
        expect(find.text('Phone Number Entry'), findsOneWidget);

        await tester.tap(
          find.descendant(
            of: find.byType(CustomerPhoneNumberEntryPage),
            matching: find.byIcon(Icons.arrow_back_rounded),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Choose Language'), findsOneWidget);
      },
    );

    testWidgets(
      'No overflow on compact 360x640 and standard 412x915 viewports',
      (WidgetTester tester) async {
        for (final size in const [Size(360, 640), Size(412, 915)]) {
          await tester.binding.setSurfaceSize(size);
          final controller = CustomerOnboardingController();
          addTearDown(controller.dispose);

          for (final widget in [
            CustomerSplashPage(enableAutoAdvance: false),
            CustomerLanguageSelectionPage(controller: controller),
            CustomerPhoneNumberEntryPage(controller: controller),
            CustomerOtpVerificationPage(
              controller: controller,
              enableTimer: false,
            ),
            CustomerAccountProfileSetupPage(controller: controller),
          ]) {
            await tester.pumpWidget(MaterialApp(home: widget));
            await tester.pump();
            expect(
              tester.takeException(),
              isNull,
              reason: 'Overflow on ${widget.runtimeType} at $size',
            );
          }
        }
        await tester.binding.setSurfaceSize(null);
      },
    );

    testWidgets('Render visual QA screenshots when RENDER_QA_OUT is set', (
      WidgetTester tester,
    ) async {
      final outPath = Platform.environment['RENDER_QA_OUT'];
      if (outPath == null || outPath.isEmpty) return;

      final outDir = Directory(outPath)..createSync(recursive: true);
      final boundaryKey = GlobalKey();

      Future<void> capture(
        String filename,
        Widget child,
        Size logicalSize,
      ) async {
        tester.view.devicePixelRatio = 2.0;
        await tester.binding.setSurfaceSize(logicalSize);
        await tester.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              useMaterial3: true,
              scaffoldBackgroundColor: CustomerColors.surface,
            ),
            home: RepaintBoundary(key: boundaryKey, child: child),
          ),
        );
        await tester.pump(const Duration(milliseconds: 350));

        final boundary =
            boundaryKey.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final bytes = await tester.runAsync(() async {
          final image = await boundary.toImage(pixelRatio: 2.0);
          final byteData = await image.toByteData(
            format: ui.ImageByteFormat.png,
          );
          image.dispose();
          return byteData!.buffer.asUint8List();
        });
        File('${outDir.path}/$filename').writeAsBytesSync(bytes!);
      }

      final ctrlU02 = CustomerOnboardingController();
      final ctrlU04 = CustomerOnboardingController();
      final ctrlU05 = CustomerOnboardingController(initialOtpDigits: '582');
      final ctrlU06 = CustomerOnboardingController();
      addTearDown(() {
        ctrlU02.dispose();
        ctrlU04.dispose();
        ctrlU05.dispose();
        ctrlU06.dispose();
        tester.view.resetDevicePixelRatio();
      });

      await capture(
        'u01_rendered.png',
        const CustomerSplashPage(enableAutoAdvance: false),
        const Size(390, 884),
      );
      await capture(
        'u02_rendered.png',
        CustomerLanguageSelectionPage(controller: ctrlU02),
        const Size(390, 990),
      );
      await capture(
        'u04_rendered.png',
        CustomerPhoneNumberEntryPage(controller: ctrlU04),
        const Size(390, 1144),
      );
      await capture(
        'u05_rendered.png',
        CustomerOtpVerificationPage(controller: ctrlU05, enableTimer: false),
        const Size(390, 1008),
      );
      await capture(
        'u06_rendered.png',
        CustomerAccountProfileSetupPage(controller: ctrlU06),
        const Size(390, 1878),
      );

      await tester.binding.setSurfaceSize(null);
    });
  });
}
