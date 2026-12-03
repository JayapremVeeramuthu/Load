import 'package:flutter/material.dart';

import '../models/driver_auth_models.dart';

/// Local mock fixtures matching Stitch D01-D05 copy and assets.
class DriverAuthFixtures {
  DriverAuthFixtures._();

  static const String appVersion = 'v1.0.0';
  static const String demoValidOtp = '123456';
  static const int defaultResendSeconds = 24;

  static const String d04BannerImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuCLerpXO1hr7xt3AwlEMLkZGfbtcwVsQBJml5K29dRc5F0pfP2bYyNlD1qVszvSjQ5AC08kxdJkGECyG0VMbIWXglcWb88wQo8oJItrB4nkju9bSdqQFWM7xweKfSuP_28jBfDU_mrB9RRF26_BLovfXdvbpdea44f4VDWJkWK_sf6VPpC5NJ8YEsk4MgmcTLaRw-uFSZELkPTzZkF8H4p1kakA_t4NTuLOtm3iiPs';

  static const String d03Slide1ImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuCCT_V-0DI1w58GCRZvP_LJtMCaAVjUrtA-_zUvjJXCErxT5IRfvBBQZhWqidRdA37kkXXmuW_RInjifkPWfQXP9LMly32IqhXldHY3ojmTFQEAspdW2B29HGdHnzsi2b1IrO4NLCiCPt15IiubBcBd5XAD2QndviMzKWOJuVm0I8MyyTpudpInm_jZdMLLGWoAW112PM9qoHJh6CbcwKQPFPbxLrQq6ISfW_jYwII';

  static const List<DriverLanguageOption> languages = <DriverLanguageOption>[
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

  static const List<DriverWalkthroughSlide>
  walkthroughSlides = <DriverWalkthroughSlide>[
    DriverWalkthroughSlide(
      headline: 'Earn per trip, on your schedule',
      subtitle: 'Accept nearby city & regional loads with transparent payouts.',
      metricLabel: 'Trip #408',
      metricValue: r'+$145.00',
      badgeLabel: 'Instant Pay',
      metricIcon: Icons.payments_rounded,
      badgeIcon: Icons.verified_rounded,
      imageUrl: d03Slide1ImageUrl,
    ),
    DriverWalkthroughSlide(
      headline: 'Smart routes built for cargo',
      subtitle:
          'Turn-by-turn commercial navigation with live dock and gate alerts.',
      metricLabel: 'Hub ETA',
      metricValue: '18 mins',
      badgeLabel: 'Live GPS',
      metricIcon: Icons.route_rounded,
      badgeIcon: Icons.my_location_rounded,
    ),
    DriverWalkthroughSlide(
      headline: 'Fast POD & verified payouts',
      subtitle:
          'Capture proof of delivery in seconds and settle directly to your bank.',
      metricLabel: 'Settlement',
      metricValue: 'Same Day',
      badgeLabel: 'POD Ready',
      metricIcon: Icons.task_alt_rounded,
      badgeIcon: Icons.account_balance_rounded,
    ),
  ];

  static const List<DriverCountryCode> countryCodes = <DriverCountryCode>[
    DriverCountryCode(
      dialCode: '+91',
      countryName: 'India',
      expectedLength: 10,
    ),
    DriverCountryCode(dialCode: '+971', countryName: 'UAE', expectedLength: 9),
    DriverCountryCode(
      dialCode: '+1',
      countryName: 'United States',
      expectedLength: 10,
    ),
  ];
}
