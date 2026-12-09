import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

const _teal = Color(0xFF36ABA2);
const _orange = Color(0xFFF07F35);
const _yellow = Color(0xFFF2D332);
const _black = Color(0xFF111111);
const _surface = Color(0xFFFAF8F3);

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: _teal,
    brightness: Brightness.light,
  ).copyWith(
    primary: _teal,
    onPrimary: Colors.white,
    secondary: _orange,
    onSecondary: Colors.white,
    tertiary: _yellow,
    onTertiary: _black,
    surface: _surface,
    onSurface: _black,
    surfaceContainerLowest: Colors.white,
    error: const Color(0xFFB5544A),
    onError: Colors.white,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: _surface,
    appBarTheme: AppBarTheme(
      backgroundColor: _surface,
      foregroundColor: _black,
      elevation: 0,
      centerTitle: false,
    ),
    textTheme: GoogleFonts.interTextTheme().copyWith(
      headlineSmall: GoogleFonts.lexend(
        fontWeight: FontWeight.w700,
        color: _black,
      ),
      titleMedium: GoogleFonts.lexend(
        fontWeight: FontWeight.w600,
        color: _black,
      ),
      bodyMedium: GoogleFonts.inter(color: _black),
      bodySmall: GoogleFonts.inter(color: _black),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: _black.withValues(alpha: 0.06)),
      ),
      margin: EdgeInsets.zero,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: scheme.surfaceContainerLowest,
      indicatorColor: _teal.withValues(alpha: 0.18),
      labelTextStyle: WidgetStatePropertyAll(
        GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600),
      ),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: _teal);
        }
        return IconThemeData(color: _black.withValues(alpha: 0.6));
      }),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: _teal,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: _black,
      ),
    ),
  );
}