import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../utils/theme/colors.dart';
import 'app_text.dart';

class AppChip extends StatelessWidget {
  final String text;
  final String? iconPath;
  final Color? color;
  const AppChip({super.key,
    required this.text,
    this.iconPath,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
          color: color ?? AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(200)),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 4,
          children: [
            AppTextAs(text,
              color: context.colors.onTertiaryContainer,
            ),
            if (iconPath != null)
            SvgPicture.asset(iconPath!,
                height: 14,
                width: 14,
                colorFilter: ColorFilter.mode(
                  context.colors.onTertiaryContainer,
                  BlendMode.srcIn,
                )),
          ],
        ),
      ),
    );
  }
}
