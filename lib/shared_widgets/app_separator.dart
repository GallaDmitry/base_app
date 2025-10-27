import 'package:flutter/material.dart';

class Separator extends StatelessWidget {
  final double width;
  final double height;
  final double padding;
  final Color color;

  const Separator({
    super.key,
    this.width = 1,
    this.height = 1,
    this.padding = 8,
    this.color = const Color(0xff868686),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      margin: EdgeInsets.symmetric(
          horizontal: height > width ? padding : 0,
          vertical: height > width ? 0 : padding),
      decoration: BoxDecoration(color: color),
    );
  }
}

class HSeparator extends StatelessWidget {
  final double? padding;
  final Color? color;

  const HSeparator({super.key, this.padding, this.color});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (ctx, constraint) {
      return Separator(
        height: 2,
        width: constraint.maxWidth,
        padding: padding ?? 16,
        color: color ?? Theme.of(context).colorScheme.surface,
      );
    });
  }
}

class VSeparator extends StatelessWidget {
  final double? padding;
  final Color? color;

  const VSeparator({super.key, this.padding, this.color});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (ctx, constraint) {
      return Separator(
        width: 2,
        height: constraint.maxHeight,
        padding: padding ?? 16,
        color: color ?? Theme.of(context).colorScheme.surface,
      );
    });
  }
}