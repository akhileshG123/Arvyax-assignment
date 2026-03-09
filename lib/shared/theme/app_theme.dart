import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // Color Tokens
  static const Color _primaryLight = Color(0xFF1A1A2E);
  static const Color _accentLight = Color(0xFF7C6EAA);
  static const Color _bgLight = Color(0xFFF8F7F5);
  static const Color _surfaceLight = Color(0xFFFFFFFF);
  static const Color _onSurfaceLight = Color(0xFF1A1A2E);
  static const Color _subtleLight = Color(0xFF8A8A9A);
  static const Color _borderLight = Color(0xFFE8E8F0);
  static const Color _tagFocusColor = Color(0xFF2D5016);
  static const Color _tagCalmColor = Color(0xFF0E4D6E);
  static const Color _tagSleepColor = Color(0xFF1A1040);
  static const Color _tagResetColor = Color(0xFF8B4513);

  static const Color _primaryDark = Color(0xFFE8E0FF);
  static const Color _accentDark = Color(0xFF9D8FD4);
  static const Color _bgDark = Color(0xFF0E0E18);
  static const Color _surfaceDark = Color(0xFF1A1A2A);
  static const Color _onSurfaceDark = Color(0xFFE8E0FF);
  static const Color _subtleDark = Color(0xFF8A8AAA);
  static const Color _borderDark = Color(0xFF2A2A3A);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: _primaryLight,
        secondary: _accentLight,
        surface: _surfaceLight,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: _onSurfaceLight,
      ),
      scaffoldBackgroundColor: _bgLight,
      textTheme: _buildTextTheme(isDark: false),
      appBarTheme: AppBarTheme(
        backgroundColor: _bgLight,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        iconTheme: const IconThemeData(color: _primaryLight),
        titleTextStyle: GoogleFonts.inter(
          color: _primaryLight,
          fontSize: 17,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: _surfaceLight,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: _borderLight, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surfaceLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _accentLight, width: 1.5),
        ),
        hintStyle: GoogleFonts.inter(color: _subtleLight, fontSize: 15),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      extensions: const [
        AppColors(
          primary: _primaryLight,
          accent: _accentLight,
          background: _bgLight,
          surface: _surfaceLight,
          onSurface: _onSurfaceLight,
          subtle: _subtleLight,
          border: _borderLight,
        ),
      ],
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: _primaryDark,
        secondary: _accentDark,
        surface: _surfaceDark,
        onPrimary: _bgDark,
        onSecondary: _bgDark,
        onSurface: _onSurfaceDark,
      ),
      scaffoldBackgroundColor: _bgDark,
      textTheme: _buildTextTheme(isDark: true),
      appBarTheme: AppBarTheme(
        backgroundColor: _bgDark,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        iconTheme: const IconThemeData(color: _primaryDark),
        titleTextStyle: GoogleFonts.inter(
          color: _primaryDark,
          fontSize: 17,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: _surfaceDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: _borderDark, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surfaceDark,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _borderDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _borderDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _accentDark, width: 1.5),
        ),
        hintStyle: GoogleFonts.inter(color: _subtleDark, fontSize: 15),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      extensions: const [
        AppColors(
          primary: _primaryDark,
          accent: _accentDark,
          background: _bgDark,
          surface: _surfaceDark,
          onSurface: _onSurfaceDark,
          subtle: _subtleDark,
          border: _borderDark,
        ),
      ],
    );
  }

  static TextTheme _buildTextTheme({required bool isDark}) {
    final baseColor = isDark ? _onSurfaceDark : _onSurfaceLight;
    final subtleColor = isDark ? _subtleDark : _subtleLight;
    return TextTheme(
      headlineLarge: GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: baseColor,
        letterSpacing: -0.8,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: baseColor,
        letterSpacing: -0.5,
      ),
      headlineSmall: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: baseColor,
        letterSpacing: -0.3,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: baseColor,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: baseColor,
        height: 1.6,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: baseColor,
        height: 1.5,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: subtleColor,
        height: 1.4,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: subtleColor,
        letterSpacing: 0.5,
      ),
    );
  }

  static Color tagColor(String tag) {
    switch (tag) {
      case 'Focus':
        return _tagFocusColor;
      case 'Calm':
        return _tagCalmColor;
      case 'Sleep':
        return _tagSleepColor;
      case 'Reset':
        return _tagResetColor;
      default:
        return _accentLight;
    }
  }
}

class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primary,
    required this.accent,
    required this.background,
    required this.surface,
    required this.onSurface,
    required this.subtle,
    required this.border,
  });

  final Color primary;
  final Color accent;
  final Color background;
  final Color surface;
  final Color onSurface;
  final Color subtle;
  final Color border;

  @override
  ThemeExtension<AppColors> copyWith({
    Color? primary,
    Color? accent,
    Color? background,
    Color? surface,
    Color? onSurface,
    Color? subtle,
    Color? border,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      accent: accent ?? this.accent,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      subtle: subtle ?? this.subtle,
      border: border ?? this.border,
    );
  }

  @override
  ThemeExtension<AppColors> lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      subtle: Color.lerp(subtle, other.subtle, t)!,
      border: Color.lerp(border, other.border, t)!,
    );
  }
}

extension ThemeContextExtension on BuildContext {
  AppColors get appColors =>
      Theme.of(this).extension<AppColors>()!;
}
