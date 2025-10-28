import 'package:base_app/shared_widgets/shimmer_skeleton.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/constants.dart';

class MoviesGridSkeleton extends StatelessWidget {
  const MoviesGridSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return  GridView.builder(
      padding: EdgeInsets.symmetric(vertical: kAppVPadding),
      itemCount: 6,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.6,
      ),
      itemBuilder: (_, __) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
              ),
                child: ShimmerSkeleton())),
            gapH4,
            ShimmerSkeleton(
              height: context.textTheme.bodySmall!.fontSize!,
              width: 100,
            ),
          ],
        );
      }
    );
  }
}
