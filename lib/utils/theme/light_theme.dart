import 'package:base_app/utils/theme/theme_colors.dart';
import 'package:flutter/material.dart';
import '../constants.dart';
import 'package:base_app/utils/theme/colors.dart';

ColorScheme standard = ThemeData().colorScheme;

final lightTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.backgroundLight,
  cardColor: const Color(0xffF2F2F6),
  primaryColor: AppColors.primaryLight,
  unselectedWidgetColor: AppColors.textNormalLight,
  indicatorColor: AppColors.textNormalLight,
  extensions: [
    ThemeColors(
      textAccent: AppColors.textAccentLight,
      bottomSheetBackground: AppColors.bottomSheetBgLight,
    ),
  ],
  colorScheme: standard.copyWith(
    primary: AppColors.primaryLight,
    onPrimary: AppColors.textNormalDark,
    secondary: AppColors.secondaryLight,
    onSecondary: AppColors.onSecondaryLight,
    tertiary: AppColors.tertiaryLight,
    surface: AppColors.backgroundLight,
    onSurface: AppColors.textNormalLight,
    primaryContainer: AppColors.primaryContainerLight,
    onPrimaryContainer: AppColors.textNormalLight,
    secondaryContainer: AppColors.secondaryContainerLight,
    onSecondaryContainer: AppColors.textNormalLight,
    tertiaryContainer: AppColors.tertiaryContainerLight,
    onTertiaryContainer: AppColors.textNormalLight,
    error: AppColors.textError,
  ),
  fontFamily: "Roboto",
  primaryTextTheme: TextTheme(
    headlineLarge: TextStyle(
      fontSize: FontSize.large,
      fontWeight: FontWeight.w600,
      letterSpacing: 1,
      color: AppColors.textNormalLight,
    ),
    headlineMedium: TextStyle(
      fontSize: FontSize.medium,
      fontWeight: FontWeight.w600,
      letterSpacing: 1,
      color: AppColors.textNormalLight,
    ),
    headlineSmall: TextStyle(
      fontSize: FontSize.small,
      fontWeight: FontWeight.w600,
      letterSpacing: 1,
      color: AppColors.textNormalLight,
    ),
    bodyLarge: TextStyle(
      fontSize: FontSize.large,
      fontWeight: FontWeight.w400,
      letterSpacing: 1,
      color: AppColors.textNormalLight,
    ),
    bodyMedium: TextStyle(
      fontSize: FontSize.medium,
      fontWeight: FontWeight.w400,
      letterSpacing: 1,
      color: AppColors.textNormalLight,
    ),
    bodySmall: TextStyle(
      fontSize: FontSize.small,
      fontWeight: FontWeight.w400,
      letterSpacing: 1,
      color: AppColors.textNormalLight,
    ),
  ),
);