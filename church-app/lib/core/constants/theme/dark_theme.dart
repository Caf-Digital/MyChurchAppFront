import 'package:church_app/core/constants/assets.dart';
import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';

class DarkTheme {
  static final ThemeData dark = ThemeData(
    fontFamily: "Branding",
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundDark,
      foregroundColor: AppColors.textDark,
    ),
    //Colors used throughout the app
    colorScheme: ColorScheme.dark(
      primary: AppColors.primary,
      onPrimary: AppColors.textDark,
      surface: AppColors.backgroundDark,
      onSurface: AppColors.textDark,
      secondary: AppColors.secondary,
      onSecondary: AppColors.textDark,
      error: AppColors.errorText,
      onError: AppColors.errorText,
      shadow: AppColors.backgroundDark.withValues(alpha: 0.6), // 👈 AJOUT ICI
    ),
    // input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: const TextStyle(color: AppColors.inputTextDark),
      labelStyle: const TextStyle(color: AppColors.inputTextDark),
      disabledBorder: OutlineInputBorder(
        borderRadius: ChurchAppAssets.radius,
        borderSide: BorderSide(
          color: AppColors.textFieldBorder,
          width: 0.5,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: ChurchAppAssets.radius,
        borderSide: const BorderSide(
          color: AppColors.textFieldBorder,
          width: 0.5,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: ChurchAppAssets.radius,
        borderSide: const BorderSide(
          color: AppColors.secondary,
          width: 1,
        ),
      ),
    ),

    //outline button theme
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.outlineButonTextDark,
        side: BorderSide(
          color: AppColors.outlineButonTextDark,
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: ChurchAppAssets.radius,
        ),
      ),
    ),

    shadowColor: AppColors.iconShadowDark,
    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontSize: 24, height: 1.3),
      titleMedium: TextStyle(fontSize: 18, height: 1.4),
      bodyMedium: TextStyle(fontSize: 16, height: 1.5),
    ),
  );
}

