import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:loadlink/features/customer/fixtures/customer_onboarding_fixtures.dart';
import 'package:loadlink/features/customer/models/customer_auth_models.dart';
import 'package:loadlink/features/customer/models/customer_language_option.dart';

/// Local UI state controller for Customer onboarding & login (U01–U06).
/// Uses local mock fixtures only; no network, backend, or database calls.
class CustomerOnboardingController extends ChangeNotifier {
  CustomerOnboardingController({
    String initialOtpDigits = '',
    bool prefillProfileDefaults = true,
  }) : _otpDigits = initialOtpDigits,
       fullName = prefillProfileDefaults
           ? CustomerOnboardingFixtures.defaultFullName
           : '',
       email = prefillProfileDefaults
           ? CustomerOnboardingFixtures.defaultEmail
           : '',
       companyName = prefillProfileDefaults
           ? CustomerOnboardingFixtures.defaultCompanyName
           : '',
       gstin = prefillProfileDefaults
           ? CustomerOnboardingFixtures.defaultGstin
           : '',
       promoCode = prefillProfileDefaults
           ? CustomerOnboardingFixtures.defaultPromoCode
           : '',
       promoApplied = prefillProfileDefaults,
       gstVerified = prefillProfileDefaults;

  // U02 - Language Selection
  String _selectedLanguageCode = 'en';
  bool _isVoiceAssistPlaying = false;
  Timer? _voiceTimer;

  String get selectedLanguageCode => _selectedLanguageCode;
  bool get isVoiceAssistPlaying => _isVoiceAssistPlaying;

  CustomerLanguageOption get selectedLanguage {
    return CustomerOnboardingFixtures.languages.firstWhere(
      (lang) => lang.code == _selectedLanguageCode,
      orElse: () => CustomerOnboardingFixtures.languages.first,
    );
  }

  void selectLanguage(String code) {
    if (_selectedLanguageCode == code) return;
    _selectedLanguageCode = code;
    notifyListeners();
  }

  void toggleVoiceAssist() {
    _voiceTimer?.cancel();
    _isVoiceAssistPlaying = !_isVoiceAssistPlaying;
    notifyListeners();
    if (_isVoiceAssistPlaying) {
      _voiceTimer = Timer(const Duration(seconds: 3), () {
        _isVoiceAssistPlaying = false;
        notifyListeners();
      });
    }
  }

  // U04 - Phone Number Entry
  CustomerAccountType _accountType = CustomerAccountType.business;
  CustomerCountryCode _countryCode =
      CustomerOnboardingFixtures.countryCodes.first;
  String _rawPhoneDigits = '';
  bool _whatsappOptIn = true;

  CustomerAccountType get accountType => _accountType;
  CustomerCountryCode get countryCode => _countryCode;
  String get rawPhoneDigits => _rawPhoneDigits;
  bool get whatsappOptIn => _whatsappOptIn;
  bool get isPhoneValid => _rawPhoneDigits.length == 10;

  String get formattedPhoneDigits {
    if (_rawPhoneDigits.length <= 5) return _rawPhoneDigits;
    return '${_rawPhoneDigits.substring(0, 5)} ${_rawPhoneDigits.substring(5)}';
  }

  String get displayPhoneWithDialCode {
    final digits = _rawPhoneDigits.isEmpty ? '9845012345' : _rawPhoneDigits;
    final formatted = digits.length > 5
        ? '${digits.substring(0, 5)} ${digits.substring(5)}'
        : digits;
    return '${_countryCode.dialCode} $formatted';
  }

  void setAccountType(CustomerAccountType type) {
    if (_accountType == type) return;
    _accountType = type;
    notifyListeners();
  }

  void setCountryCode(CustomerCountryCode code) {
    if (_countryCode.dialCode == code.dialCode) return;
    _countryCode = code;
    notifyListeners();
  }

  void updatePhoneInput(String value) {
    final clean = value.replaceAll(RegExp(r'\D'), '');
    final truncated = clean.length > 10 ? clean.substring(0, 10) : clean;
    if (_rawPhoneDigits == truncated) return;
    _rawPhoneDigits = truncated;
    notifyListeners();
  }

  void clearPhoneInput() {
    if (_rawPhoneDigits.isEmpty) return;
    _rawPhoneDigits = '';
    notifyListeners();
  }

  void fillDemoPhoneNumber() {
    _rawPhoneDigits = '9845012345';
    notifyListeners();
  }

  void setWhatsappOptIn(bool value) {
    if (_whatsappOptIn == value) return;
    _whatsappOptIn = value;
    notifyListeners();
  }

  // U05 - OTP Verification
  String _otpDigits;
  int _resendSeconds = 24;
  Timer? _otpCountdownTimer;

  String get otpDigits => _otpDigits;
  int get resendSeconds => _resendSeconds;
  bool get isOtpComplete => _otpDigits.length == 6;

  String get formattedResendTimer {
    final sec = _resendSeconds.toString().padLeft(2, '0');
    return '00:${sec}s';
  }

  void startOtpCountdown({int seconds = 24}) {
    _otpCountdownTimer?.cancel();
    _resendSeconds = seconds;
    notifyListeners();
    _otpCountdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendSeconds <= 0) {
        timer.cancel();
        return;
      }
      _resendSeconds--;
      notifyListeners();
    });
  }

  void stopOtpCountdown() {
    _otpCountdownTimer?.cancel();
  }

  void appendOtpDigit(String digit) {
    if (_otpDigits.length >= 6) return;
    final clean = digit.replaceAll(RegExp(r'\D'), '');
    if (clean.isEmpty) return;
    _otpDigits = '$_otpDigits${clean[0]}';
    notifyListeners();
  }

  void backspaceOtpDigit() {
    if (_otpDigits.isEmpty) return;
    _otpDigits = _otpDigits.substring(0, _otpDigits.length - 1);
    notifyListeners();
  }

  void setOtpDigits(String value) {
    final clean = value.replaceAll(RegExp(r'\D'), '');
    _otpDigits = clean.length > 6 ? clean.substring(0, 6) : clean;
    notifyListeners();
  }

  // U06 - Account Profile Setup
  String fullName;
  String email;
  String companyName;
  String gstin;
  bool gstVerified;
  String? gstError;
  bool mandatoryDigitalSignature = true;
  String promoCode;
  bool promoApplied;

  String get avatarInitials {
    final trimmed = fullName.trim();
    if (trimmed.isEmpty) return 'CU';
    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length >= 2 && parts[0].isNotEmpty && parts[1].isNotEmpty) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return trimmed.substring(0, trimmed.length >= 2 ? 2 : 1).toUpperCase();
  }

  void updateFullName(String value) {
    fullName = value;
    notifyListeners();
  }

  void updateEmail(String value) {
    email = value;
    notifyListeners();
  }

  void updateCompanyName(String value) {
    companyName = value;
    notifyListeners();
  }

  void updateGstin(String value) {
    gstin = value.toUpperCase();
    gstError = null;
    if (gstin.trim().length < 15) {
      gstVerified = false;
    }
    notifyListeners();
  }

  bool verifyGstinMock() {
    final clean = gstin.trim().toUpperCase();
    if (clean.length != 15) {
      gstVerified = false;
      gstError = 'Enter 15-character valid GSTIN format';
      notifyListeners();
      return false;
    }
    gstError = null;
    gstVerified = true;
    notifyListeners();
    return true;
  }

  void setMandatoryDigitalSignature(bool value) {
    if (mandatoryDigitalSignature == value) return;
    mandatoryDigitalSignature = value;
    notifyListeners();
  }

  void updatePromoCode(String value) {
    promoCode = value.toUpperCase();
    if (promoCode.trim().isEmpty) {
      promoApplied = false;
    }
    notifyListeners();
  }

  void applyPromo() {
    if (promoCode.trim().isEmpty) return;
    promoApplied = true;
    notifyListeners();
  }

  void removePromo() {
    promoCode = '';
    promoApplied = false;
    notifyListeners();
  }

  /// Validates U06 profile form fields. Returns error message or null if valid.
  String? validateProfileForm() {
    if (fullName.trim().isEmpty) {
      return 'Please enter your full legal name.';
    }
    final emailTrimmed = email.trim();
    if (emailTrimmed.isEmpty ||
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(emailTrimmed)) {
      return 'Please enter a valid official email address.';
    }
    if (_accountType == CustomerAccountType.business &&
        companyName.trim().isEmpty) {
      return 'Please enter your registered entity or trade name.';
    }
    if (_accountType == CustomerAccountType.business &&
        gstin.trim().isNotEmpty &&
        gstin.trim().length != 15) {
      gstError = 'Enter 15-character valid GSTIN format';
      notifyListeners();
      return 'GSTIN must be 15 characters or left blank.';
    }
    return null;
  }

  @override
  void dispose() {
    _voiceTimer?.cancel();
    _otpCountdownTimer?.cancel();
    super.dispose();
  }
}
