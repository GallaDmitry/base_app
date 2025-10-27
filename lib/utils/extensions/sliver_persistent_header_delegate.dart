import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';

class HeaderDelegate extends SliverPersistentHeaderDelegate {
  final double expandedHeight;
  final double collapsedHeight;
  final String headerText;
  final String imagePath;

  HeaderDelegate({
    required this.expandedHeight,
    required this.collapsedHeight,
    required this.headerText,
    required this.imagePath,
  });

  @override
  double get maxExtent => expandedHeight;

  @override
  double get minExtent => collapsedHeight;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final progress = shrinkOffset / maxExtent;
    double alignmentX = -1;
    double alignmentY = 1;
    double size = 24;
    double opacity = 1;
    if (progress > 0.5) {
      alignmentX = -1 + 2 * (progress - 0.5);
      alignmentY = 1 - 2 * (progress - 0.5);
      size = 24 * (1 - progress + 0.5).clamp(0.75, 1.0);
      opacity = 1 - (progress - 0.5) * 2;
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: Opacity(
            opacity: opacity,
            child: Image(
              fit: BoxFit.cover,
              image: AssetImage(imagePath),
              errorBuilder: (context, error, stackTrace) {
                return Image.network(
                  'https://picsum.photos/seed/picsum/200/300',
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.arrow_back),
          ),
        ),
        Container(
          alignment: Alignment(alignmentX, alignmentY),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primaryContainer.withOpacity(0),
                Theme.of(context).colorScheme.primaryContainer.withOpacity(.75),
              ],
              begin: Alignment.center,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Text(
            headerText,
            style: TextStyle(
              color: context.colors.onSurface,
              fontWeight: FontWeight.bold,
              fontSize: size,
            ),
          ),
        ),
      ],
    );
  }

  @override
  bool shouldRebuild(HeaderDelegate oldDelegate) {
    return expandedHeight != oldDelegate.expandedHeight ||
        collapsedHeight != oldDelegate.collapsedHeight ||
        headerText != oldDelegate.headerText ||
        imagePath != oldDelegate.imagePath;
  }
}
