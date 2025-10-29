import 'package:base_app/features/movies/presentation/ui/components/movie_grid_item.dart';
import 'package:base_app/features/movies/model/movie.dart';
import 'package:flutter/material.dart';
import '../../../../../utils/constants.dart';

class MoviesGrid extends StatelessWidget {
  final List<Movie> movies;
  const MoviesGrid({super.key,
    required this.movies,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(vertical: kAppVPadding),
      itemCount: movies.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.6,
      ),
      itemBuilder: (_, index) {
        final movie = movies[index];
        return MovieGridItem(
          key: Key('movie_grid_item_${movie.id}'),
            movie: movie);
      },
    );
  }
}
