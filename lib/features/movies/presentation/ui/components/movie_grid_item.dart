import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../model/movie.dart';
import '../../../../../shared_widgets/app_network_image.dart';
import '../../../../../shared_widgets/app_text.dart';
import '../../../../../utils/constants.dart';
import '../../../../../utils/theme/colors.dart';

class MovieGridItem extends StatelessWidget {
  const MovieGridItem({super.key,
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
                decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(8)),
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
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(200)),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 4,
                children: [
                  AppTextAs(movie.voteAverage!.toString()),
                  SvgPicture.asset('assets/icons/star.svg',
                      height: 14,
                      width: 14,
                      colorFilter: ColorFilter.mode(
                        context.colors.onTertiaryContainer,
                        BlendMode.srcIn,
                      )),
                ],
              ),
            ),
          ),
        )
    ]);
  }
}
