import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:loadlink/features/driver/controllers/driver_auth_controller.dart';
import 'package:loadlink/features/driver/controllers/driver_onboarding_controller.dart';
import 'package:loadlink/features/driver/controllers/driver_operations_controller.dart';
import 'package:loadlink/features/driver/screens/driver_flow_screen.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpRoute(
    WidgetTester tester, {
    required String route,
    Size size = const Size(320, 568),
    double textScale = 1.4,
    DriverAuthController? authController,
    DriverOnboardingController? onboardingController,
    DriverOperationsController? operationsController,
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
        child: DriverAppScreen(
          key: ValueKey<String>(route),
          initialRoute: route,
          splashAutoAdvance: false,
          controller: authController,
          onboardingController: onboardingController,
          operationsController: operationsController,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  group('All 49 Stitch Driver Screens Render Zero-Overflow @320x568x1.4', () {
    final Map<String, String> routeExpectedTexts = <String, String>{
      DriverFlowRoutes.splash: 'FreightGo Driver',
      DriverFlowRoutes.language: 'Continue',
      DriverFlowRoutes.walkthrough: 'Earn per trip, on your schedule',
      DriverFlowRoutes.login: 'Send OTP',
      DriverFlowRoutes.verifyOtp: 'Verify your number',
      DriverFlowRoutes.chooseRole: 'Owner-Driver',
      DriverFlowRoutes.permissions: 'Allow All & Continue',
      DriverFlowRoutes.checklist: 'DRIVER ONBOARDING & KYC',
      DriverFlowRoutes.personalDetails: 'Personal Details',
      DriverFlowRoutes.selfieLiveness: 'Biometric Liveness',
      DriverFlowRoutes.aadhaarPan: 'Aadhaar & PAN KYC',
      DriverFlowRoutes.drivingLicence: 'Driving Licence',
      DriverFlowRoutes.vehicleRc: 'Vehicle Registration (RC)',
      DriverFlowRoutes.categoryBodySpecs: 'VEHICLE SETUP • STEP 2 OF 3',
      DriverFlowRoutes.vehiclePhotos: 'VEHICLE SETUP • STEP 3 OF 3',
      DriverFlowRoutes.vehicleDocuments: 'Vehicle Documents',
      DriverFlowRoutes.bankPayout: 'Bank & Payout Details',
      DriverFlowRoutes.agreementFee: 'Partner Agreement',
      DriverFlowRoutes.applicationReview: 'Application Status',
      DriverFlowRoutes.resubmitRequired: 'Verification Attention',
      DriverFlowRoutes.approvedWelcome: 'Partner Account Active',
      DriverFlowRoutes.homeOffline: 'Slide or Tap to Go Online',
      DriverFlowRoutes.homeOnline: 'ONLINE MODE',
      DriverFlowRoutes.newJobOffer: 'ACCEPT LOAD DISPATCH',
      DriverFlowRoutes.navigationToPickup: 'Arrived at Pickup (Verify OTP)',
      DriverFlowRoutes.arrivedOtpVerification: 'VERIFY OTP & START LOADING',
      DriverFlowRoutes.goodsInspectionLoading: 'Start Trip to Dropoff',
      DriverFlowRoutes.dropoffNavigation: 'ARRIVED AT DROPOFF BAY',
      DriverFlowRoutes.proofOfDelivery: 'CONFIRM DELIVERY & COMPLETE TRIP',
      DriverFlowRoutes.tripSummaryPayout: 'Trip Successfully Completed!',
      DriverFlowRoutes.earningsDashboard: 'Earnings Dashboard',
      DriverFlowRoutes.walletWithdrawal: 'Wallet & Bank Withdrawal',
      DriverFlowRoutes.tripHistory: 'Trip History',
      DriverFlowRoutes.tripDetailReceipt: 'Trip Detail Receipt',
      DriverFlowRoutes.incentivesQuests: 'Incentives & Quests',
      DriverFlowRoutes.profileHub: 'Profile & Settings',
      DriverFlowRoutes.ratingsScorecard: 'Ratings & Scorecard',
      DriverFlowRoutes.helpCenterTickets: 'Help Center & Tickets',
      DriverFlowRoutes.emergencySosConsole: 'Emergency SOS Console',
      DriverFlowRoutes.myFleetVehicles: 'My Fleet & Vehicles',
      DriverFlowRoutes.vehicleDetailRenewal: 'Vehicle Detail & Renewal',
      DriverFlowRoutes.documentsStatus: 'Documents Status',
      DriverFlowRoutes.ratingsFeedback: 'Ratings & Feedback',
      DriverFlowRoutes.helpSupport: 'Help & Support',
      DriverFlowRoutes.sosEmergencyTrigger: 'SOS Emergency Trigger',
      DriverFlowRoutes.notificationsFeed: 'Notifications Feed',
      DriverFlowRoutes.referEarn: 'Refer & Earn',
      DriverFlowRoutes.profileSettings: 'Terminal Preferences',
    };

    for (final MapEntry<String, String> entry in routeExpectedTexts.entries) {
      testWidgets('Renders ${entry.key} cleanly without overflow', (
        tester,
      ) async {
        await pumpRoute(tester, route: entry.key);
        expect(find.textContaining(entry.value), findsWidgets);
        final Object? err = tester.takeException();
        expect(
          err,
          isNull,
          reason: err is FlutterError
              ? err.diagnostics.map((d) => d.toStringDeep()).join('\n')
              : '$err',
        );
      });
    }
  });

  group('End-to-End Interactive Driver Flows', () {
    testWidgets('D25 Go Online -> D26 -> D27 -> D28 flow transitions cleanly', (
      tester,
    ) async {
      final auth = DriverAuthController(simulatedDelay: Duration.zero);
      final onboarding = DriverOnboardingController();
      final ops = DriverOperationsController();
      addTearDown(() {
        auth.dispose();
        onboarding.dispose();
        ops.dispose();
      });

      await pumpRoute(
        tester,
        route: DriverFlowRoutes.homeOffline,
        size: const Size(390, 844),
        textScale: 1.0,
        authController: auth,
        onboardingController: onboarding,
        operationsController: ops,
      );

      final goOnlineFinder = find.textContaining('Slide or Tap to Go Online');
      await tester.ensureVisible(goOnlineFinder.first);
      await tester.tap(goOnlineFinder.first);
      await tester.pumpAndSettle();
      expect(ops.isOnline, isTrue);
      expect(find.textContaining('ONLINE MODE'), findsWidgets);

      final offerFinder = find.textContaining('View Incoming Job Offer');
      await tester.ensureVisible(offerFinder.first);
      await tester.tap(offerFinder.first);
      await tester.pumpAndSettle();
      expect(find.textContaining('ACCEPT LOAD DISPATCH'), findsWidgets);

      final acceptFinder = find.textContaining('ACCEPT LOAD DISPATCH');
      await tester.ensureVisible(acceptFinder.first);
      await tester.tap(acceptFinder.first);
      await tester.pumpAndSettle();
      expect(find.textContaining('Arrived at Pickup'), findsWidgets);
      expect(tester.takeException(), isNull);
    });

    testWidgets('D35 Withdrawal, D42 SOS Armed, D49 Mark Read update state', (
      tester,
    ) async {
      final ops = DriverOperationsController();
      addTearDown(ops.dispose);

      // D35 Withdrawal
      await pumpRoute(
        tester,
        route: DriverFlowRoutes.walletWithdrawal,
        size: const Size(390, 844),
        textScale: 1.0,
        operationsController: ops,
      );
      await tester.tap(find.textContaining('TRANSFER').first);
      await tester.pumpAndSettle();
      expect(ops.payoutInitiated, isTrue);
      expect(find.textContaining('IMPS9821404192'), findsOneWidget);

      // D42 SOS Console
      ops.triggerSos();
      await pumpRoute(
        tester,
        route: DriverFlowRoutes.emergencySosConsole,
        size: const Size(390, 844),
        textScale: 1.0,
        operationsController: ops,
      );
      expect(find.textContaining('SOS ALERT ARMED'), findsOneWidget);
      await tester.ensureVisible(find.text('CANCEL SOS DISPATCH'));
      await tester.tap(find.text('CANCEL SOS DISPATCH'));
      await tester.pumpAndSettle();
      expect(ops.sosTriggered, isFalse);

      // D49 Notifications
      await pumpRoute(
        tester,
        route: DriverFlowRoutes.notificationsFeed,
        size: const Size(390, 844),
        textScale: 1.0,
        operationsController: ops,
      );
      expect(find.text('3 Unread Alerts'), findsOneWidget);
      await tester.ensureVisible(find.text('Mark all as read'));
      await tester.tap(find.text('Mark all as read'));
      await tester.pumpAndSettle();
      expect(ops.unreadNotifications, 0);
      expect(find.text('0 Unread Alerts'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
