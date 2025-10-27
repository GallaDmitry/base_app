import 'package:flutter/material.dart';

class ThemeColors extends ThemeExtension<ThemeColors> {
  final Color textAccent;
  final Color bottomSheetBackground;

  const ThemeColors({
    required this.textAccent,
    required this.bottomSheetBackground,
  });

  static const defaultThemeColors = ThemeColors(
    textAccent: Color(0xFF000000),
    bottomSheetBackground: Color(0xFF000000),
  );

  @override
  ThemeColors copyWith({
    Color? textAccent,
    Color? bottomSheetBackground,
  }) {
    return ThemeColors(
      textAccent: textAccent ?? this.textAccent,
      bottomSheetBackground:
          bottomSheetBackground ?? this.bottomSheetBackground,
    );
  }

  @override
  ThemeColors lerp(ThemeExtension<ThemeColors>? other, double t) {
    if (other is! ThemeColors) return this;
    return ThemeColors(
      textAccent: Color.lerp(textAccent, other.textAccent, t)!,
      bottomSheetBackground:
          Color.lerp(bottomSheetBackground, other.bottomSheetBackground, t)!,
    );
  }
}
