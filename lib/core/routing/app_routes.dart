/// Central route constants separating Customer and Driver flows.
class AppRoutes {
  AppRoutes._();

  static const String customerSplash = '/customer/splash';
  static const String customerLanguage = '/customer/language';
  static const String customerLogin = '/customer/login';
  static const String customerOtpVerify = '/customer/otp-verify';
  static const String customerProfileSetup = '/customer/profile-setup';

  static const String driverSplash = '/driver/splash';
  static const String driverLanguage = '/driver/language';
  static const String driverWalkthrough = '/driver/walkthrough';
  static const String driverLogin = '/driver/login';
  static const String driverVerifyOtp = '/driver/verify-otp';
}
