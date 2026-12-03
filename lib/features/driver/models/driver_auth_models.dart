import 'package:flutter/material.dart';

/// View model for a selectable Driver language option (D02).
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
}

/// View model for a Walkthrough slide (D03).
class DriverWalkthroughSlide {
  const DriverWalkthroughSlide({
    required this.headline,
    required this.subtitle,
    required this.metricLabel,
    required this.metricValue,
    required this.badgeLabel,
    required this.metricIcon,
    required this.badgeIcon,
    this.imageUrl,
  });

  final String headline;
  final String subtitle;
  final String metricLabel;
  final String metricValue;
  final String badgeLabel;
  final IconData metricIcon;
  final IconData badgeIcon;
  final String? imageUrl;
}

/// View model for country calling codes (D04).
class DriverCountryCode {
  const DriverCountryCode({
    required this.dialCode,
    required this.countryName,
    required this.expectedLength,
  });

  final String dialCode;
  final String countryName;
  final int expectedLength;
}
