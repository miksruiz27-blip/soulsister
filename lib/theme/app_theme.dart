import 'package:flutter/material.dart';

class TelemetryColors {
  // Primary Palette
  static const Color primary = Color(0xFF006269);
  static const Color primaryContainer = Color(0xFF0D7C85);
  static const Color onPrimaryContainer = Color(0xFFDBFBFF);
  static const Color primaryFixed = Color(0xFF98F1FA);
  static const Color onPrimaryFixed = Color(0xFF002023);
  static const Color primaryFixedDim = Color(0xFF7CD4DE);
  static const Color onPrimaryFixedVariant = Color(0xFF004F55);

  // Background & Surface Palette (Light)
  static const Color background = Color(0xFFF6FAFA);
  static const Color onBackground = Color(0xFF181C1D);
  static const Color surface = Color(0xFFF6FAFA);
  static const Color surfaceContainer = Color(0xFFEBEEEF);
  static const Color surfaceContainerHigh = Color(0xFFE5E9E9);
  static const Color surfaceTint = Color(0xFF006971);
  static const Color surfaceContainerHighest = Color(0xFFDFE3E3);
  static const Color surfaceContainerLow = Color(0xFFF1F4F4);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFDFE3E3);
  static const Color onSurface = Color(0xFF181C1D);
  static const Color onSurfaceVariant = Color(0xFF3E494A);
  static const Color surfaceGray = Color(0xFFF4F7F7);

  // Dark OLED Palette
  static const Color darkBackground = Color(0xFF0B1314);
  static const Color darkOnBackground = Color(0xFFEEF1F2);
  static const Color darkSurface = Color(0xFF121C1D);
  static const Color darkSurfaceContainer = Color(0xFF1B282A);
  static const Color darkSurfaceContainerHigh = Color(0xFF243336);
  static const Color darkSurfaceContainerLowest = Color(0xFF152224);
  static const Color darkSurfaceVariant = Color(0xFF263638);
  static const Color darkOnSurface = Color(0xFFEEF1F2);
  static const Color darkOnSurfaceVariant = Color(0xFFA0B2B4);
  static const Color darkCardShadow = Color.fromRGBO(0, 0, 0, 0.4);

  // Status & Outline
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);
  static const Color outline = Color(0xFF6E797A);
  static const Color outlineVariant = Color(0xFFBDC9CA);
  static const Color tertiary = Color(0xFF585857);
  static const Color tertiaryContainer = Color(0xFF717070);
  static const Color secondary = Color(0xFF5B5F5F);

  // Card Shadow Color
  static const Color cardShadow = Color.fromRGBO(13, 124, 133, 0.08);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: TelemetryColors.background,
      fontFamily: 'Hanken Grotesk',
      colorScheme: const ColorScheme.light(
        primary: TelemetryColors.primary,
        onPrimary: Colors.white,
        primaryContainer: TelemetryColors.primaryContainer,
        onPrimaryContainer: TelemetryColors.onPrimaryContainer,
        secondary: TelemetryColors.secondary,
        surface: TelemetryColors.surface,
        onSurface: TelemetryColors.onSurface,
        onSurfaceVariant: TelemetryColors.onSurfaceVariant,
        error: TelemetryColors.error,
        outline: TelemetryColors.outline,
        outlineVariant: TelemetryColors.outlineVariant,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: TelemetryColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: TelemetryColors.primary),
        titleTextStyle: TextStyle(
          color: TelemetryColors.primary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          fontFamily: 'Hanken Grotesk',
        ),
      ),
      cardTheme: CardThemeData(
        color: TelemetryColors.surfaceContainerLowest,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.0),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: TelemetryColors.darkBackground,
      fontFamily: 'Hanken Grotesk',
      colorScheme: const ColorScheme.dark(
        primary: TelemetryColors.primaryFixed,
        onPrimary: TelemetryColors.onPrimaryFixed,
        primaryContainer: TelemetryColors.primaryContainer,
        onPrimaryContainer: TelemetryColors.onPrimaryContainer,
        secondary: TelemetryColors.primaryFixedDim,
        surface: TelemetryColors.darkSurface,
        onSurface: TelemetryColors.darkOnSurface,
        onSurfaceVariant: TelemetryColors.darkOnSurfaceVariant,
        error: TelemetryColors.error,
        outline: TelemetryColors.outline,
        outlineVariant: TelemetryColors.darkSurfaceVariant,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: TelemetryColors.darkBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: TelemetryColors.primaryFixed),
        titleTextStyle: TextStyle(
          color: TelemetryColors.primaryFixed,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          fontFamily: 'Hanken Grotesk',
        ),
      ),
      cardTheme: CardThemeData(
        color: TelemetryColors.darkSurfaceContainerLowest,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.0),
        ),
      ),
    );
  }
}
