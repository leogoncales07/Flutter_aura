import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Paleta calma e terapêutica
  static const Color _sage = Color(0xFF9CBCA7); // verde sálvia suave
  static const Color _sageDark = Color(0xFF6F9A80);
  static const Color _lavender = Color(0xFFE7D9F7); // lavanda pastel
  static const Color _cream = Color(0xFFF6F3EB); // off-white / cream
  static const Color _white = Color(0xFFFFFFFF);

  static ThemeData light() {
    final colorScheme = ColorScheme.light(
      primary: _sage,
      onPrimary: _white,
      secondary: _lavender,
      onSecondary: Colors.black87,
      background: _cream,
      onBackground: Colors.black87,
      surface: _white,
      onSurface: Colors.black87,
      error: Colors.red.shade700,
      onError: _white,
    );

    final textTheme = TextTheme(
      displayLarge: GoogleFonts.outfit(fontSize: 40, fontWeight: FontWeight.w800, color: Colors.black87),
      displayMedium: GoogleFonts.outfit(fontSize: 34, fontWeight: FontWeight.w700, color: Colors.black87),
      headlineSmall: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.black87),
      titleLarge: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black87),
      bodyLarge: GoogleFonts.nunito(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black87),
      bodyMedium: GoogleFonts.nunito(fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black87),
      labelLarge: GoogleFonts.nunito(fontSize: 14, fontWeight: FontWeight.w600, color: _sageDark),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: _cream,
      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: _white,
        foregroundColor: _sageDark,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: _sageDark),
        iconTheme: const IconThemeData(color: _sageDark),
      ),
      // Tipografia
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      // Cards
      cardTheme: CardThemeData(
        color: _white,
        elevation: 2,
        shadowColor: Colors.black12,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18), // entre 16-24px
          side: BorderSide(color: Colors.black12, width: 0.5),
        ),
      ),
      // Inputs
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _white,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.black12, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.black12, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: _sageDark, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.red.shade700, width: 1),
        ),
        hintStyle: GoogleFonts.nunito(color: Colors.black45),
        labelStyle: GoogleFonts.nunito(color: Colors.black87),
      ),
      // Botões
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _sage,
          foregroundColor: _white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          textStyle: GoogleFonts.nunito(fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _sageDark,
          textStyle: GoogleFonts.nunito(fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: _lavender,
        foregroundColor: Colors.black,
        elevation: 4,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: _sage,
        contentTextStyle: GoogleFonts.nunito(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      // Sutilezas visuais
      shadowColor: Colors.black12,
      // iconTheme, dividerTheme etc podem ser afinados conforme necessário
    );
  }

  static ThemeData dark() {
    // dark palettes
    const Color _darkBackground = Color(0xFF0B1220);
    const Color _darkSurface = Color(0xFF0F1724);
    final colorScheme = ColorScheme.dark(
      primary: _sage, // keep the brand accent
      onPrimary: Colors.black,
      secondary: _lavender,
      onSecondary: Colors.black,
      background: _darkBackground,
      onBackground: Colors.white70,
      surface: _darkSurface,
      onSurface: Colors.white70,
      error: Colors.red.shade400,
      onError: Colors.white,
    );

    final textTheme = TextTheme(
      displayLarge: GoogleFonts.outfit(fontSize: 40, fontWeight: FontWeight.w800, color: Colors.white),
      displayMedium: GoogleFonts.outfit(fontSize: 34, fontWeight: FontWeight.w700, color: Colors.white),
      headlineSmall: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white),
      titleLarge: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
      bodyLarge: GoogleFonts.nunito(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.white70),
      bodyMedium: GoogleFonts.nunito(fontSize: 14, fontWeight: FontWeight.w400, color: Colors.white70),
      labelLarge: GoogleFonts.nunito(fontSize: 14, fontWeight: FontWeight.w600, color: _sage),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: _darkBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: _darkSurface,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      cardTheme: CardThemeData(
        color: _darkSurface,
        elevation: 2,
        shadowColor: Colors.black26,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: Colors.white10, width: 0.5),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _darkSurface,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.white12, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.white12, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: _sage.withOpacity(0.95), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.red.shade400, width: 1),
        ),
        hintStyle: GoogleFonts.nunito(color: Colors.white38),
        labelStyle: GoogleFonts.nunito(color: Colors.white70),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _sage,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          textStyle: GoogleFonts.nunito(fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _sage,
          textStyle: GoogleFonts.nunito(fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: _lavender.withOpacity(0.95),
        foregroundColor: Colors.black,
        elevation: 4,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: _sageDark,
        contentTextStyle: GoogleFonts.nunito(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      shadowColor: Colors.black26,
    );
  }
}