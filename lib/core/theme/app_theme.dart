import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const Color cream = Color(0xFFFAF7F0);
  static const Color white = Color(0xFFFFFFFF);
  static const Color pastelGreen = Color(0xFF9ED5B5);
  static const Color sageGreen = Color(0xFF6FAF8B);
  static const Color deepSage = Color(0xFF234B37);
  static const Color softMint = Color(0xFFE8F4EC);
  static const Color warmGrey = Color(0xFF6B726E);
  static const Color cardBorder = Color(0xFFEAE5D9);
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.cream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.sageGreen,
        primary: AppColors.sageGreen,
        onPrimary: AppColors.white,
        secondary: AppColors.pastelGreen,
        surface: AppColors.white,
        onSurface: AppColors.deepSage,
        brightness: Brightness.light,
      ),
    );

    final fontFamily = GoogleFonts.plusJakartaSans().fontFamily;

    return base.copyWith(
      textTheme: base.textTheme.apply(
        fontFamily: fontFamily,
        bodyColor: AppColors.deepSage,
        displayColor: AppColors.deepSage,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.cream,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.deepSage,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: AppColors.cardBorder, width: 1),
        ),
      ),
    );
  }
}
