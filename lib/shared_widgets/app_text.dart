import 'package:flutter/material.dart';
import 'package:base_app/utils/extensions/build_context.dart';

class AppTextAs extends StatelessWidget {
  final String text;
  final double? fontSize;
  final TextAlign? textAlign;
  final Color? color;

  const AppTextAs(
      this.text, {
        super.key,
        this.fontSize,
        this.textAlign,
        this.color,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: context.textTheme.bodySmall!.copyWith(
        color: color ?? context.themeColors.textAccent,
        fontSize: fontSize,
      ),
    );
  }
}

class AppTextAm extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final TextAlign? textAlign;

  const AppTextAm(
      this.text, {
        super.key,
        this.fontSize,
        this.color,
        this.textAlign,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: context.textTheme.bodyMedium!.copyWith(
        color: context.themeColors.textAccent,
        fontSize: fontSize,
      ),
    );
  }
}

class AppTextAl extends StatelessWidget {
  final String text;
  final double? fontSize;

  const AppTextAl(
      this.text, {
        super.key,
        this.fontSize,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textTheme.bodyLarge!.copyWith(
        color: context.themeColors.textAccent,
        fontSize: fontSize,
      ),
    );
  }
}

class AppTextBs extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  const AppTextBs(
      this.text, {
        super.key,
        this.fontSize,
        this.color,
        this.textAlign,
        this.maxLines,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines == 1? TextOverflow.ellipsis : null,
      style: context.textTheme.bodySmall!.copyWith(
        color: color,
        fontSize: fontSize,
      ),
    );
  }
}

class AppTextBm extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  const AppTextBm(
      this.text, {
        super.key,
        this.fontSize,
        this.color,
        this.textAlign,
        this.maxLines,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines == 1? TextOverflow.ellipsis : null,
      style: context.textTheme.bodyMedium!.copyWith(
        color: color,
        fontSize: fontSize,
      ),
    );
  }
}

class AppTextBl extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;

  const AppTextBl(
      this.text, {
        super.key,
        this.fontSize,
        this.color,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textTheme.bodyLarge!.copyWith(
        color: color,
        fontSize: fontSize,
      ),
    );
  }
}

class AppTextHm extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final TextAlign? textAlign;

  const AppTextHm(
      this.text, {
        super.key,
        this.fontSize,
        this.color,
        this.textAlign,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: context.textTheme.headlineMedium!.copyWith(
        color: color,
        fontSize: fontSize,
      ),
    );
  }
}

class AppTextHl extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  const AppTextHl(
      this.text, {
        super.key,
        this.fontSize,
        this.color,
        this.textAlign,
        this.maxLines,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines == 1? TextOverflow.ellipsis : null,
      style: context.textTheme.headlineLarge!.copyWith(
        color: color,
        fontSize: fontSize,
      ),
    );
  }
}

class AppTextHs extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;

  const AppTextHs(
      this.text, {
        super.key,
        this.fontSize,
        this.color,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textTheme.headlineSmall!.copyWith(
        color: color,
        fontSize: fontSize,
      ),
    );
  }
}

class AppTextButton extends StatelessWidget {
  final String text;
  final Function? onPressed;
  final double? fontSize;
  final Color? color;

  const AppTextButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.fontSize,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null;
    return TextButton(
      onPressed: () {
        if (onPressed != null) {
          onPressed!();
        }
      },
      child: AppTextBm(
        text,
        maxLines: 1,
        color: (color ?? context.colors.primary).withAlpha(disabled ? 75 : 255),
        fontSize: fontSize,
      ),
    );
  }
}