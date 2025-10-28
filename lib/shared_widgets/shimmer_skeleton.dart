import 'package:base_app/utils/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ShimmerSkeleton extends ConsumerStatefulWidget {
  const ShimmerSkeleton({
    this.width,
    this.height,
    this.margin,
    this.padding,
    this.isMultiline = false,
    this.lines = 3,
    super.key,
  });

  final double? width, height;
  final EdgeInsets? margin, padding;
  final bool isMultiline;
  final int lines;

  @override
  ConsumerState<ShimmerSkeleton> createState() => _ShimmerSkeletonState();
}

class _ShimmerSkeletonState extends ConsumerState<ShimmerSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shimmerController;
  late final Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: false);

    _shimmerAnimation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  Widget _multilineSkeleton(BuildContext context) {
    return Container(
      margin: widget.margin ?? EdgeInsets.zero,
      padding: widget.padding ?? EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(
          widget.lines,
          (index) => Container(
            margin: const EdgeInsets.only(bottom: 4),
            height: widget.height ?? 22,
            width: index == widget.lines - 1
                ? MediaQuery.of(context).size.width / 2
                : widget.width ?? double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.menuBgLight,
                  AppColors.menuBgLight.withValues(alpha: .3),
                ],
                stops: [
                  _shimmerController.value,
                  _shimmerController.value + 0.3,
                ],
              ),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmerAnimation,
      builder: (_, __) => widget.isMultiline
          ? _multilineSkeleton(context)
          : Container(
              height: widget.height ?? 22,
              width: widget.width ?? MediaQuery.of(context).size.width / 2,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.menuBgLight,
                    AppColors.menuBgLight.withValues(alpha: .3),
                  ],
                  stops: [
                    _shimmerController.value,
                    _shimmerController.value + 0.3,
                  ],
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              margin: widget.margin ?? EdgeInsets.zero,
            ),
    );
  }
}
