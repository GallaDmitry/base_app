import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../shared_models/movie.dart';
import '../../repository/movies_repository.dart';

part 'movies_controller.g.dart';

@Riverpod(keepAlive: true)
class MoviesController extends _$MoviesController {
  final _defaultQuery = {'language': 'it-IT', 'page': 1};

  @override
  FutureOr<List<Movie>> build() async {
    return _fetchMovies(_defaultQuery);
  }

  Future<List<Movie>> _fetchMovies(Map<String, dynamic> query) async {
    final response = await ref.read(moviesRepositoryProvider).getMovies(query);
    final List<Movie> movies = (response['results'] ?? [])
        .map<Movie>((m) => Movie.fromJson(m))
        .toList();
    return movies;
  }

  Future<void> fetchMovies(Map<String, dynamic> query) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return await _fetchMovies(query);
    });
  }

  Future<void> refresh() async {
    await fetchMovies(_defaultQuery);
  }
}
