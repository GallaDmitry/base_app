import 'package:base_app/features/movie_details/model/movie_details.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../repository/movie_details_repository.dart';

part 'movie_details_service.g.dart';

class MovieDetailsService {
  final MovieDetailsRepository _movieDetailsRepository;
  MovieDetailsService(this._movieDetailsRepository);

  Future<MovieDetails?> getMovieDetails(int movieId) async {
    final response = await _movieDetailsRepository.getMovieDetails(movieId);
    return _parseMovieDetails(response);
  }

  MovieDetails? _parseMovieDetails(dynamic response) {
    if (response is Map<String, dynamic>) {
      return MovieDetails.fromJson(response);
    } else {
      return null;
    }
  }
}

@riverpod
MovieDetailsService movieDetailsService(MovieDetailsServiceRef ref) {
  return MovieDetailsService(
    ref.watch(movieDetailsRepositoryProvider),
  );
}