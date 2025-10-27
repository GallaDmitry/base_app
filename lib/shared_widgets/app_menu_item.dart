import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';

import '../utils/theme/colors.dart';

class AppMenuItem extends StatelessWidget {
  final String label;
  final Widget? endWidget;
  final Function? onTap;

  const AppMenuItem({
    super.key,
    required this.label,
    this.endWidget,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap as void Function()?,
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: context.textTheme.bodySmall,
            ),
          ),
          endWidget ??
              Icon(
                Icons.chevron_right_outlined,
                color: AppColors.textAccentLight,
              ),
        ],
      ),
    );
  }
}
