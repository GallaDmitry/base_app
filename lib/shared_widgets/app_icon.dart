import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppIcon extends StatelessWidget {
  final String iconName;
  final double size;
  final Color? color;
  final Function()? onTap;
  const AppIcon({super.key, required this.iconName, this.size = 24, this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: const EdgeInsets.all(0),
      visualDensity: VisualDensity.compact,
      onPressed: onTap,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      icon: SvgPicture.asset(
        'assets/icons/$iconName.svg',
        height: size,
        width: size,
        colorFilter: ColorFilter.mode(
          color?? context.colors.onTertiaryContainer,
          BlendMode.srcIn,
        )
      ),
    );
  }
}


class BgIcon extends StatelessWidget {
  final String iconName;
  final Color? bgColor;
  final Color? iconColor;
  final Function? onTap;
  final double? size;

  const BgIcon({
    super.key,
    required this.iconName,
    this.bgColor,
    this.iconColor,
    this.onTap,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap != null
          ? () {
        onTap!();
      }
          : null,
      child: ClipOval(
        child: ColoredBox(
          color: bgColor ?? context.colors.secondary,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: AppIcon(
              iconName: iconName,
              size: size ?? 14,
              color: iconColor ?? context.colors.onSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class IconNames{
  static const String arrowRight = "arrow_right";
  static const String arrowLeft = "arrow_left";
  static const String arrowDown = "arrow_down";
  static const String arrowUp = "arrow_up";
}