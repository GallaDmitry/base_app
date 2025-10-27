import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';

import '../utils/constants.dart';

/// A customizable button widget that adapts to different screen sizes and color schemes.
///
/// The `AppButton` widget is a reusable button that can be customized with different
/// background colors, text colors, padding, and a callback function for the `onPressed` event.
/// It automatically adjusts its text size based on the screen width to provide an optimal
/// user experience on both tablets and smaller devices.
///
/// Usage:
/// ```dart
/// AppButton(
///   label: 'Click Me',
///   backgroundColor: Colors.blue,
///   textColor: Colors.white,
///   padding: 20.0,
///   onPressed: () {
///     // Handle button press
///   },
/// )
/// ```
///
/// This widget uses the [ElevatedButton] as its base and customizes it with a [StadiumBorder]
/// shape and dynamic padding. The text style is derived from the current theme, with an
/// optional override for the text color.
class AppButton extends StatelessWidget {
  final Color? backgroundColor;
  final Color? textColor;
  final String label;
  final Function()? onPressed;
  final double padding;
  final double? elevation;

  const AppButton({
    super.key,
    required this.label,
    this.backgroundColor,
    this.padding = 20,
    this.textColor,
    required this.onPressed,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle textStyle =
        context.textTheme.bodyMedium!.copyWith(color: context.colors.onPrimary);
    if (textColor != null) {
      textStyle = context.textTheme.bodyMedium!.copyWith(color: textColor);
    }
    final isTablet = MediaQuery.of(context).size.width > Breakpoint.tablet;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? context.colors.primary,
        disabledBackgroundColor: backgroundColor?.withAlpha(50) ??
            context.colors.primary.withAlpha(50),
        shape: const StadiumBorder(),
        padding: EdgeInsets.symmetric(horizontal: padding, vertical: 10),
      ).copyWith(elevation: ButtonStyleButton.allOrNull(elevation ?? 0.0)),
      onPressed: onPressed,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: textStyle.copyWith(
          fontSize: isTablet ? 20 : 18,
          color: onPressed == null
              ? textStyle.color?.withAlpha(50)
              : textStyle.color,
        ),
      ),
    );
  }
}
