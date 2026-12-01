import 'package:flutter/foundation.dart';

/// Supported Driver App language option (matches Stitch D02).
class DriverLanguageOption {
  const DriverLanguageOption({
    required this.code,
    required this.nativeName,
    required this.englishName,
    required this.glyph,
    this.isDefault = false,
  });

  final String code;
  final String nativeName;
  final String englishName;
  final String glyph;
  final bool isDefault;

  static const List<DriverLanguageOption> supportedLanguages =
      <DriverLanguageOption>[
    DriverLanguageOption(
      code: 'en',
      nativeName: 'English',
      englishName: 'Default',
      glyph: 'En',
      isDefault: true,
    ),
    DriverLanguageOption(
      code: 'hi',
      nativeName: 'हिन्दी',
      englishName: 'Hindi',
      glyph: 'अ',
    ),
    DriverLanguageOption(
      code: 'mr',
      nativeName: 'मराठी',
      englishName: 'Marathi',
      glyph: 'म',
    ),
    DriverLanguageOption(
      code: 'ta',
      nativeName: 'தமிழ்',
      englishName: 'Tamil',
      glyph: 'த',
    ),
    DriverLanguageOption(
      code: 'te',
      nativeName: 'తెలుగు',
      englishName: 'Telugu',
      glyph: 'తె',
    ),
    DriverLanguageOption(
      code: 'kn',
      nativeName: 'ಕನ್ನಡ',
      englishName: 'Kannada',
      glyph: 'ಕ',
    ),
  ];
}

/// Country calling code entry for D04 Phone Number login.
class DriverCountryCode {
  const DriverCountryCode({
    required this.dialCode,
    required this.countryName,
    required this.expectedLength,
  });

  final String dialCode;
  final String countryName;
  final int expectedLength;

  static const List<DriverCountryCode> presets = <DriverCountryCode>[
    DriverCountryCode(
      dialCode: '+91',
      countryName: 'India',
      expectedLength: 10,
    ),
    DriverCountryCode(
      dialCode: '+971',
      countryName: 'UAE',
      expectedLength: 9,
    ),
    DriverCountryCode(
      dialCode: '+1',
      countryName: 'United States',
      expectedLength: 10,
    ),
  ];
}

/// Lightweight response returned to frontend screens by [DriverAuthHooks].
class DriverActionResult {
  const DriverActionResult.ok({
    this.message,
    this.resendAfterSeconds = 24,
  }) : isSuccess = true;

  const DriverActionResult.error(this.message)
      : isSuccess = false,
        resendAfterSeconds = 24;

  final bool isSuccess;
  final String? message;
  final int resendAfterSeconds;
}

/// Easy plug-and-play frontend hooks for connecting a backend later.
///
/// Simply pass custom callbacks to [DriverAuthHooks] (or `DriverApp(hooks: ...)`)
/// when your backend API is ready—no screen code needs to change:
/// ```dart
/// DriverAuthHooks(
///   onSendOtp: (countryCode, phone) async {
///     // Call your backend API here and return DriverActionResult.ok()
///     return const DriverActionResult.ok();
///   },
///   onVerifyOtp: (countryCode, phone, otp) async {
///     // Verify OTP with your backend here
///     return const DriverActionResult.ok();
///   },
/// )
/// ```
class DriverAuthHooks {
  const DriverAuthHooks({
    this.onLanguageChanged,
    this.onSendOtp,
    this.onResendOtp,
    this.onVerifyOtp,
  });

  final Future<DriverActionResult> Function(String languageCode)?
      onLanguageChanged;

  final Future<DriverActionResult> Function(
    String countryCode,
    String phoneNumber,
  )? onSendOtp;

  final Future<DriverActionResult> Function(
    String countryCode,
    String phoneNumber,
  )? onResendOtp;

  final Future<DriverActionResult> Function(
    String countryCode,
    String phoneNumber,
    String otpCode,
  )? onVerifyOtp;
}

/// Pure-frontend state controller for Driver D01-D05 (Login & Verify).
class DriverAuthController extends ChangeNotifier {
  DriverAuthController({
    DriverAuthHooks? hooks,
  }) : _hooks = hooks ?? const DriverAuthHooks();

  DriverAuthHooks _hooks;

  String _selectedLanguageCode = 'en';
  String get selectedLanguageCode => _selectedLanguageCode;

  DriverCountryCode _selectedCountry = DriverCountryCode.presets.first;
  DriverCountryCode get selectedCountry => _selectedCountry;

  String _phoneNumber = '';
  String get phoneNumber => _phoneNumber;

  bool _acceptedTerms = false;
  bool get acceptedTerms => _acceptedTerms;

  int _resendAfterSeconds = 24;
  int get resendAfterSeconds => _resendAfterSeconds;

  bool _isBusy = false;
  bool get isBusy => _isBusy;

  bool _isVerified = false;
  bool get isVerified => _isVerified;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String? _statusMessage;
  String? get statusMessage => _statusMessage;

  String get formattedPhoneDisplay {
    if (_phoneNumber.length == 10) {
      return '${_selectedCountry.dialCode} '
          '${_phoneNumber.substring(0, 5)} '
          '${_phoneNumber.substring(5)}';
    }
    return '${_selectedCountry.dialCode} $_phoneNumber';
  }

  /// Swap backend hook callbacks at any time without rebuilding routes.
  void attachHooks(DriverAuthHooks hooks) {
    _hooks = hooks;
    notifyListeners();
  }

  void setLanguage(String code) {
    if (_selectedLanguageCode == code) return;
    _selectedLanguageCode = code;
    _errorMessage = null;
    notifyListeners();
  }

  void setCountry(DriverCountryCode country) {
    _selectedCountry = country;
    if (_phoneNumber.length > country.expectedLength) {
      _phoneNumber = _phoneNumber.substring(0, country.expectedLength);
    }
    _errorMessage = null;
    notifyListeners();
  }

  void setPhoneNumber(String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    final maxLen = _selectedCountry.expectedLength;
    _phoneNumber = digits.length > maxLen ? digits.substring(0, maxLen) : digits;
    _errorMessage = null;
    _statusMessage = null;
    notifyListeners();
  }

  void setAcceptedTerms(bool accepted) {
    _acceptedTerms = accepted;
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    notifyListeners();
  }

  Future<bool> confirmLanguage() async {
    _errorMessage = null;
    final hook = _hooks.onLanguageChanged;
    if (hook == null) return true;

    _isBusy = true;
    notifyListeners();
    final res = await hook(_selectedLanguageCode);
    _isBusy = false;
    if (!res.isSuccess) {
      _errorMessage = res.message ?? 'Could not save language selection.';
    }
    notifyListeners();
    return res.isSuccess;
  }

  Future<bool> requestOtp() async {
    if (_phoneNumber.length < _selectedCountry.expectedLength) {
      _errorMessage =
          'Enter a valid ${_selectedCountry.expectedLength}-digit mobile number.';
      notifyListeners();
      return false;
    }
    if (!_acceptedTerms) {
      _errorMessage = 'Please accept the Terms of Service and Privacy Policy.';
      notifyListeners();
      return false;
    }

    _isBusy = true;
    _errorMessage = null;
    _statusMessage = 'Dispatching 6-digit code to $formattedPhoneDisplay';
    notifyListeners();

    final hook = _hooks.onSendOtp;
    final res = hook != null
        ? await hook(_selectedCountry.dialCode, _phoneNumber)
        : const DriverActionResult.ok(
            message: 'Check your SMS messages to continue.',
          );

    _isBusy = false;
    if (res.isSuccess) {
      _resendAfterSeconds = res.resendAfterSeconds;
      _statusMessage = res.message ?? 'Check your SMS messages to continue.';
    } else {
      _statusMessage = null;
      _errorMessage = res.message ?? 'Could not send OTP.';
    }
    notifyListeners();
    return res.isSuccess;
  }

  Future<bool> resendOtp() async {
    _isBusy = true;
    _errorMessage = null;
    notifyListeners();

    final hook = _hooks.onResendOtp ?? _hooks.onSendOtp;
    final res = hook != null
        ? await hook(_selectedCountry.dialCode, _phoneNumber)
        : const DriverActionResult.ok();

    _isBusy = false;
    if (res.isSuccess) {
      _resendAfterSeconds = res.resendAfterSeconds;
    } else {
      _errorMessage = res.message ?? 'Could not resend OTP.';
    }
    notifyListeners();
    return res.isSuccess;
  }

  Future<bool> verifyOtp(String otpCode) async {
    final cleaned = otpCode.replaceAll(RegExp(r'\D'), '');
    if (cleaned.length != 6) {
      _errorMessage = 'Please enter the full 6-digit OTP.';
      notifyListeners();
      return false;
    }

    _isBusy = true;
    _errorMessage = null;
    notifyListeners();

    final hook = _hooks.onVerifyOtp;
    final res = hook != null
        ? await hook(_selectedCountry.dialCode, _phoneNumber, cleaned)
        : const DriverActionResult.ok();

    _isBusy = false;
    _isVerified = res.isSuccess;
    if (!res.isSuccess) {
      _errorMessage = res.message ?? 'Invalid OTP. Please try again.';
    }
    notifyListeners();
    return res.isSuccess;
  }

  void resetVerification() {
    _isVerified = false;
    _errorMessage = null;
    _statusMessage = null;
    notifyListeners();
  }
}
