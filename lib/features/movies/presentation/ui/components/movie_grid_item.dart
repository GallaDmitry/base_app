import 'package:base_app/shared_widgets/app_chip.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../model/movie.dart';
import '../../../../../shared_widgets/app_network_image.dart';
import '../../../../../shared_widgets/app_text.dart';
import '../../../../../utils/constants.dart';
import '../../../../../utils/theme/colors.dart';

class MovieGridItem extends StatelessWidget {
  const MovieGridItem({
    super.key,
    required this.movie,
  });

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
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
            ))
    ]);
  }
}
