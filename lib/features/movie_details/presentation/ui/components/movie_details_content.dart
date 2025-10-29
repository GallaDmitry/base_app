import 'package:base_app/features/movie_details/model/movie_details.dart';
import 'package:base_app/shared_widgets/app_chip.dart';
import 'package:base_app/shared_widgets/app_text.dart';
import 'package:base_app/utils/constants.dart';
import 'package:base_app/utils/helpers/date_time_formatters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'movie_details_page_header.dart';

class MovieDetailsContent extends ConsumerWidget {
  final MovieDetails? movieDetails;

  const MovieDetailsContent({
    super.key,
    this.movieDetails,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: MovieDetailsPageHeader(
            ref: ref,
            context: context,
            movieDetails: movieDetails,
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: kAppHPadding).copyWith(bottom: kAppVPadding),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                gapH16,
                AppTextHl(
                  movieDetails?.title ?? 'Unknown Title',
                ),
                if (movieDetails?.overview != null) ...[gapH8, AppTextBm(movieDetails!.overview!)],
                gapH32,
                Row(
                  spacing: 8,
                  children: [
                    if (movieDetails?.releaseDate != null)...[
                      AppChip(
                        text: getStringDate(movieDetails!.releaseDate!),
                        color: Colors.white,
                      ),
                    ],
                    if (movieDetails?.rating != null)...[
                      AppChip(
                        text: movieDetails!.rating!.toString(),
                        color: Colors.white,
                        iconPath: 'assets/icons/star.svg',
                      ),
                    ],
                  ],
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
