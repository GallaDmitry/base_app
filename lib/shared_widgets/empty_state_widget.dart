import 'package:base_app/shared_widgets/app_button.dart';
import 'package:base_app/shared_widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget(
      {super.key,
      this.title,
      this.text,
      this.icon,
      this.buttonText,
      this.onPressed,
      this.iconSize});

  final String? title, text, icon, buttonText;
  final VoidCallback? onPressed;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (icon != null)
            Container(
              margin: const EdgeInsets.only(bottom: 40),
              child: SvgPicture.asset(
                icon!,
                width: iconSize ?? 154,
                height: iconSize ?? 154,
              ),
            ),
          if (title != null) AppTextHm(title!,
              textAlign: TextAlign.center
          ),
          if (text != null)
            Container(
                margin: const EdgeInsets.only(top: 8),
                child: AppTextBm(
                  text!,
                  textAlign: TextAlign.center,
                )),
          if (buttonText != null)
            Container(
              margin: const EdgeInsets.only(top: 24),
              child: AppButton(
                label: buttonText!,
                onPressed: () {
                  if (onPressed != null) onPressed!();
                },
              ),
            ),
        ],
      ),
    );
  }
}
