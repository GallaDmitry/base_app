import 'package:base_app/utils/theme/theme_colors.dart';
import 'package:flutter/material.dart';
import '../constants.dart';
import 'package:base_app/utils/theme/colors.dart';

ColorScheme standard = ThemeData().colorScheme;

final darkTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.backgroundDark,
  cardColor: const Color(0xff1c1c1e),
  primaryColor: AppColors.primaryDark,
  unselectedWidgetColor: AppColors.textNormalDark,
  indicatorColor: AppColors.textNormalDark,
  datePickerTheme: DatePickerThemeData(
    backgroundColor: AppColors.backgroundDark,
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: TextStyle(
        color: AppColors.textNormalDark,
        fontSize: FontSize.medium,
      ),
    ),
  ),
  extensions: [
    ThemeColors(
      textAccent: AppColors.textAccentDark,
      bottomSheetBackground: AppColors.bottomSheetBgDark,
    ),
  ],
  colorScheme: standard.copyWith(
    primary: AppColors.primaryDark,
    onPrimary: AppColors.textNormalDark,
    secondary: AppColors.secondaryDark,
    tertiary: AppColors.tertiaryDark,
    surface: AppColors.backgroundDark,
    onSurface: AppColors.textNormalDark,
    primaryContainer: AppColors.primaryContainerDark,
    onPrimaryContainer: AppColors.textNormalDark,
    secondaryContainer: AppColors.secondaryContainerDark,
    onSecondaryContainer: AppColors.textNormalDark,
    tertiaryContainer: AppColors.tertiaryContainerDark,
    onTertiaryContainer: AppColors.textAccentLight,
    error: AppColors.textError,
  ),
  fontFamily: "Roboto",
  primaryTextTheme: TextTheme(
    headlineLarge: TextStyle(
      fontSize: FontSize.large,
      fontWeight: FontWeight.w600,
      letterSpacing: 1,
      color: AppColors.textNormalDark,
    ),
    headlineMedium: TextStyle(
      fontSize: FontSize.medium,
      fontWeight: FontWeight.w600,
      letterSpacing: 1,
      color: AppColors.textNormalDark,
    ),
    headlineSmall: TextStyle(
      fontSize: FontSize.small,
      fontWeight: FontWeight.w600,
      letterSpacing: 1,
      color: AppColors.textNormalDark,
    ),
    bodyLarge: TextStyle(
      fontSize: FontSize.large,
      fontWeight: FontWeight.w400,
      letterSpacing: 1,
      color: AppColors.textNormalDark,
    ),
    bodyMedium: TextStyle(
      fontSize: FontSize.medium,
      fontWeight: FontWeight.w400,
      letterSpacing: 1,
      color: AppColors.textNormalDark,
    ),
    bodySmall: TextStyle(
      fontSize: FontSize.small,
      fontWeight: FontWeight.w400,
      letterSpacing: 1,
      color: AppColors.textNormalDark,
    ),
  ),
);
