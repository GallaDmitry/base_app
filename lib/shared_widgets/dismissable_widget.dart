import 'package:flutter/material.dart';

import '../utils/theme/colors.dart';

class SwipeDismiss extends StatelessWidget {
  final Widget child;
  final Function onDismissed;
  final BorderRadius? borderRadius;

  const SwipeDismiss(
      {super.key, required this.child, required this.onDismissed, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Dismissible(
        key: key?? UniqueKey(),
        onDismissed: (_) => onDismissed(),
        background: Container(
          decoration: BoxDecoration(
            color: AppColors.textError,
            borderRadius: borderRadius ?? BorderRadius.zero,
          ),
          child: const Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 16.0),
              child: Icon(
                Icons.delete,
                color: Colors.white,
                size: 18.0,
              ),
            ),
          ),
        ),
        secondaryBackground: Container(
          decoration: BoxDecoration(
            color: AppColors.textError,
            borderRadius: borderRadius ?? BorderRadius.zero,
          ),
          child: const Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: Icon(
                Icons.delete,
                color: Colors.white,
                size: 18.0,
              ),
            ),
          ),
        ),
        child: child,
      ),
    );
  }
}