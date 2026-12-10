import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

const _teal = Color(0xFF36ABA2);
const _orange = Color(0xFFF07F35);
const _yellow = Color(0xFFF2D332);
const _black = Color(0xFF111111);
const _lightSurface = Color(0xFFFAF8F3);
const _darkSurface = Color(0xFF1A1815);
const _warmWhite = Color(0xFFF5F2EC);

ThemeData buildTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;

  final surface = isDark ? _darkSurface : _lightSurface;
  final onSurface = isDark ? _warmWhite : _black;
  final cardColor = isDark ? const Color(0xFF242220) : Colors.white;

  final scheme = ColorScheme.fromSeed(
    seedColor: _teal,
    brightness: brightness,
  ).copyWith(
    primary: isDark ? const Color(0xFF4FC3B8) : _teal,
    onPrimary: isDark ? const Color(0xFF0E1F1D) : Colors.white,
    secondary: isDark ? const Color(0xFFFF9A5C) : _orange,
    onSecondary: Colors.white,
    tertiary: _yellow,
    onTertiary: _black,
    surface: surface,
    onSurface: onSurface,
    surfaceContainerLowest: cardColor,
    error: const Color(0xFFB5544A),
    onError: Colors.white,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: surface,
    appBarTheme: AppBarTheme(
      backgroundColor: surface,
      foregroundColor: onSurface,
      elevation: 0,
      centerTitle: false,
    ),
    textTheme: GoogleFonts.interTextTheme().copyWith(
    headlineSmall: GoogleFonts.lexend(
      fontWeight: FontWeight.w700,
      color: onSurface,
    ),
    titleLarge: GoogleFonts.lexend(
      fontWeight: FontWeight.w600,
      color: onSurface,
    ),
    titleMedium: GoogleFonts.lexend(
      fontWeight: FontWeight.w600,
      color: onSurface,
    ),
    titleSmall: GoogleFonts.lexend(
      fontWeight: FontWeight.w600,
      color: onSurface,
    ),
    bodyMedium: GoogleFonts.inter(color: onSurface),
    bodySmall: GoogleFonts.inter(color: onSurface),
  ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: onSurface.withValues(alpha: 0.06)),
      ),
      margin: EdgeInsets.zero,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: onSurface),
    ),
  );
}