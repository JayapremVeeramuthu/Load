import 'package:flutter/foundation.dart';

import '../fixtures/driver_auth_fixtures.dart';
import '../models/driver_auth_models.dart';

/// Pure-local UI state controller for the Driver D01-D05 flow.
///
/// Uses local simulated delays and fixtures only—no backend, network calls,
/// or real credentials are stored or transmitted.
class DriverAuthController extends ChangeNotifier {
  DriverAuthController({
    this.simulatedDelay = const Duration(milliseconds: 350),
  });

  final Duration simulatedDelay;

  String _selectedLanguageCode = 'en';
  String get selectedLanguageCode => _selectedLanguageCode;

  DriverCountryCode _selectedCountry = DriverAuthFixtures.countryCodes.first;
  DriverCountryCode get selectedCountry => _selectedCountry;

  String _phoneNumber = '';
  String get phoneNumber => _phoneNumber;

  bool _acceptedTerms = false;
  bool get acceptedTerms => _acceptedTerms;

  bool _isBusy = false;
  bool get isBusy => _isBusy;

  bool _isVerified = false;
  bool get isVerified => _isVerified;

  String? _statusMessage;
  String? get statusMessage => _statusMessage;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String get formattedPhoneDisplay {
    if (_phoneNumber.length == 10) {
      return '${_selectedCountry.dialCode} '
          '${_phoneNumber.substring(0, 5)} '
          '${_phoneNumber.substring(5)}';
    }
    return '${_selectedCountry.dialCode} $_phoneNumber';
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
    _phoneNumber = digits.length > maxLen
        ? digits.substring(0, maxLen)
        : digits;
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

  Future<bool> sendOtp() async {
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

    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }

    _isBusy = false;
    _statusMessage = 'Check your SMS messages to continue.';
    notifyListeners();
    return true;
  }

  Future<bool> resendOtp() async {
    _isBusy = true;
    _errorMessage = null;
    notifyListeners();

    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }

    _isBusy = false;
    notifyListeners();
    return true;
  }

  Future<bool> verifyOtp(String otpCode) async {
    final cleaned = otpCode.replaceAll(RegExp(r'\D'), '');
    if (cleaned.length != 6) {
      _errorMessage = 'Please enter the 6-digit OTP.';
      notifyListeners();
      return false;
    }

    _isBusy = true;
    _errorMessage = null;
    notifyListeners();

    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }

    _isBusy = false;
    _isVerified = true;
    notifyListeners();
    return true;
  }

  void resetSession() {
    _isVerified = false;
    _statusMessage = null;
    _errorMessage = null;
    notifyListeners();
  }
}
