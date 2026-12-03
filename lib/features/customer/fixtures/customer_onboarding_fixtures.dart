import 'package:loadlink/features/customer/models/customer_auth_models.dart';
import 'package:loadlink/features/customer/models/customer_language_option.dart';

/// Local-only mock fixtures extracted from Stitch Customer onboarding (U01, U02, U04–U06).
class CustomerOnboardingFixtures {
  CustomerOnboardingFixtures._();

  // U01 - Splash
  static const List<CustomerMetricItem> splashMetrics = [
    CustomerMetricItem(value: '15', unit: 'min', label: 'PICKUP SLA'),
    CustomerMetricItem(
      value: '4.9★',
      label: 'RELIABILITY',
      highlightValue: true,
    ),
    CustomerMetricItem(value: '28k+', label: 'FLEETS ON ROAD'),
  ];

  static const List<String> splashStatusPhrases = [
    'CALIBRATING WAYPOINT TELEMATICS...',
    'CONNECTING FLEET NETWORK...',
    'VALIDATING TRANSIT ASSURANCE...',
    'READY FOR FREIGHT DISPATCH...',
  ];

  // U02 - Language Selection (Exact 6 languages and localized labels)
  static const List<CustomerLanguageOption> languages = [
    CustomerLanguageOption(
      code: 'en',
      symbol: 'En',
      nativeName: 'English',
      englishName: 'English',
      description: 'Book freight & manage enterprise transport seamlessly',
      voiceLabel: 'Listen in English',
      ctaLabel: 'CONTINUE / આગળ વધો',
      isDefaultActive: true,
    ),
    CustomerLanguageOption(
      code: 'hi',
      symbol: 'हिं',
      nativeName: 'हिन्दी',
      englishName: 'Hindi',
      description: 'आसानी से माल परिवहन बुक करें',
      voiceLabel: 'हिंदी में सुनें',
      ctaLabel: 'आगे बढ़ें / CONTINUE',
    ),
    CustomerLanguageOption(
      code: 'kn',
      symbol: 'ಕ',
      nativeName: 'ಕನ್ನಡ',
      englishName: 'Kannada',
      description: 'ಸರಕು ಸಾಗಣೆ ವಾಹನಗಳನ್ನು ಸುಲಭವಾಗಿ ಬುಕ್ ಮಾಡಿ',
      voiceLabel: 'ಕನ್ನಡದಲ್ಲಿ ಆಲಿಸಿ',
      ctaLabel: 'ಮುಂದುವರಿಯಿರಿ / CONTINUE',
    ),
    CustomerLanguageOption(
      code: 'ta',
      symbol: 'த',
      nativeName: 'தமிழ்',
      englishName: 'Tamil',
      description: 'சரக்கு லாரிகளை உடனடியாக பதிவு செய்யுங்கள்',
      voiceLabel: 'தமிழில் கேளுங்கள்',
      ctaLabel: 'தொடரவும் / CONTINUE',
    ),
    CustomerLanguageOption(
      code: 'te',
      symbol: 'తె',
      nativeName: 'తెలుగు',
      englishName: 'Telugu',
      description: 'సరుకు రవాణా కోసం వాహనాలను బుక్ చేసుకోండి',
      voiceLabel: 'తెలుగులో వినండి',
      ctaLabel: 'కొనసాగించండి / CONTINUE',
    ),
    CustomerLanguageOption(
      code: 'ml',
      symbol: 'മ',
      nativeName: 'മലയാളം',
      englishName: 'Malayalam',
      description: 'സാധനങ്ങൾ അയക്കാൻ വാഹനം ബുക്ക് ചെയ്യാം',
      voiceLabel: 'മലയാളത്തിൽ കേൾക്കുക',
      ctaLabel: 'തുടരുക / CONTINUE',
    ),
  ];

  // U04 - Country Codes & Network Status
  static const List<CustomerCountryCode> countryCodes = [
    CustomerCountryCode(dialCode: '+91', countryName: 'India', shortCode: 'IN'),
    CustomerCountryCode(dialCode: '+971', countryName: 'UAE', shortCode: 'AE'),
    CustomerCountryCode(
      dialCode: '+65',
      countryName: 'Singapore',
      shortCode: 'SG',
    ),
  ];

  static const List<CustomerMetricItem> networkStatusMetrics = [
    CustomerMetricItem(value: '12k+', label: 'Fleet Units'),
    CustomerMetricItem(value: '45 Sec', label: 'OTP Speed'),
    CustomerMetricItem(value: '100%', label: 'Insured'),
  ];

  // U06 - Profile Setup Mock Defaults (Matching Stitch u06.png)
  static const String defaultFullName = 'Rajesh Sharma';
  static const String defaultEmail = 'rajesh@enterprisefleet.in';
  static const String defaultCompanyName = 'Apex Industrial Spares Ltd.';
  static const String defaultGstin = '29ABCDE1234F1Z5';
  static const String defaultGstVerifiedFeedback =
      'Entity active: Apex Spares, Karnataka Jurisdiction (08/2023)';
  static const String defaultPromoCode = 'WELCOME150';
}
