import 'package:base_app/features/movie_details/presentation/controller/movie_details_controller.dart';
import 'package:base_app/features/movies/model/movie.dart';
import 'package:base_app/features/movies/presentation/controller/movies_controller.dart';
import 'package:base_app/shared_widgets/app_icon.dart';
import 'package:base_app/utils/constants.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../shared_repository/local_db/favorites_dao.dart';
import '../../../../../shared_widgets/app_network_image.dart';
import '../../../model/movie_details.dart';

class MovieDetailsPageHeader extends SliverPersistentHeaderDelegate {
  final BuildContext context;
  final WidgetRef ref;
  final MovieDetails? movieDetails;

  MovieDetailsPageHeader({required this.ref, required this.context, this.movieDetails});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox(
      height: maxExtent,
      child: Stack(
        fit: StackFit.expand,
        children: [if (shrinkOffset < maxExtent - minExtent) buildExpanded() else buildCollapsed()],
      ),
    );
  }

  Widget buildCollapsed() {
    return Container(
      height: kToolbarHeight,
      decoration: BoxDecoration(color: context.colors.surfaceContainer),
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top, left: 0, right: 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          backButton(context),
          Expanded(
            child: Text(
              movieDetails?.title ?? '',
              style: TextTheme.of(context).titleLarge,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          toggleFavoriteButton(
            context,
            ref,
            movieDetails: movieDetails,
          ),
        ],
      ),
    );
  }

  Widget buildExpanded() {
    return Stack(
      children: [
        AppNetworkImage(
          url: movieDetails?.backdropPath ?? '',
          width: MediaQuery.of(context).size.width,
          height: maxExtent,
        ),
        Container(color: Colors.black.withValues(alpha: 0.45)),
        Positioned(
          top: MediaQuery.of(context).padding.top,
          left: 0,
          right: 0,
          child: Container(
            height: kToolbarHeight,
            padding: EdgeInsets.symmetric(horizontal: kAppHPadding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                backButton(context, Colors.white),
                toggleFavoriteButton(context, ref, movieDetails: movieDetails, color: Colors.white),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  double get maxExtent => 400;

  @override
  double get minExtent => kToolbarHeight + MediaQuery.of(context).padding.top;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) => true;
}

Widget backButton(BuildContext context, [Color? color]) {
  return SizedBox(
    width: 64,
    child: AppIcon(
      iconName: 'arrow_left',
      color: color,
      onTap: () {
        context.pop();
      },
    ),
  );
}

Widget toggleFavoriteButton(BuildContext context, WidgetRef ref,
    {Color? color, MovieDetails? movieDetails}) {
  final asyncIsFav = ref.watch(isFavoriteProvider(movieDetails!.id));
  return asyncIsFav.when(
    data: (isFav) => SizedBox(
      width: 64,
      child: AppIcon(
        iconName: isFav ? 'star-fill' : 'star',
        color: color,
        onTap: () {
          ref
              .read(movieDetailsControllerProvider(movieDetails.id).notifier)
              .toggleFavorite(movieDetails);
        },
      ),
    ),
    loading: () => const SizedBox.shrink(),
    error: (_, __) => const SizedBox.shrink(),
  );
}
