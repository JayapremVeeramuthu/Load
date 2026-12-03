/// Exact static strings & asset paths for Customer onboarding & auth (U01, U02, U04–U06).
class CustomerStrings {
  CustomerStrings._();

  // Assets
  static const String u02ConciergeImage =
      'assets/customer/images/u02_concierge.jpg';

  // U01 - Customer Splash
  static const String gpsNodeLive = 'GPS NODE: LIVE';
  static const String encryptionBadge = 'AES-256';
  static const String brandFirst = 'FLEET';
  static const String brandSecond = 'PULSE';
  static const String brandSubtitle = 'EXPRESS LOGISTICS';
  static const String splashTagline =
      'Instant Trucks & Intercity Goods Delivery';
  static const String versionEdition = 'v4.12.0 • Enterprise Edition';
  static const String securityGridNote =
      'Secured By National Logistics Network Grid';

  // U02 - Language Selection
  static const String multilingualFleet = 'MULTILINGUAL FLEET';
  static const String chooseLanguageTitle = 'Choose Language';
  static const String chooseLanguageHindi = 'अपनी पसंदीदा भाषा चुनें';
  static const String chooseLanguageHint =
      'You can change this anytime in profile settings.';
  static const String dispatchSupportBanner =
      '24/7 dedicated dispatch operator assistance is available in all 6 regional languages.';

  // U04 - Phone Number Entry
  static const String phoneEntryTitle = 'Phone Number Entry';
  static const String secureVerification = 'SECURE VERIFICATION';
  static const String assistance = 'Assistance';
  static const String enterMobileTitle = 'Enter your mobile number';
  static const String enterMobileSubtitle =
      'We will send an OTP verification code to verify your phone.';
  static const String selectAccountType = 'SELECT ACCOUNT TYPE';
  static const String useDemoFleetNumber = 'Use Demo Fleet Number';
  static const String demoPhoneDigits = '9845012345';
  static const String getOtpCode = 'GET OTP CODE';

  // U05 - OTP Verification
  static const String otpTitle = 'Otp Verification';
  static const String highSecurityGate = 'High Security Gate';
  static const String changeNumber = 'Change Number';
  static const String verifyYourMobile = 'Verify Your Mobile';
  static const String enterSixDigitCode = 'Enter the 6-digit code sent to';
  static const String detectingOtp = 'Detecting OTP automatically...';
  static const String listeningToken = 'Listening for inbound carrier token';
  static const String verifyAndContinue = 'VERIFY & CONTINUE';

  // U06 - Account Profile Setup
  static const String profileSetupTitle = 'Account Profile Setup';
  static const String stepLabel = 'Step 2 of 2';
  static const String finalStep = 'Final Step';
  static const String setupYourProfile = 'Setup Your Profile';
  static const String setupProfileSubtitle =
      'Configure your billing preference and delivery defaults.';
  static const String completeSetupCta = 'COMPLETE SETUP & START BOOKING';
  static const String profileCharterFootnote =
      'By completing profile, you accept the Transport Manifest Agreement & Safety Charter.';
}
