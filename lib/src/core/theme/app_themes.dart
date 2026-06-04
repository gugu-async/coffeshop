import 'package:coffeshop/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemes {
  static ThemeData darkTheme = ThemeData(
    textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: AppColors.darkText,
      displayColor: AppColors.darkText,
    ),
    primaryColor: AppColors.darkPrimaryColor,
    scaffoldBackgroundColor: AppColors.darkScaffoldColor,
    cardColor: AppColors.darkCardColor,
    shadowColor: Colors.grey.withValues(alpha: 0.1),
    canvasColor: AppColors.darkCanvasColor, //* Favorite icon disabled
    hintColor: AppColors.darkHintColor, //* Favorite icon enable

    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(2),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: Colors.blueGrey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: Colors.blueGrey),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
    ),
  );

  static ThemeData ligthTheme = ThemeData(
    textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: AppColors.lightText,
      displayColor: AppColors.lightText,
    ),
    primaryColor: AppColors.lightPrimaryColor,
    scaffoldBackgroundColor: AppColors.lightScaffoldColor,
    cardColor: AppColors.lightCardColor,
    shadowColor: Colors.grey.withValues(alpha: 0.1),
    canvasColor: AppColors.lightCanvasColor, //* Favorite icon disabled
    hintColor: AppColors.lightHintColor, //* Favorite icon enable

    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(2),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: Colors.blueGrey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: Colors.blueGrey),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
    ),
  );

  static BoxShadow boxShadow(BuildContext context) => BoxShadow(
    color: Theme.of(context).shadowColor,
    offset: const Offset(0, 1),
    blurRadius: 5,
    spreadRadius: 0.1,
  );
}
