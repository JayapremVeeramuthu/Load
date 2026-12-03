import 'package:flutter/material.dart';

import '../controllers/driver_auth_controller.dart';
import '../controllers/driver_onboarding_controller.dart';
import '../controllers/driver_operations_controller.dart';
import '../widgets/driver_theme.dart';
import 'd01_driver_splash_screen.dart';
import 'd02_language_select_screen.dart';
import 'd03_walkthrough_screen.dart';
import 'd04_phone_number_screen.dart';
import 'd05_otp_verify_screen.dart';
import 'd06_choose_role_screen.dart';
import 'd07_permissions_screen.dart';
import 'd08_onboarding_checklist_screen.dart';
import 'd09_personal_details_screen.dart';
import 'd10_selfie_liveness_screen.dart';
import 'd11_aadhaar_pan_screen.dart';
import 'd12_driving_licence_screen.dart';
import 'd13_vehicle_rc_screen.dart';
import 'd14_category_body_specs_screen.dart';
import 'd15_vehicle_photos_grid_screen.dart';
import 'd16_vehicle_documents_screen.dart';
import 'd17_bank_payout_screen.dart';
import 'd18_agreement_fee_screen.dart';
import 'd19_application_review_screen.dart';
import 'd20_resubmit_required_screen.dart';
import 'd21_approved_welcome_screen.dart';
import 'd25_driver_home_offline_screen.dart';
import 'd26_driver_home_online_screen.dart';
import 'd27_new_job_offer_screen.dart';
import 'd28_navigation_to_pickup_screen.dart';
import 'd29_arrived_otp_verification_screen.dart';
import 'd30_goods_inspection_loading_screen.dart';
import 'd31_dropoff_navigation_screen.dart';
import 'd32_proof_of_delivery_screen.dart';
import 'd33_trip_summary_payout_screen.dart';
import 'd34_earnings_dashboard_screen.dart';
import 'd35_wallet_bank_withdrawal_screen.dart';
import 'd36_trip_history_list_screen.dart';
import 'd37_trip_detail_receipt_screen.dart';
import 'd38_incentives_quests_screen.dart';
import 'd39_profile_account_settings_screen.dart';
import 'd40_ratings_scorecard_screen.dart';
import 'd41_help_center_tickets_screen.dart';
import 'd42_emergency_sos_console_screen.dart';
import 'd43_my_fleet_vehicles_screen.dart';
import 'd44_vehicle_detail_renewal_screen.dart';
import 'd45_documents_status_screen.dart';
import 'd46_ratings_feedback_screen.dart';
import 'd47_help_support_screen.dart';
import 'd48_sos_emergency_trigger_screen.dart';
import 'd49_notifications_feed_screen.dart';
import 'd50_refer_earn_screen.dart';
import 'd51_profile_settings_screen.dart';

/// Named routes for all 49 Stitch Driver screens (D01-D21, D25-D51).
class DriverFlowRoutes {
  DriverFlowRoutes._();

  // Auth & Pre-Onboarding (D01-D05)
  static const String splash = '/driver/splash';
  static const String language = '/driver/language';
  static const String walkthrough = '/driver/walkthrough';
  static const String login = '/driver/login';
  static const String verifyOtp = '/driver/verify-otp';

  // Onboarding & KYC (D06-D21)
  static const String chooseRole = '/driver/choose-role';
  static const String permissions = '/driver/permissions';
  static const String checklist = '/driver/checklist';
  static const String personalDetails = '/driver/personal-details';
  static const String selfieLiveness = '/driver/selfie-liveness';
  static const String aadhaarPan = '/driver/aadhaar-pan';
  static const String drivingLicence = '/driver/driving-licence';
  static const String vehicleRc = '/driver/vehicle-rc';
  static const String categoryBodySpecs = '/driver/category-body-specs';
  static const String vehiclePhotos = '/driver/vehicle-photos';
  static const String vehicleDocuments = '/driver/vehicle-documents';
  static const String bankPayout = '/driver/bank-payout';
  static const String agreementFee = '/driver/agreement-fee';
  static const String applicationReview = '/driver/application-review';
  static const String resubmitRequired = '/driver/resubmit-required';
  static const String approvedWelcome = '/driver/approved-welcome';

  // Core Duty & Trip Execution (D25-D33)
  static const String homeOffline = '/driver/home-offline';
  static const String homeOnline = '/driver/home-online';
  static const String newJobOffer = '/driver/new-job-offer';
  static const String navigationToPickup = '/driver/navigation-to-pickup';
  static const String arrivedOtpVerification =
      '/driver/arrived-otp-verification';
  static const String goodsInspectionLoading =
      '/driver/goods-inspection-loading';
  static const String dropoffNavigation = '/driver/dropoff-navigation';
  static const String proofOfDelivery = '/driver/proof-of-delivery';
  static const String tripSummaryPayout = '/driver/trip-summary-payout';

  // Earnings, Trips, Fleet, Safety & Account (D34-D51)
  static const String earningsDashboard = '/driver/earnings-dashboard';
  static const String walletWithdrawal = '/driver/wallet-withdrawal';
  static const String tripHistory = '/driver/trip-history';
  static const String tripDetailReceipt = '/driver/trip-detail-receipt';
  static const String incentivesQuests = '/driver/incentives-quests';
  static const String profileHub = '/driver/profile-hub';
  static const String ratingsScorecard = '/driver/ratings-scorecard';
  static const String helpCenterTickets = '/driver/help-center-tickets';
  static const String emergencySosConsole = '/driver/emergency-sos-console';
  static const String myFleetVehicles = '/driver/my-fleet-vehicles';
  static const String vehicleDetailRenewal = '/driver/vehicle-detail-renewal';
  static const String documentsStatus = '/driver/documents-status';
  static const String ratingsFeedback = '/driver/ratings-feedback';
  static const String helpSupport = '/driver/help-support';
  static const String sosEmergencyTrigger = '/driver/sos-emergency-trigger';
  static const String notificationsFeed = '/driver/notifications-feed';
  static const String referEarn = '/driver/refer-earn';
  static const String profileSettings = '/driver/profile-settings';
}

/// Standalone Driver App shell wiring Stitch D01-D21 and D25-D51 end-to-end.
class DriverAppScreen extends StatefulWidget {
  const DriverAppScreen({
    super.key,
    this.controller,
    this.onboardingController,
    this.operationsController,
    this.initialRoute = DriverFlowRoutes.splash,
    this.splashAutoAdvance = true,
    this.onAuthenticated,
  });

  final DriverAuthController? controller;
  final DriverOnboardingController? onboardingController;
  final DriverOperationsController? operationsController;
  final String initialRoute;
  final bool splashAutoAdvance;
  final void Function(DriverAuthController controller)? onAuthenticated;

  @override
  State<DriverAppScreen> createState() => _DriverAppScreenState();
}

class _DriverAppScreenState extends State<DriverAppScreen> {
  late final DriverAuthController _authController;
  late final DriverOnboardingController _onboardingController;
  late final DriverOperationsController _operationsController;
  late final bool _ownsAuth;
  late final bool _ownsOnboarding;
  late final bool _ownsOperations;

  @override
  void initState() {
    super.initState();
    _ownsAuth = widget.controller == null;
    _ownsOnboarding = widget.onboardingController == null;
    _ownsOperations = widget.operationsController == null;
    _authController = widget.controller ?? DriverAuthController();
    _onboardingController =
        widget.onboardingController ?? DriverOnboardingController();
    _operationsController =
        widget.operationsController ?? DriverOperationsController();
  }

  @override
  void dispose() {
    if (_ownsAuth) _authController.dispose();
    if (_ownsOnboarding) _onboardingController.dispose();
    if (_ownsOperations) _operationsController.dispose();
    super.dispose();
  }

  void _navigateTab(BuildContext context, int index) {
    _operationsController.setActiveTab(index);
    final String route = switch (index) {
      0 =>
        _operationsController.isOnline
            ? DriverFlowRoutes.homeOnline
            : DriverFlowRoutes.homeOffline,
      1 => DriverFlowRoutes.tripHistory,
      2 => DriverFlowRoutes.earningsDashboard,
      3 || _ => DriverFlowRoutes.profileHub,
    };
    Navigator.of(context).pushReplacementNamed(route);
  }

  String _stepRouteForChecklist(int step) {
    return switch (step) {
      1 => DriverFlowRoutes.personalDetails,
      2 => DriverFlowRoutes.selfieLiveness,
      3 => DriverFlowRoutes.aadhaarPan,
      4 => DriverFlowRoutes.drivingLicence,
      5 => DriverFlowRoutes.vehicleRc,
      6 => DriverFlowRoutes.vehiclePhotos,
      7 => DriverFlowRoutes.vehicleDocuments,
      8 || _ => DriverFlowRoutes.bankPayout,
    };
  }

  void _logoutToLogin(BuildContext context) {
    _authController.resetSession();
    _operationsController.goOffline();
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(DriverFlowRoutes.login, (_) => false);
  }

  MaterialPageRoute<void> _page(RouteSettings settings, Widget child) {
    return MaterialPageRoute<void>(settings: settings, builder: (_) => child);
  }

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // D02-D05 Auth
      case DriverFlowRoutes.language:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D02LanguageSelectScreen(
              controller: _authController,
              onContinue: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.walkthrough),
            ),
          ),
        );
      case DriverFlowRoutes.walkthrough:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D03WalkthroughScreen(
              onSkip: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.login),
              onFinished: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.login),
            ),
          ),
        );
      case DriverFlowRoutes.login:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D04PhoneNumberScreen(
              controller: _authController,
              onOtpSent: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.verifyOtp),
            ),
          ),
        );
      case DriverFlowRoutes.verifyOtp:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D05OtpVerifyScreen(
              controller: _authController,
              onBack: () => Navigator.of(context).maybePop(),
              onEditNumber: () => Navigator.of(context).maybePop(),
              onVerified: () {
                if (widget.onAuthenticated != null) {
                  widget.onAuthenticated!(_authController);
                  return;
                }
                Navigator.of(
                  context,
                ).pushReplacementNamed(DriverFlowRoutes.chooseRole);
              },
            ),
          ),
        );

      // D06-D21 Onboarding & KYC
      case DriverFlowRoutes.chooseRole:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D06ChooseRoleScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onContinue: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.permissions),
            ),
          ),
        );
      case DriverFlowRoutes.permissions:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D07PermissionsScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onContinue: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.checklist),
            ),
          ),
        );
      case DriverFlowRoutes.checklist:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D08OnboardingChecklistScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onOpenStep: (int step) =>
                  Navigator.of(context).pushNamed(_stepRouteForChecklist(step)),
              onSubmitApplication: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.agreementFee),
            ),
          ),
        );
      case DriverFlowRoutes.personalDetails:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D09PersonalDetailsScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onSaveAndContinue: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.selfieLiveness),
            ),
          ),
        );
      case DriverFlowRoutes.selfieLiveness:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D10SelfieLivenessScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onVerified: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.aadhaarPan),
            ),
          ),
        );
      case DriverFlowRoutes.aadhaarPan:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D11AadhaarPanScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onContinue: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.drivingLicence),
            ),
          ),
        );
      case DriverFlowRoutes.drivingLicence:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D12DrivingLicenceScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onContinue: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.vehicleRc),
            ),
          ),
        );
      case DriverFlowRoutes.vehicleRc:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D13VehicleRcScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onConfirmAndContinue: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.categoryBodySpecs),
            ),
          ),
        );
      case DriverFlowRoutes.categoryBodySpecs:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D14CategoryBodySpecsScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onContinue: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.vehiclePhotos),
            ),
          ),
        );
      case DriverFlowRoutes.vehiclePhotos:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D15VehiclePhotosGridScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onContinue: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.vehicleDocuments),
            ),
          ),
        );
      case DriverFlowRoutes.vehicleDocuments:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D16VehicleDocumentsScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onContinue: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.bankPayout),
            ),
          ),
        );
      case DriverFlowRoutes.bankPayout:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D17BankPayoutScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onContinue: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.agreementFee),
            ),
          ),
        );
      case DriverFlowRoutes.agreementFee:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D18AgreementFeeScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onSubmit: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.applicationReview),
            ),
          ),
        );
      case DriverFlowRoutes.applicationReview:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D19ApplicationReviewScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onCheckResubmit: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.resubmitRequired),
              onApprovedDemo: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.approvedWelcome),
            ),
          ),
        );
      case DriverFlowRoutes.resubmitRequired:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D20ResubmitRequiredScreen(
              controller: _onboardingController,
              onBack: () => Navigator.of(context).maybePop(),
              onSubmitResubmission: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.approvedWelcome),
            ),
          ),
        );
      case DriverFlowRoutes.approvedWelcome:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D21ApprovedWelcomeScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onGoToDashboard: () =>
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    DriverFlowRoutes.homeOffline,
                    (_) => false,
                  ),
            ),
          ),
        );

      // D25-D33 Operations & Active Trips
      case DriverFlowRoutes.homeOffline:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D25DriverHomeOfflineScreen(
              controller: _operationsController,
              onGoOnline: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.homeOnline),
              onTabSelected: (int i) => _navigateTab(context, i),
              onOpenNotifications: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.notificationsFeed),
              onOpenProfile: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
            ),
          ),
        );
      case DriverFlowRoutes.homeOnline:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D26DriverHomeOnlineScreen(
              controller: _operationsController,
              onGoOffline: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.homeOffline),
              onIncomingJobOffer: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.newJobOffer),
              onTabSelected: (int i) => _navigateTab(context, i),
              onOpenNotifications: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.notificationsFeed),
              onOpenProfile: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
            ),
          ),
        );
      case DriverFlowRoutes.newJobOffer:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D27NewJobOfferScreen(
              controller: _operationsController,
              onAcceptOffer: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.navigationToPickup),
              onDeclineOffer: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.homeOnline),
              onTabSelected: (int i) => _navigateTab(context, i),
            ),
          ),
        );
      case DriverFlowRoutes.navigationToPickup:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D28NavigationToPickupScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onOpenSos: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onArrivedAtPickup: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.arrivedOtpVerification),
            ),
          ),
        );
      case DriverFlowRoutes.arrivedOtpVerification:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D29ArrivedOtpVerificationScreen(
              controller: _operationsController,
              onBack: () => Navigator.of(context).maybePop(),
              onOpenSos: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onStartLoading: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.goodsInspectionLoading),
            ),
          ),
        );
      case DriverFlowRoutes.goodsInspectionLoading:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D30GoodsInspectionLoadingScreen(
              controller: _operationsController,
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onStartTripToDropoff: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.dropoffNavigation),
            ),
          ),
        );
      case DriverFlowRoutes.dropoffNavigation:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D31DropoffNavigationScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onReportIncident: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onArrivedAtDropoff: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.proofOfDelivery),
            ),
          ),
        );
      case DriverFlowRoutes.proofOfDelivery:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D32ProofOfDeliveryScreen(
              controller: _operationsController,
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onReportDispute: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onCompleteDelivery: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.tripSummaryPayout),
            ),
          ),
        );
      case DriverFlowRoutes.tripSummaryPayout:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D33TripSummaryPayoutScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onGoOnlineNext: () {
                _operationsController.goOnline();
                Navigator.of(context).pushNamedAndRemoveUntil(
                  DriverFlowRoutes.homeOnline,
                  (_) => false,
                );
              },
              onBackToHome: () => Navigator.of(context).pushNamedAndRemoveUntil(
                DriverFlowRoutes.homeOffline,
                (_) => false,
              ),
              onTripHistory: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.tripHistory),
              onWithdrawWallet: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.walletWithdrawal),
            ),
          ),
        );

      // D34-D51 Earnings, Trips, Fleet, Safety & Account
      case DriverFlowRoutes.earningsDashboard:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D34EarningsDashboardScreen(
              controller: _operationsController,
              onInstantPayout: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.walletWithdrawal),
              onTripHistory: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.tripHistory),
              onViewQuests: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.incentivesQuests),
              onAuditRequest: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onNotificationTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.notificationsFeed),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onNavTap: (int i) => _navigateTab(context, i),
            ),
          ),
        );
      case DriverFlowRoutes.walletWithdrawal:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D35WalletBankWithdrawalScreen(
              controller: _operationsController,
              onBack: () => Navigator.of(context).maybePop(),
              onHelpTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.helpSupport),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onTripDetailTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.tripDetailReceipt),
            ),
          ),
        );
      case DriverFlowRoutes.tripHistory:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D36TripHistoryListScreen(
              controller: _operationsController,
              onTripTap: (String id) => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.tripDetailReceipt, arguments: id),
              onNotificationTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.notificationsFeed),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onNavTap: (int i) => _navigateTab(context, i),
            ),
          ),
        );
      case DriverFlowRoutes.tripDetailReceipt:
        final String waybill = (settings.arguments as String?) ?? '#WB-9042-KA';
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D37TripDetailReceiptScreen(
              waybillId: waybill,
              onBack: () => Navigator.of(context).maybePop(),
              onHelpTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onDisputeSubmitted: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
            ),
          ),
        );
      case DriverFlowRoutes.incentivesQuests:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D38IncentivesQuestsScreen(
              controller: _operationsController,
              onCashOut: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.walletWithdrawal),
              onNotificationTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.notificationsFeed),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onNavTap: (int i) => _navigateTab(context, i),
            ),
          ),
        );
      case DriverFlowRoutes.profileHub:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D39ProfileAccountSettingsScreen(
              controller: _operationsController,
              onWithdrawWallet: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.walletWithdrawal),
              onOpenFleet: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.myFleetVehicles),
              onOpenDocuments: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.documentsStatus),
              onOpenRatings: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.ratingsScorecard),
              onOpenHelp: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onOpenSos: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onOpenRefer: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.referEarn),
              onOpenFullSettings: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.profileSettings),
              onNotificationTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.notificationsFeed),
              onLogoutConfirmed: () => _logoutToLogin(context),
              onNavTap: (int i) => _navigateTab(context, i),
            ),
          ),
        );
      case DriverFlowRoutes.ratingsScorecard:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D40RatingsScorecardScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onHelpTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onViewAllFeedback: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.ratingsFeedback),
              onDisputeRating: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
            ),
          ),
        );
      case DriverFlowRoutes.helpCenterTickets:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D41HelpCenterTicketsScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onOpenHelpGuide: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.helpSupport),
            ),
          ),
        );
      case DriverFlowRoutes.emergencySosConsole:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D42EmergencySosConsoleScreen(
              controller: _operationsController,
              onBack: () => Navigator.of(context).maybePop(),
              onHelpTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onOpenLiveTrigger: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.sosEmergencyTrigger),
            ),
          ),
        );
      case DriverFlowRoutes.myFleetVehicles:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D43MyFleetVehiclesScreen(
              controller: _operationsController,
              onBack: () => Navigator.of(context).maybePop(),
              onManageVehicle: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.vehicleDetailRenewal),
              onAddVehicle: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.vehicleRc),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onHelpTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
            ),
          ),
        );
      case DriverFlowRoutes.vehicleDetailRenewal:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D44VehicleDetailRenewalScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onHelpTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
            ),
          ),
        );
      case DriverFlowRoutes.documentsStatus:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D45DocumentsStatusScreen(
              controller: _operationsController,
              onUploadDocument: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.vehicleDocuments),
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onHelpTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
            ),
          ),
        );
      case DriverFlowRoutes.ratingsFeedback:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D46RatingsFeedbackScreen(
              controller: _operationsController,
              onInitiateAudit: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onHelpTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
            ),
          ),
        );
      case DriverFlowRoutes.helpSupport:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D47HelpSupportScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onRaiseTicket: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
            ),
          ),
        );
      case DriverFlowRoutes.sosEmergencyTrigger:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D48SosEmergencyTriggerScreen(
              controller: _operationsController,
              onAbortReturn: () => Navigator.of(context).maybePop(),
              onHelpTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
            ),
          ),
        );
      case DriverFlowRoutes.notificationsFeed:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D49NotificationsFeedScreen(
              controller: _operationsController,
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onHelpTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
              onOpenWallet: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.walletWithdrawal),
              onOpenQuests: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.incentivesQuests),
              onOpenDocuments: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.documentsStatus),
              onOpenTickets: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
            ),
          ),
        );
      case DriverFlowRoutes.referEarn:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D50ReferEarnScreen(
              onBack: () => Navigator.of(context).maybePop(),
              onSosTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.emergencySosConsole),
              onHelpTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.helpCenterTickets),
              onProfileTap: () =>
                  Navigator.of(context).pushNamed(DriverFlowRoutes.profileHub),
            ),
          ),
        );
      case DriverFlowRoutes.profileSettings:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D51ProfileSettingsScreen(
              controller: _operationsController,
              onBack: () => Navigator.of(context).maybePop(),
              onSwitchVehicle: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.myFleetVehicles),
              onNotificationTap: () => Navigator.of(
                context,
              ).pushNamed(DriverFlowRoutes.notificationsFeed),
              onLogoutConfirmed: () => _logoutToLogin(context),
              onNavTap: (int i) => _navigateTab(context, i),
            ),
          ),
        );

      case DriverFlowRoutes.splash:
      default:
        return _page(
          settings,
          Builder(
            builder: (BuildContext context) => D01DriverSplashScreen(
              autoAdvance: widget.splashAutoAdvance,
              onCompleted: () => Navigator.of(
                context,
              ).pushReplacementNamed(DriverFlowRoutes.language),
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
