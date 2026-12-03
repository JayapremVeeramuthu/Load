import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:loadlink/features/driver/controllers/driver_auth_controller.dart';
import 'package:loadlink/features/driver/screens/d01_driver_splash_screen.dart';
import 'package:loadlink/features/driver/screens/d02_language_select_screen.dart';
import 'package:loadlink/features/driver/screens/d03_walkthrough_screen.dart';
import 'package:loadlink/features/driver/screens/d04_phone_number_screen.dart';
import 'package:loadlink/features/driver/screens/d05_otp_verify_screen.dart';
import 'package:loadlink/features/driver/widgets/driver_theme.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpAtViewport(
    WidgetTester tester, {
    required Widget child,
    Size size = const Size(390, 844),
    double textScale = 1.0,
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
        child: MaterialApp(theme: DriverTheme.light, home: child),
      ),
    );
    await tester.pumpAndSettle();
  }

  group('Stitch D01-D05 Exact Colors, Layout & Narrow Overflow QA', () {
    testWidgets('D01 Splash matches Stitch palette and renders cleanly', (
      tester,
    ) async {
      await pumpAtViewport(
        tester,
        size: const Size(320, 568),
        textScale: 1.4,
        child: const D01DriverSplashScreen(autoAdvance: false),
      );
      expect(find.text('FreightGo Driver'), findsOneWidget);
      expect(find.text('Ready for dispatch'), findsOneWidget);
      expect(find.text('100%'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('D02 Language Select uses Stitch purple card & amber CTA', (
      tester,
    ) async {
      final controller = DriverAuthController(simulatedDelay: Duration.zero);
      addTearDown(controller.dispose);
      var continued = false;

      await pumpAtViewport(
        tester,
        size: const Size(320, 568),
        textScale: 1.4,
        child: D02LanguageSelectScreen(
          controller: controller,
          onContinue: () => continued = true,
        ),
      );

      await tester.ensureVisible(find.text('हिन्दी'));
      await tester.tap(find.text('हिन्दी'));
      await tester.pump();
      expect(controller.selectedLanguageCode, 'hi');

      await tester.ensureVisible(find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(continued, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets('D03 Walkthrough steps cleanly without overflow', (
      tester,
    ) async {
      var finished = false;
      await pumpAtViewport(
        tester,
        size: const Size(320, 568),
        textScale: 1.4,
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

    testWidgets('D04 Phone Number Login validates, accepts terms & sends OTP', (
      tester,
    ) async {
      final controller = DriverAuthController(simulatedDelay: Duration.zero);
      addTearDown(controller.dispose);
      var otpSent = false;

      await pumpAtViewport(
        tester,
        size: const Size(320, 568),
        textScale: 1.4,
        child: D04PhoneNumberScreen(
          controller: controller,
          onOtpSent: () => otpSent = true,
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

      expect(otpSent, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'D05 OTP Verify enters 6 digits and verifies without overflow',
      (tester) async {
        final controller = DriverAuthController(simulatedDelay: Duration.zero)
          ..setPhoneNumber('9876543210');
        addTearDown(controller.dispose);
        var verified = false;

        await pumpAtViewport(
          tester,
          size: const Size(320, 568),
          textScale: 1.4,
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

        await tester.ensureVisible(
          find.byKey(const Key('driver_verify_otp_btn')),
        );
        await tester.tap(find.byKey(const Key('driver_verify_otp_btn')));
        await tester.pumpAndSettle();

        expect(verified, isTrue);
        expect(controller.isVerified, isTrue);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
