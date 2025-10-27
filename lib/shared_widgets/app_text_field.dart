import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';

/// A custom text field widget that provides a consistent styling and behavior across the app.
///
/// The [AppTextField] widget wraps the standard [TextField] widget with additional customization
/// options for styling, icons, and text input behavior. It is designed to be used in scenarios
/// where basic text input is required, such as forms or search bars.
///
/// [hint] is the placeholder text displayed when the text field is empty.
/// [controller] is the [TextEditingController] used to control the text being edited.
/// [focusNode] is the [FocusNode] associated with the text field, useful for managing focus state.
/// [style] is the [TextStyle] applied to the input text.
/// [backgroundColor] is the optional background color of the text field.
/// [autofocus] determines whether the text field should focus automatically when the screen is displayed. The default is false.
/// [textAlign] is the alignment of the input text. The default is [TextAlign.start].
/// [onChanged] is a callback function triggered when the text changes.
/// [onSubmitted] is a callback function triggered when the user submits the input.
/// [prefixIcon] is an optional widget displayed at the beginning of the text field.
/// [suffixIcon] is an optional widget displayed at the end of the text field.
/// [keyboardType] is the type of keyboard to use for text input. The default is [TextInputType.text].
///
/// Example usage:
/// ```dart
/// AppTextField(
///   hint: 'Enter your name',
///   style: TextStyle(fontSize: 16),
///   onChanged: (value) {
///     print('Input changed: $value');
///   },
/// )
/// ```
class AppTextField extends StatefulWidget {
  final String hint;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextStyle style;
  final Color? backgroundColor;
  final bool autofocus;
  final TextAlign? textAlign;
  final Function? onChanged;
  final Function? onSubmitted;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;

  const AppTextField({
    super.key,
    required this.hint,
    required this.style,
    this.onChanged,
    this.onSubmitted,
    this.controller,
    this.focusNode,
    this.backgroundColor,
    this.textAlign,
    this.autofocus = false,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      focusNode: widget.focusNode,
      controller: widget.controller,
      onChanged: (value) => widget.onChanged?.call(value),
      onSubmitted: (value) => widget.onSubmitted?.call(value),
      style: widget.style,
      autofocus: widget.autofocus,
      keyboardType: widget.keyboardType,
      cursorColor: context.colors.secondary,
      textAlign: widget.textAlign ?? TextAlign.start,
      decoration: inputDecoration(
        fillColor: widget.backgroundColor ?? context.colors.primaryContainer,
        hintText: widget.hint,
        hintStyle:
            widget.style.copyWith(color: context.colors.onTertiaryContainer),
      ).copyWith(
        suffixIcon: widget.suffixIcon,
        prefixIcon: widget.prefixIcon,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: context.colors.secondary,
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: context.colors.onSurface.withOpacity(0.25),
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
    );
  }
}


/// A custom form field widget that provides a consistent styling and behavior across the app.
///
/// The [AppFormField] widget wraps the standard [TextFormField] widget with additional customization
/// options for styling, icons, validation, and text input behavior. It is designed to be used in forms
/// where input validation and additional features are required, such as password fields or email inputs.
///
/// [hint] is the placeholder text displayed when the text field is empty.
/// [controller] is the [TextEditingController] used to control the text being edited.
/// [focusNode] is the [FocusNode] associated with the text field, useful for managing focus state.
/// [style] is the [TextStyle] applied to the input text.
/// [backgroundColor] is the optional background color of the text field.
/// [autofocus] determines whether the text field should focus automatically when the screen is displayed. The default is false.
/// [textAlign] is the alignment of the input text. The default is [TextAlign.start].
/// [onChanged] is a callback function triggered when the text changes.
/// [prefixIcon] is an optional widget displayed at the beginning of the text field.
/// [suffixIcon] is an optional widget displayed at the end of the text field.
/// [keyboardType] is the type of keyboard to use for text input. The default is [TextInputType.text].
/// [textInputAction] is the action button to display on the keyboard. The default is [TextInputAction.done].
/// [obscureText] determines whether the text should be obscured (e.g., for password fields). The default is false.
/// [maxLength] is the maximum length of the input text.
/// [validator] is a callback function that validates the input text and returns an error message if the validation fails.
///
/// Example usage:
/// ```dart
/// AppFormField(
///   hint: 'Enter your password',
///   style: TextStyle(fontSize: 16),
///   obscureText: true,
///   validator: (value) {
///     if (value == null || value.isEmpty) {
///       return 'Please enter your password';
///     }
///     return null;
///   },
/// )
/// ```
class AppFormField extends StatefulWidget {
  final String hint;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextStyle style;
  final Color? backgroundColor;
  final bool autofocus;
  final TextAlign? textAlign;
  final Function? onChanged;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final int? maxLength;
  final String? Function(String?)? validator;

  const AppFormField({
    super.key,
    required this.hint,
    required this.style,
    this.onChanged,
    this.controller,
    this.focusNode,
    this.backgroundColor,
    this.textAlign,
    this.autofocus = false,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.done,
    this.obscureText = false,
    this.maxLength,
    this.validator,
  });

  @override
  State<AppFormField> createState() => _AppFormFieldState();
}

class _AppFormFieldState extends State<AppFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: widget.focusNode,
      controller: widget.controller,
      onChanged: (value) => widget.onChanged?.call(value),
      style: widget.style,
      autofocus: widget.autofocus,
      keyboardType: widget.keyboardType,
      cursorColor: context.colors.secondary,
      textInputAction: widget.textInputAction,
      textAlign: widget.textAlign ?? TextAlign.start,
      validator: widget.validator,
      obscureText: widget.obscureText,
      maxLength: widget.maxLength,
      decoration: inputDecoration(
        fillColor: widget.backgroundColor ?? context.colors.primaryContainer,
        hintText: widget.hint,
        hintStyle:
            widget.style.copyWith(color: context.colors.onTertiaryContainer),
      ).copyWith(
        counter: const SizedBox.shrink(),
        suffixIcon: widget.suffixIcon,
        prefixIcon: widget.prefixIcon,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: context.colors.secondary,
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: context.colors.error,
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: context.colors.onSurface.withOpacity(0.25),
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
    );
  }
}

InputDecoration inputDecoration(
    {String? hintText, required Color fillColor, TextStyle? hintStyle}) {
  return InputDecoration(
    hintText: hintText,
    filled: true,
    fillColor: fillColor,
    hintStyle: hintStyle,
    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(12),
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(12),
    ),
  );
}
