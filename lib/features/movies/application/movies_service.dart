import 'dart:developer';

import 'package:base_app/features/movies/repository/movies_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../shared_models/movie.dart';

part 'movies_service.g.dart';

class MoviesService {
  final MoviesRepository _moviesRepository;
  MoviesService(this._moviesRepository);

  Future<List<Movie>> getMovies({Map<String, dynamic>? query}) async {
    final response = await _moviesRepository.getMovies(query);

    return _parseMovies(response);
  }

  List<Movie> _parseMovies(dynamic response) {
    final results = (response is Map ? response['results'] : null) as List<dynamic>?;
    if (results == null) return [];
    final movies = <Movie>[];
    for (final item in results) {
      if (item is Map<String, dynamic>) {
        try {
          movies.add(Movie.fromJson(item));
        } catch (e) {
          log('Parsing error for item: $e');
        }
      }
    }
    return movies;
  }
}

@riverpod
MoviesService moviesService(MoviesServiceRef ref) {
  return MoviesService(
    ref.watch(moviesRepositoryProvider),
  );
}