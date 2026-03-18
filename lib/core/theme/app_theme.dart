import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color gainGreen = Color(0xFF22C55E);
  static const Color lossRed = Color(0xFFEF4444);

  static const Color _backgroundDark = Color(0xFF050816);
  static const Color _cardDark = Color(0xFF111827);

  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: _backgroundDark,
      colorScheme: base.colorScheme.copyWith(
        primary: gainGreen,
        secondary: gainGreen,
        error: lossRed,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _backgroundDark,
        elevation: 0,
        centerTitle: false,
      ),
      cardColor: _cardDark,
      listTileTheme: const ListTileThemeData(
        iconColor: Colors.white70,
      ),
    );
  }

  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: Colors.white,
      colorScheme: base.colorScheme.copyWith(
        primary: gainGreen,
        secondary: gainGreen,
        error: lossRed,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      dividerColor: Colors.grey.shade300,
    );
  }
}

