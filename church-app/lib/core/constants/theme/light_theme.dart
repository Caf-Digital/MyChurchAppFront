import 'package:church_app/core/constants/assets.dart';
import 'package:church_app/core/constants/colors.dart';
import 'package:flutter/material.dart';

  class LightTheme {
    static final ThemeData light = ThemeData(
    fontFamily: "Branding",
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundLight,
      foregroundColor: AppColors.textLight,
    ),
    //Colors used throughout the app
    colorScheme: ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.textLight,
      surface: AppColors.backgroundLight,
      onSurface: AppColors.textLight,
      secondary: AppColors.secondary,
      onSecondary: AppColors.textLight,
      error: AppColors.errorText,
      onError: AppColors.errorText,
    ),

    // input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: const TextStyle(color: AppColors.inputTextLight),
      labelStyle: const TextStyle(color: AppColors.inputTextLight),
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
        foregroundColor: AppColors.outlineButonTextLight,
        side: BorderSide(
          color: AppColors.outlineButonTextLight,
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: ChurchAppAssets.radius,
        ),
      ),
    ),

    shadowColor: AppColors.iconShadowLight,

    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontSize: 24, height: 1.3),
      titleMedium: TextStyle(fontSize: 18, height: 1.4),
      bodyMedium: TextStyle(fontSize: 16, height: 1.5),
    ),
  );
}