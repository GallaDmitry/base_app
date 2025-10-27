import 'package:flutter/material.dart';

import '../utils/extensions/sliver_persistent_header_delegate.dart';

class ScrollHeader extends StatelessWidget {
  final Widget child;
  final String title;
  final String imagePath;

  const ScrollHeader({
    super.key,
    required this.child,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: HeaderDelegate(
            expandedHeight: 200.0,
            collapsedHeight: 48,
            headerText: title,
            imagePath: imagePath,
          ),
        ),
        SliverToBoxAdapter(
          child: child,
        ),
      ],
    );
  }
}
