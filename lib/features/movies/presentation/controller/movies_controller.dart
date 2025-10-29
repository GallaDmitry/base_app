import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../shared_models/movie.dart';
import '../../application/movies_service.dart';

part 'movies_controller.g.dart';

@Riverpod(keepAlive: true)
class MoviesController extends _$MoviesController {
  static final defaultQuery = {'language': 'it-IT', 'page': 1};

  @override
  FutureOr<List<Movie>> build() async {
    return _getMovies(defaultQuery);
  }

  Future<List<Movie>> _getMovies([Map<String, dynamic>? query]) async {
    return ref.read(moviesServiceProvider).getMovies(query: query);
  }

  Future<void> getMovies([Map<String, dynamic>? query]) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return await _getMovies(query);
    });
  }

  Future<void> refresh() async {
    await getMovies(defaultQuery);
  }
}
