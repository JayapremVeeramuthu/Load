import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loadlink/features/customer/constants/customer_colors.dart';

/// Typography scale matching Stitch Hanken Grotesk (display/headline) & Manrope (body/label).
class CustomerTypography {
  CustomerTypography._();

  static TextStyle displayLgMobile({
    Color color = CustomerColors.onSurface,
    FontWeight fontWeight = FontWeight.w700,
  }) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 32,
      height: 38 / 32,
      letterSpacing: -0.64,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle headlineLg({
    Color color = CustomerColors.onSurface,
    FontWeight fontWeight = FontWeight.w700,
  }) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 28,
      height: 34 / 28,
      letterSpacing: -0.42,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle headlineMd({
    Color color = CustomerColors.onSurface,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 22,
      height: 28 / 22,
      letterSpacing: -0.22,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle headlineSm({
    Color color = CustomerColors.onSurface,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 18,
      height: 24 / 18,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle bodyLg({
    Color color = CustomerColors.onSurface,
    FontWeight fontWeight = FontWeight.w500,
  }) {
    return GoogleFonts.manrope(
      fontSize: 18,
      height: 26 / 18,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle bodyMd({
    Color color = CustomerColors.onSurface,
    FontWeight fontWeight = FontWeight.w400,
  }) {
    return GoogleFonts.manrope(
      fontSize: 16,
      height: 24 / 16,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle bodySm({
    Color color = CustomerColors.textMuted,
    FontWeight fontWeight = FontWeight.w400,
  }) {
    return GoogleFonts.manrope(
      fontSize: 14,
      height: 20 / 14,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle labelLg({
    Color color = CustomerColors.onSurface,
    FontWeight fontWeight = FontWeight.w600,
    double letterSpacing = 0.16,
  }) {
    return GoogleFonts.manrope(
      fontSize: 16,
      height: 20 / 16,
      letterSpacing: letterSpacing,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle labelMd({
    Color color = CustomerColors.onSurface,
    FontWeight fontWeight = FontWeight.w600,
    double letterSpacing = 0.28,
  }) {
    return GoogleFonts.manrope(
      fontSize: 14,
      height: 18 / 14,
      letterSpacing: letterSpacing,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle labelSm({
    Color color = CustomerColors.textMuted,
    FontWeight fontWeight = FontWeight.w700,
    double letterSpacing = 0.48,
  }) {
    return GoogleFonts.manrope(
      fontSize: 12,
      height: 16 / 12,
      letterSpacing: letterSpacing,
      fontWeight: fontWeight,
      color: color,
    );
  }
}
