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
/*
  Future<List<Movie>> searchMovies(String query) async {
    final response = await ref.read(moviesRepositoryProvider).getMovies({
      'language': 'it-IT',
      'query': query,
      'page': 1,
    });
    return _parseMovies(response);
  }*/

  List<Movie> _parseMovies(dynamic response) {
    final results = response?['results'] ?? [];
    return results.map<Movie>((m) => Movie.fromJson(m)).toList();
  }
}

@riverpod
MoviesService moviesService(MoviesServiceRef ref) {
  return MoviesService(
    ref.watch(moviesRepositoryProvider),
  );
}