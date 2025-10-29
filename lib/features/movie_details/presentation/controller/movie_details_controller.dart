import 'package:base_app/features/movie_details/application/movie_details_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../shared_repository/local_db/app_database.dart';
import '../../../../shared_repository/local_db/favorites_dao.dart';
import '../../../../utils/helpers/date_time_formatters.dart';
import '../../model/movie_details.dart';

part 'movie_details_controller.g.dart';

@Riverpod(keepAlive: true)
class MovieDetailsController extends _$MovieDetailsController {
  @override
  FutureOr<MovieDetails?> build(int movieId) async {
    return _getMovieDetails(movieId);
  }

  Future<MovieDetails?> _getMovieDetails(int movieId) async {
    return ref.read(movieDetailsServiceProvider).getMovieDetails(movieId);
  }

  Future<void> getMovieDetails(int movieId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return await _getMovieDetails(movieId);
    });
  }

  void toggleFavorite(MovieDetails movieDetails) async {
    final dao = ref.read(favoritesDaoProvider);
    final isFavorite = await dao.isFavorite(movieDetails.id);
    if (isFavorite) {
      await dao.removeFavorite(movieDetails.id);
    } else {
      final favoriteData = FavoriteData(
          id: movieDetails.id,
          title: movieDetails.title,
          posterPath: movieDetails.posterPath,
          overview: movieDetails.overview,
          releaseDate: movieDetails.releaseDate != null
              ? getStringDateForRequest(movieDetails.releaseDate!)
              : null);
      await dao.addFavorite(favoriteData);
    }
  }
}

final isFavoriteProvider = StreamProvider.family<bool, int>((ref, movieId) {
  final dao = ref.watch(favoritesDaoProvider);
  return dao
      .watchFavorites()
      .map((favorites) => favorites.any((f) => f.id == movieId));
});