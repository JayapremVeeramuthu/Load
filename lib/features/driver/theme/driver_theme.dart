import 'dart:ui' show FontFeature;

import 'package:flutter/material.dart';

/// Executive Fleet & Logistics color tokens extracted from the Stitch Driver design.
class DriverColors {
  DriverColors._();

  static const Color surface = Color(0xFFF7F9FB);
  static const Color surfaceBright = Color(0xFFF7F9FB);
  static const Color surfaceDim = Color(0xFFD8DADC);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF2F4F6);
  static const Color surfaceContainer = Color(0xFFECEEF0);
  static const Color surfaceContainerHigh = Color(0xFFE6E8EA);
  static const Color surfaceContainerHighest = Color(0xFFE0E3E5);

  static const Color primary = Color(0xFF002337);
  static const Color primaryContainer = Color(0xFF0B3954);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF7DA3C2);
  static const Color primaryFixed = Color(0xFFCAE6FF);
  static const Color primaryFixedDim = Color(0xFFA4CBEC);
  static const Color onPrimaryFixed = Color(0xFF001E30);
  static const Color onPrimaryFixedVariant = Color(0xFF224A66);

  static const Color secondary = Color(0xFF855300);
  static const Color secondaryContainer = Color(0xFFFEA619);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryFixed = Color(0xFFFFDDB8);
  static const Color onSecondaryFixed = Color(0xFF2A1700);
  static const Color onSecondaryContainer = Color(0xFF684000);

  static const Color tertiary = Color(0xFF002617);
  static const Color tertiaryContainer = Color(0xFF003E28);
  static const Color onTertiaryContainer = Color(0xFF00B47D);
  static const Color tertiaryFixed = Color(0xFF6FFBBE);
  static const Color onTertiaryFixed = Color(0xFF002113);

  static const Color surfaceTint = Color(0xFF3C627F);
  static const Color onSurface = Color(0xFF191C1E);
  static const Color onSurfaceVariant = Color(0xFF42474D);
  static const Color outline = Color(0xFF72787E);
  static const Color outlineVariant = Color(0xFFC2C7CE);
  static const Color borderSubtle = Color(0xFFE2E8F0);

  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);
}

/// Spacing & shape tokens matching Stitch `designMd`.
class DriverSpacing {
  DriverSpacing._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;

  static const double radiusSm = 4.0;
  static const double radiusMd = 6.0;
  static const double radiusLg = 8.0;
  static const double radiusXl = 12.0;
  static const double minTouchHeight = 56.0;
}

/// Typography tokens pairing Hanken Grotesk headlines with Manrope body copy.
class DriverTypography {
  DriverTypography._();

  static const String headlineFamily = 'Hanken Grotesk';
  static const String bodyFamily = 'Manrope';
  static const List<String> fallbackFonts = <String>[
    'Inter',
    'Roboto',
    'sans-serif',
  ];

  static const List<FontFeature> tabularFigures = <FontFeature>[
    FontFeature.tabularFigures(),
  ];

  static const TextStyle displayLgMobile = TextStyle(
    fontFamily: headlineFamily,
    fontFamilyFallback: fallbackFonts,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 38 / 32,
    letterSpacing: -0.64,
    color: DriverColors.onSurface,
  );

  static const TextStyle headlineLg = TextStyle(
    fontFamily: headlineFamily,
    fontFamilyFallback: fallbackFonts,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 34 / 28,
    letterSpacing: -0.42,
    color: DriverColors.onSurface,
  );

  static const TextStyle headlineMd = TextStyle(
    fontFamily: headlineFamily,
    fontFamilyFallback: fallbackFonts,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 28 / 22,
    letterSpacing: -0.22,
    color: DriverColors.onSurface,
  );

  static const TextStyle headlineSm = TextStyle(
    fontFamily: headlineFamily,
    fontFamilyFallback: fallbackFonts,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
    color: DriverColors.onSurface,
  );

  static const TextStyle bodyLg = TextStyle(
    fontFamily: bodyFamily,
    fontFamilyFallback: fallbackFonts,
    fontSize: 18,
    fontWeight: FontWeight.w500,
    height: 26 / 18,
    color: DriverColors.onSurface,
  );

  static const TextStyle bodyMd = TextStyle(
    fontFamily: bodyFamily,
    fontFamilyFallback: fallbackFonts,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    color: DriverColors.onSurfaceVariant,
  );

  static const TextStyle labelLg = TextStyle(
    fontFamily: bodyFamily,
    fontFamilyFallback: fallbackFonts,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 20 / 16,
    letterSpacing: 0.16,
    color: DriverColors.onSurface,
  );

  static const TextStyle labelMd = TextStyle(
    fontFamily: bodyFamily,
    fontFamilyFallback: fallbackFonts,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 18 / 14,
    letterSpacing: 0.28,
    color: DriverColors.onSurfaceVariant,
  );

  static const TextStyle labelSm = TextStyle(
    fontFamily: bodyFamily,
    fontFamilyFallback: fallbackFonts,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 16 / 12,
    letterSpacing: 0.48,
    color: DriverColors.onSurfaceVariant,
  );
}

class DriverTheme {
  DriverTheme._();

  static ThemeData get light {
    const colorScheme = ColorScheme.light(
      primary: DriverColors.primary,
      onPrimary: DriverColors.onPrimary,
      primaryContainer: DriverColors.primaryContainer,
      onPrimaryContainer: DriverColors.onPrimaryContainer,
      secondary: DriverColors.secondary,
      onSecondary: DriverColors.onSecondary,
      secondaryContainer: DriverColors.secondaryContainer,
      onSecondaryContainer: DriverColors.onSecondaryContainer,
      tertiary: DriverColors.tertiary,
      tertiaryContainer: DriverColors.tertiaryContainer,
      onTertiaryContainer: DriverColors.onTertiaryContainer,
      error: DriverColors.error,
      onError: DriverColors.onError,
      errorContainer: DriverColors.errorContainer,
      onErrorContainer: DriverColors.onErrorContainer,
      surface: DriverColors.surface,
      onSurface: DriverColors.onSurface,
      onSurfaceVariant: DriverColors.onSurfaceVariant,
      outline: DriverColors.outline,
      outlineVariant: DriverColors.outlineVariant,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: DriverColors.surface,
      fontFamily: DriverTypography.bodyFamily,
      textTheme: const TextTheme(
        displayLarge: DriverTypography.displayLgMobile,
        headlineLarge: DriverTypography.headlineLg,
        headlineMedium: DriverTypography.headlineMd,
        headlineSmall: DriverTypography.headlineSm,
        bodyLarge: DriverTypography.bodyLg,
        bodyMedium: DriverTypography.bodyMd,
        labelLarge: DriverTypography.labelLg,
        labelMedium: DriverTypography.labelMd,
        labelSmall: DriverTypography.labelSm,
      ),
    );
  }
}
