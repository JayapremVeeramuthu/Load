import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Exact Stitch color palette across D01-D05 Driver screens.
class DriverColors {
  DriverColors._();

  // Purple Brand Palette (D02, D04_1740, D05_61f0, D06+)
  static const Color primary = Color(0xFF500088);
  static const Color primaryContainer = Color(0xFF6B21A8);
  static const Color primaryHover = Color(0xFF581C87);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFFDFB7FF);
  static const Color primaryFixed = Color(0xFFF1DBFF);
  static const Color primaryFixedDim = Color(0xFFDFB7FF);
  static const Color onPrimaryFixed = Color(0xFF2D0050);
  static const Color surfaceTint = Color(0xFF803ABD);

  // Purple-tinted light surfaces (D04_1740, D05_61f0)
  static const Color surface = Color(0xFFF8F9FF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFEFF4FF);
  static const Color surfaceContainer = Color(0xFFE5EEFF);
  static const Color surfaceContainerHigh = Color(0xFFDCE9FF);
  static const Color surfaceContainerHighest = Color(0xFFD3E4FE);
  static const Color onSurface = Color(0xFF0B1C30);
  static const Color onSurfaceVariant = Color(0xFF4C4452);
  static const Color outline = Color(0xFF7E7383);
  static const Color outlineVariant = Color(0xFFCFC2D4);
  static const Color borderSubtle = Color(0xFFE2E8F0);

  // Executive Navy & Amber Accents (D01, D02 CTA, D03)
  static const Color navyPrimary = Color(0xFF002337);
  static const Color navyContainer = Color(0xFF0B3954);
  static const Color slateSurface = Color(0xFFF7F9FB);
  static const Color slateContainerLow = Color(0xFFF2F4F6);
  static const Color slateContainer = Color(0xFFECEEF0);
  static const Color slateContainerHigh = Color(0xFFE6E8EA);
  static const Color slateContainerHighest = Color(0xFFE0E3E5);
  static const Color slateOnSurface = Color(0xFF191C1E);
  static const Color slateOnSurfaceVariant = Color(0xFF42474D);

  // Safety Amber / Orange
  static const Color secondaryAmber = Color(0xFFFEA619);
  static const Color secondaryOrange = Color(0xFFFE932C);
  static const Color secondaryFixed = Color(0xFFFFDDB8);
  static const Color onSecondaryFixed = Color(0xFF2A1700);

  // Emerald / Online / Instant Pay
  static const Color emerald = Color(0xFF10B981);
  static const Color emeraldSoft = Color(0xFFECFDF5);
  static const Color emeraldText = Color(0xFF065F46);
  static const Color tertiaryFixed = Color(0xFF6FFBBE);
  static const Color onTertiaryFixed = Color(0xFF002113);
  static const Color amberSoft = Color(0xFFFFFBEB);
  static const Color amberText = Color(0xFF92400E);

  // Error / SOS
  static const Color sosCrimson = Color(0xFFDC2626);
  static const Color sosSoft = Color(0xFFFEF2F2);
  static const Color sosText = Color(0xFF991B1B);
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);
}

/// Spacing and corner radius tokens from Stitch Tailwind config.
class DriverSpacing {
  DriverSpacing._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;

  static const double s1 = 4.0;
  static const double s2 = 8.0;
  static const double s3 = 12.0;
  static const double s4 = 16.0;
  static const double s5 = 20.0;
  static const double s6 = 24.0;

  static const double radiusSm = 2.0;
  static const double radiusLg = 4.0;
  static const double radiusXl = 8.0;
  static const double radiusCard = 12.0;
  static const double minTouchHeight = 56.0;
}

/// Stitch typography pairing Hanken Grotesk headlines with Manrope body/labels.
class DriverTypography {
  DriverTypography._();

  static const List<FontFeature> tabularFigures = <FontFeature>[
    FontFeature.tabularFigures(),
  ];

  static TextStyle displayLgMobile({Color color = DriverColors.onSurface}) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      height: 38 / 32,
      letterSpacing: -0.64,
      color: color,
    );
  }

  static TextStyle headlineLg({Color color = DriverColors.onSurface}) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      height: 34 / 28,
      letterSpacing: -0.42,
      color: color,
    );
  }

  static TextStyle headlineMd({Color color = DriverColors.onSurface}) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      height: 28 / 22,
      letterSpacing: -0.22,
      color: color,
    );
  }

  static TextStyle headlineSm({Color color = DriverColors.onSurface}) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 24 / 18,
      color: color,
    );
  }

  static TextStyle bodyLg({Color color = DriverColors.onSurface}) {
    return GoogleFonts.manrope(
      fontSize: 18,
      fontWeight: FontWeight.w500,
      height: 26 / 18,
      color: color,
    );
  }

  static TextStyle bodyMd({Color color = DriverColors.onSurfaceVariant}) {
    return GoogleFonts.manrope(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 24 / 16,
      color: color,
    );
  }

  static TextStyle labelLg({Color color = DriverColors.onSurface}) {
    return GoogleFonts.manrope(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      height: 20 / 16,
      letterSpacing: 0.16,
      color: color,
    );
  }

  static TextStyle labelMd({Color color = DriverColors.onSurfaceVariant}) {
    return GoogleFonts.manrope(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 18 / 14,
      letterSpacing: 0.28,
      color: color,
    );
  }

  static TextStyle labelSm({Color color = DriverColors.onSurfaceVariant}) {
    return GoogleFonts.manrope(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      height: 16 / 12,
      letterSpacing: 0.48,
      color: color,
    );
  }
}

class DriverTheme {
  DriverTheme._();

  static ThemeData get light {
    const colorScheme = ColorScheme.light(
      primary: DriverColors.primary,
      onPrimary: DriverColors.onPrimary,
      primaryContainer: DriverColors.primaryContainer,
      onPrimaryContainer: DriverColors.onPrimaryContainer,
      secondary: DriverColors.secondaryAmber,
      onSecondary: DriverColors.onSecondaryFixed,
      secondaryContainer: DriverColors.secondaryAmber,
      error: DriverColors.error,
      onError: Colors.white,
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
      textTheme: GoogleFonts.manropeTextTheme().copyWith(
        displayLarge: DriverTypography.displayLgMobile(),
        headlineLarge: DriverTypography.headlineLg(),
        headlineMedium: DriverTypography.headlineMd(),
        headlineSmall: DriverTypography.headlineSm(),
        bodyLarge: DriverTypography.bodyLg(),
        bodyMedium: DriverTypography.bodyMd(),
        labelLarge: DriverTypography.labelLg(),
        labelMedium: DriverTypography.labelMd(),
        labelSmall: DriverTypography.labelSm(),
      ),
    );
  }
}
