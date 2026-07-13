import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const bg = Color(0xFFF8F4EF);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceWarm = Color(0xFFFCF8F2);
  static const primary = Color(0xFF2D7D7A);
  static const primaryHover = Color(0xFF246663);
  static const primaryLight = Color(0xFFE8F3F2);
  static const secondary = Color(0xFFC97A54);
  static const secondaryLight = Color(0xFFFDF0EA);
  static const accentGold = Color(0xFFC9A96E);
  static const accentGoldLight = Color(0xFFFBF4E8);
  static const textPrimary = Color(0xFF1C1814);
  static const textSecondary = Color(0xFF7A6E64);
  static const textTertiary = Color(0xFFB0A49A);
  static const textOnPrimary = Color(0xFFFFFCF8);
  static const error = Color(0xFFC95A4E);
  static const errorLight = Color(0xFFFDEEEB);
  static const glassBg = Color(0xE6FFFFFF);
  static const glassBorder = Color(0x1A1C1814);
  static const shadow = Color(0x1A1C1814);
  static const shadowGold = Color(0x1AC9A96E);
  static const shimmerBase = Color(0xFFEEE8E2);
  static const shimmerHigh = Color(0xFFF8F4EF);
  static const overlay = Color(0x401C1814);

  static const darkBg = Color(0xFF12100E);
  static const darkSurface = Color(0xFF1C1A18);
  static const darkSurfaceWarm = Color(0xFF1E1C19);
  static const darkPrimary = Color(0xFF3DAAA6);
  static const darkPrimaryHover = Color(0xFF4CBFBB);
  static const darkPrimaryLight = Color(0xFF1A3A39);
  static const darkSecondary = Color(0xFFE8986F);
  static const darkGold = Color(0xFFD4B87A);
  static const darkTextPrimary = Color(0xFFEAE2D9);
  static const darkTextSecondary = Color(0xFF9C8E82);
  static const darkTextTertiary = Color(0xFF6B6058);
  static const darkTextOnPrimary = Color(0xFF12100E);
  static const darkError = Color(0xFFFF7B6B);
  static const darkErrorLight = Color(0xFF3D1F1C);
  static const darkGlassBg = Color(0xE61C1A18);
  static const darkGlassBorder = Color(0x1AEAE2D9);
  static const darkShadow = Color(0x40000000);
  static const darkShimmerBase = Color(0xFF2A2622);
  static const darkShimmerHigh = Color(0xFF1C1A18);
}

class RadiusTokens {
  RadiusTokens._();
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;
  static const pill = 100.0;
}

class SpaceTokens {
  SpaceTokens._();
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;
  static const xxxl = 32.0;
  static const xl4 = 40.0;
  static const xl5 = 48.0;
}

class AppTypography {
  AppTypography._();

  static TextStyle get displayLarge => GoogleFonts.plusJakartaSans(
    fontSize: 42,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.8,
    height: 1.05,
    color: AppColors.textPrimary,
  );

  static TextStyle get headingLarge => GoogleFonts.plusJakartaSans(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.1,
    color: AppColors.textPrimary,
  );

  static TextStyle get headingMedium => GoogleFonts.plusJakartaSans(
    fontSize: 26,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    height: 1.15,
    color: AppColors.textPrimary,
  );

  static TextStyle get headingSmall => GoogleFonts.plusJakartaSans(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    height: 1.2,
    color: AppColors.textPrimary,
  );

  static TextStyle get titleLarge => GoogleFonts.inter(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
    height: 1.25,
    color: AppColors.textPrimary,
  );

  static TextStyle get titleMedium => GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textPrimary,
  );

  static TextStyle get bodyLarge => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.55,
    color: AppColors.textPrimary,
  );

  static TextStyle get bodyMedium => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  static TextStyle get bodySmall => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: AppColors.textSecondary,
  );

  static TextStyle get labelLarge => GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.2,
    height: 1.2,
    color: AppColors.textPrimary,
  );

  static TextStyle get labelSmall => GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.2,
    color: AppColors.textTertiary,
  );

  static TextStyle get caption => GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.3,
    height: 1.3,
    color: AppColors.textTertiary,
  );
}

class AppShadows {
  AppShadows._();

  static List<BoxShadow> get card => [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get cardElevated => [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> get button => [
    BoxShadow(
      color: AppColors.primary.withValues(alpha: 0.25),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get glowGold => [
    BoxShadow(
      color: AppColors.shadowGold,
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];
}

extension ThemeColorsX on BuildContext {
  Color get colorBg => Theme.of(this).brightness == Brightness.dark ? AppColors.darkBg : AppColors.bg;
  Color get colorSurface => Theme.of(this).brightness == Brightness.dark ? AppColors.darkSurface : AppColors.surface;
  Color get colorPrimary => Theme.of(this).brightness == Brightness.dark ? AppColors.darkPrimary : AppColors.primary;
  Color get colorPrimaryHover => Theme.of(this).brightness == Brightness.dark ? AppColors.darkPrimaryHover : AppColors.primaryHover;
  Color get colorPrimaryLight => Theme.of(this).brightness == Brightness.dark ? AppColors.darkPrimaryLight : AppColors.primaryLight;
  Color get colorSecondary => Theme.of(this).brightness == Brightness.dark ? AppColors.darkSecondary : AppColors.secondary;
  Color get colorTextPrimary => Theme.of(this).brightness == Brightness.dark ? AppColors.darkTextPrimary : AppColors.textPrimary;
  Color get colorTextSecondary => Theme.of(this).brightness == Brightness.dark ? AppColors.darkTextSecondary : AppColors.textSecondary;
  Color get colorTextTertiary => Theme.of(this).brightness == Brightness.dark ? AppColors.darkTextTertiary : AppColors.textTertiary;
  Color get colorTextOnPrimary => Theme.of(this).brightness == Brightness.dark ? AppColors.darkTextOnPrimary : AppColors.textOnPrimary;
  Color get colorError => Theme.of(this).brightness == Brightness.dark ? AppColors.darkError : AppColors.error;
  Color get colorErrorLight => Theme.of(this).brightness == Brightness.dark ? AppColors.darkErrorLight : AppColors.errorLight;
  Color get colorGlassBorder => Theme.of(this).brightness == Brightness.dark ? AppColors.darkGlassBorder : AppColors.glassBorder;
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final colorScheme = ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      tertiary: AppColors.accentGold,
      surface: AppColors.surface,
      error: AppColors.error,
      onPrimary: AppColors.textOnPrimary,
      onSecondary: AppColors.textOnPrimary,
      onSurface: AppColors.textPrimary,
      onError: AppColors.textOnPrimary,
    );

    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: colorScheme,
      textTheme: TextTheme(
        displayLarge: AppTypography.displayLarge,
        displayMedium: AppTypography.headingLarge,
        displaySmall: AppTypography.headingMedium,
        headlineLarge: AppTypography.headingSmall,
        headlineMedium: AppTypography.titleLarge,
        headlineSmall: AppTypography.titleMedium,
        bodyLarge: AppTypography.bodyLarge,
        bodyMedium: AppTypography.bodyMedium,
        bodySmall: AppTypography.bodySmall,
        labelLarge: AppTypography.labelLarge,
        labelSmall: AppTypography.labelSmall,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: AppTypography.titleMedium,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        elevation: 8,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textTertiary,
        type: BottomNavigationBarType.fixed,
        landscapeLayout: BottomNavigationBarLandscapeLayout.linear,
        selectedLabelStyle: AppTypography.labelSmall.copyWith(
          color: AppColors.primary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textOnPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: SpaceTokens.xxl, vertical: SpaceTokens.lg),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(RadiusTokens.md)),
        ),
      ),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.dark(
      primary: AppColors.darkPrimary,
      secondary: AppColors.darkSecondary,
      tertiary: AppColors.darkGold,
      surface: AppColors.darkSurface,
      error: AppColors.darkError,
      onPrimary: AppColors.darkTextOnPrimary,
      onSecondary: AppColors.darkTextOnPrimary,
      onSurface: AppColors.darkTextPrimary,
      onError: AppColors.darkTextOnPrimary,
    );

    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBg,
      colorScheme: colorScheme,
      textTheme: TextTheme(
        displayLarge: GoogleFonts.plusJakartaSans(
          fontSize: 42, fontWeight: FontWeight.w700,
          letterSpacing: -0.8, height: 1.05,
          color: AppColors.darkTextPrimary,
        ),
        displayMedium: GoogleFonts.plusJakartaSans(
          fontSize: 32, fontWeight: FontWeight.w700,
          letterSpacing: -0.5, height: 1.1,
          color: AppColors.darkTextPrimary,
        ),
        displaySmall: GoogleFonts.plusJakartaSans(
          fontSize: 26, fontWeight: FontWeight.w600,
          letterSpacing: -0.3, height: 1.15,
          color: AppColors.darkTextPrimary,
        ),
        headlineLarge: GoogleFonts.plusJakartaSans(
          fontSize: 20, fontWeight: FontWeight.w600,
          letterSpacing: -0.2, height: 1.2,
          color: AppColors.darkTextPrimary,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: 17, fontWeight: FontWeight.w600,
          letterSpacing: -0.1, height: 1.25,
          color: AppColors.darkTextPrimary,
        ),
        headlineSmall: GoogleFonts.inter(
          fontSize: 15, fontWeight: FontWeight.w600,
          height: 1.3, color: AppColors.darkTextPrimary,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16, fontWeight: FontWeight.w400,
          height: 1.55, color: AppColors.darkTextPrimary,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14, fontWeight: FontWeight.w400,
          height: 1.5, color: AppColors.darkTextPrimary,
        ),
        bodySmall: GoogleFonts.inter(
          fontSize: 12, fontWeight: FontWeight.w400,
          height: 1.4, color: AppColors.darkTextSecondary,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: 13, fontWeight: FontWeight.w600,
          letterSpacing: 0.2, height: 1.2,
          color: AppColors.darkTextPrimary,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: 11, fontWeight: FontWeight.w500,
          letterSpacing: 0.5, height: 1.2,
          color: AppColors.darkTextTertiary,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.darkTextPrimary),
        titleTextStyle: GoogleFonts.inter(
          fontSize: 15, fontWeight: FontWeight.w600,
          height: 1.3, color: AppColors.darkTextPrimary,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkSurface,
        elevation: 8,
        selectedItemColor: AppColors.darkPrimary,
        unselectedItemColor: AppColors.darkTextTertiary,
        type: BottomNavigationBarType.fixed,
        landscapeLayout: BottomNavigationBarLandscapeLayout.linear,
        selectedLabelStyle: GoogleFonts.inter(
          fontSize: 11, fontWeight: FontWeight.w500,
          letterSpacing: 0.5, height: 1.2,
          color: AppColors.darkPrimary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkPrimary,
          foregroundColor: AppColors.darkTextOnPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: SpaceTokens.xxl, vertical: SpaceTokens.lg),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(RadiusTokens.md)),
        ),
      ),
    );
  }
}
