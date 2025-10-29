import 'package:base_app/routing/app_router.dart';
import 'package:base_app/shared_widgets/app_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../movie_details/presentation/controller/movie_details_controller.dart';
import '../../../model/movie.dart';
import '../../../../../shared_widgets/app_network_image.dart';
import '../../../../../shared_widgets/app_text.dart';
import '../../../../../utils/constants.dart';

class MovieGridItem extends ConsumerWidget {
  const MovieGridItem({
    super.key,
    required this.movie,
  });

  final Movie movie;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isFavoriteProvider(movie.id));
    return GestureDetector(
      onTap: () {
        context.pushNamed(RoutesName.movieDetails.name, pathParameters: {
          'id': movie.id.toString(),
        });
      },
      child: Stack(children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                  key: Key('movie_poster_${movie.id}'),
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
                  child: AppNetworkImage(url: movie.posterPath ?? '')),
            ),
            gapH4,
            AppTextBs(
              key: Key('movie_grid_item_title_${movie.id}'),
              movie.title ?? 'Unknown',
              maxLines: 1,
            )
          ],
        ),
        if (movie.voteAverage != null)
          Positioned(
              key: Key('movie_grid_item_average_vote_${movie.id}'),
              top: 8,
              right: 8,
              child: AppChip(
                text: movie.voteAverage!.toString(),
                iconPath: 'assets/icons/star.svg',
              )),
        if (isFavorite.value == true)
          Positioned(
            top: 8,
            left: 8,
            child: SvgPicture.asset(
              'assets/icons/star-fill.svg',
              width: 16,
              height: 16,
              colorFilter: ColorFilter.mode(Colors.yellow, BlendMode.srcIn),
            ),
          )
      ]),
    );
  }
}
