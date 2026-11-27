import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

/// Design tokens for Pulse (Obsidian-Violet dark mode + clean light mode).
class PulseColors extends ThemeExtension<PulseColors> {
  const PulseColors({
    required this.background,
    required this.surface,
    required this.surfaceElevated,
    required this.surfaceHighlight,
    required this.border,
    required this.primary,
    required this.primaryDeep,
    required this.onPrimary,
    required this.accentCyan,
    required this.accentPink,
    required this.warning,
    required this.danger,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
  });

  final Color background;
  final Color surface;
  final Color surfaceElevated;
  final Color surfaceHighlight;
  final Color border;
  final Color primary;
  final Color primaryDeep;
  final Color onPrimary;
  final Color accentCyan;
  final Color accentPink;
  final Color warning;
  final Color danger;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;

  static const dark = PulseColors(
    background: Color(0xFF0B0B10),
    surface: Color(0xFF14151D),
    surfaceElevated: Color(0xFF1C1E28),
    surfaceHighlight: Color(0xFF232534),
    border: Color(0xFF262837),
    primary: Color(0xFFC5A8FF),
    primaryDeep: Color(0xFF7C3AED),
    onPrimary: Color(0xFF130B24),
    accentCyan: Color(0xFF38BDF8),
    accentPink: Color(0xFFFB7185),
    warning: Color(0xFFF59E0B),
    danger: Color(0xFFEF4444),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF94A3B8),
    textMuted: Color(0xFF64748B),
  );

  static const light = PulseColors(
    background: Color(0xFFF6F6FA),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFECECF4),
    surfaceHighlight: Color(0xFFE2E0F5),
    border: Color(0xFFDCDFE8),
    primary: Color(0xFF6D28D9),
    primaryDeep: Color(0xFF5B21B6),
    onPrimary: Color(0xFFFFFFFF),
    accentCyan: Color(0xFF0284C7),
    accentPink: Color(0xFFE11D48),
    warning: Color(0xFFD97706),
    danger: Color(0xFFDC2626),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    textMuted: Color(0xFF64748B),
  );

  @override
  PulseColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceElevated,
    Color? surfaceHighlight,
    Color? border,
    Color? primary,
    Color? primaryDeep,
    Color? onPrimary,
    Color? accentCyan,
    Color? accentPink,
    Color? warning,
    Color? danger,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
  }) {
    return PulseColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      surfaceHighlight: surfaceHighlight ?? this.surfaceHighlight,
      border: border ?? this.border,
      primary: primary ?? this.primary,
      primaryDeep: primaryDeep ?? this.primaryDeep,
      onPrimary: onPrimary ?? this.onPrimary,
      accentCyan: accentCyan ?? this.accentCyan,
      accentPink: accentPink ?? this.accentPink,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
    );
  }

  @override
  PulseColors lerp(ThemeExtension<PulseColors>? other, double t) {
    if (other is! PulseColors) return this;
    return PulseColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      surfaceHighlight: Color.lerp(
        surfaceHighlight,
        other.surfaceHighlight,
        t,
      )!,
      border: Color.lerp(border, other.border, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryDeep: Color.lerp(primaryDeep, other.primaryDeep, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      accentCyan: Color.lerp(accentCyan, other.accentCyan, t)!,
      accentPink: Color.lerp(accentPink, other.accentPink, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
    );
  }
}

class AppTheme {
  static ThemeData dark() => _build(Brightness.dark, PulseColors.dark);
  static ThemeData light() => _build(Brightness.light, PulseColors.light);

  static ThemeData _build(Brightness brightness, PulseColors c) {
    final baseText = brightness == Brightness.dark
        ? ThemeData.dark().textTheme
        : ThemeData.light().textTheme;

    final textTheme = GoogleFonts.plusJakartaSansTextTheme(baseText).copyWith(
      headlineMedium: GoogleFonts.plusJakartaSans(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: c.textPrimary,
      ),
      titleLarge: GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: c.textPrimary,
      ),
      titleMedium: GoogleFonts.plusJakartaSans(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: c.textPrimary,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: c.textSecondary,
      ),
      bodySmall: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: c.textMuted,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: c.background,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: c.primary,
        onPrimary: c.onPrimary,
        secondary: c.accentCyan,
        onSecondary: c.onPrimary,
        error: c.danger,
        onError: Colors.white,
        surface: c.surface,
        onSurface: c.textPrimary,
      ),
      textTheme: textTheme,
      dividerColor: c.border,
      extensions: [c],
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        foregroundColor: c.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
    );
  }
}

extension PulseThemeContext on BuildContext {
  PulseColors get pulseColors =>
      Theme.of(this).extension<PulseColors>() ?? PulseColors.dark;
}
