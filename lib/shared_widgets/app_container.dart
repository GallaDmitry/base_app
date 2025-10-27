import 'package:base_app/shared_widgets/app_icon.dart';
import 'package:base_app/shared_widgets/app_text.dart';
import 'package:base_app/utils/constants.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:base_app/shared_widgets/app_network_image.dart';
import 'package:base_app/shared_widgets/app_separator.dart';

class AppContainer extends StatelessWidget {
  final Widget child;
  final Function()? onTap;
  final double? padding;
  final Color? color;
  final BorderRadius? borderRadius;

  const AppContainer({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.color,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: borderRadius ?? BorderRadius.circular(Sizes.p12),
      child: Container(
        padding: EdgeInsets.all(padding ?? Sizes.p12),
        decoration: BoxDecoration(
          color: color ?? context.colors.primaryContainer,
          borderRadius: borderRadius ?? BorderRadius.circular(Sizes.p12),
        ),
        child: child,
      ),
    );
  }
}

class AppColumnContainer extends StatelessWidget {
  final List<Widget> children;
  final String? title;
  final double? padding;
  final double? innerPadding;
  final Color? color;

  const AppColumnContainer({
    super.key,
    required this.children,
    this.title,
    this.padding,
    this.innerPadding,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: Sizes.p12,
      children: [
        Visibility(
          visible: title != null,
          child: AppTextAs(title ?? ''),
        ),
        AppContainer(
          padding: 0,
          color: color,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              children.length,
                  (index) {
                var addPadding = children[index] is Container;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: !addPadding ? 12.0 : 0,
                          vertical: !addPadding ? (innerPadding ?? 12.0) : 0),
                      child: children[index],
                    ),
                    if (index != children.length - 1 && !addPadding)
                      HSeparator(padding: padding ?? 0)
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class LinkContainer extends StatelessWidget {
  final String label;
  final Function() onTap;

  const LinkContainer({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      onTap: () => onTap(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppTextBm(label),
          AppIcon(
            iconName: IconNames.arrowRight,
            color: context.colors.secondaryContainer,
            size: 12,
          ),
        ],
      ),
    );
  }
}


class AppGradientContainer extends StatelessWidget {
  final String imagePath;
  final Widget child;

  const AppGradientContainer({
    super.key,
    required this.imagePath,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AppNetworkImage(url: imagePath),
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.0),
                  Colors.black.withOpacity(0.2),
                  Colors.black.withOpacity(0.3),
                  Colors.black.withOpacity(0.9),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: child,
          ),
        ),
      ],
    );
  }
}
