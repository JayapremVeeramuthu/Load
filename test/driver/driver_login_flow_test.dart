import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:loadlink/features/driver/driver.dart';

void main() {
  Future<void> pumpAtViewport(
    WidgetTester tester, {
    required Widget child,
    Size size = const Size(320, 568),
    double textScale = 1.4,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(
          size: size,
          textScaler: TextScaler.linear(textScale),
        ),
        child: MaterialApp(
          theme: DriverTheme.light,
          home: child,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  group('Driver D01-D05 UI & Overflow Checks (320px narrow + 1.4x text)', () {
    testWidgets('D01 Splash renders without overflow', (tester) async {
      await pumpAtViewport(
        tester,
        child: const D01DriverSplashScreen(autoAdvance: false),
      );
      expect(find.text('FreightGo Driver'), findsOneWidget);
      expect(find.text('100%'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('D02 Language Select renders and selects language',
        (tester) async {
      String? savedLang;
      final controller = DriverAuthController(
        hooks: DriverAuthHooks(
          onLanguageChanged: (code) async {
            savedLang = code;
            return const DriverActionResult.ok();
          },
        ),
      );
      addTearDown(controller.dispose);

      var continued = false;
      await pumpAtViewport(
        tester,
        child: D02LanguageSelectScreen(
          controller: controller,
          onContinue: () => continued = true,
        ),
      );

      expect(find.text('Choose your language'), findsOneWidget);
      await tester.tap(find.text('हिन्दी'));
      await tester.pump();
      expect(controller.selectedLanguageCode, 'hi');

      await tester.ensureVisible(find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(savedLang, 'hi');
      expect(continued, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets('D03 Walkthrough steps through slides without overflow',
        (tester) async {
      var finished = false;
      await pumpAtViewport(
        tester,
        child: D03WalkthroughScreen(onFinished: () => finished = true),
      );

      expect(find.text('Earn per trip, on your schedule'), findsOneWidget);
      await tester.ensureVisible(find.text('Next'));
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      expect(find.text('Smart routes built for cargo'), findsOneWidget);
      await tester.ensureVisible(find.text('Next'));
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      expect(find.text('Get Started'), findsOneWidget);
      await tester.ensureVisible(find.text('Get Started'));
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      expect(finished, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets('D04 Phone Number validates input, terms, and sends OTP',
        (tester) async {
      String? sentPhone;
      final controller = DriverAuthController(
        hooks: DriverAuthHooks(
          onSendOtp: (code, phone) async {
            sentPhone = '$code$phone';
            return const DriverActionResult.ok();
          },
        ),
      );
      addTearDown(controller.dispose);

      var navigated = false;
      await pumpAtViewport(
        tester,
        child: D04PhoneNumberScreen(
          controller: controller,
          onOtpSent: () => navigated = true,
        ),
      );

      await tester.enterText(
        find.byKey(const Key('driver_phone_input')),
        '9876543210',
      );
      await tester.pump();
      expect(find.text('10 / 10'), findsOneWidget);

      await tester.ensureVisible(
        find.byKey(const Key('driver_terms_checkbox')),
      );
      await tester.tap(find.byKey(const Key('driver_terms_checkbox')));
      await tester.pump();

      await tester.ensureVisible(find.byKey(const Key('driver_send_otp_btn')));
      await tester.tap(find.byKey(const Key('driver_send_otp_btn')));
      await tester.pumpAndSettle();

      expect(sentPhone, '+919876543210');
      expect(navigated, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets('D05 OTP Verify enters 6 digits and verifies without overflow',
        (tester) async {
      String? verifiedOtp;
      final controller = DriverAuthController(
        hooks: DriverAuthHooks(
          onVerifyOtp: (code, phone, otp) async {
            verifiedOtp = otp;
            return const DriverActionResult.ok();
          },
        ),
      )..setPhoneNumber('9876543210');
      addTearDown(controller.dispose);

      var verified = false;
      await pumpAtViewport(
        tester,
        child: D05OtpVerifyScreen(
          controller: controller,
          onVerified: () => verified = true,
        ),
      );

      for (int i = 0; i < 6; i++) {
        await tester.enterText(
          find.byKey(Key('driver_otp_box_$i')),
          '${i + 1}',
        );
      }
      await tester.pump();

      await tester.ensureVisible(find.byKey(const Key('driver_verify_otp_btn')));
      await tester.tap(find.byKey(const Key('driver_verify_otp_btn')));
      await tester.pumpAndSettle();

      expect(verifiedOtp, '123456');
      expect(verified, isTrue);
      expect(tester.takeException(), isNull);
    });
  });
}
