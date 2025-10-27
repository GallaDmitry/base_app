import 'package:base_app/l10n/app_localizations.dart';
import 'package:base_app/utils/theme/theme_colors.dart';
import 'package:flutter/material.dart';


extension LocalizationExtension on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this)!;
  TextTheme get textTheme => Theme.of(this).primaryTextTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;
  ThemeColors get themeColors => Theme.of(this).extension<ThemeColors>() ?? ThemeColors.defaultThemeColors;
}
