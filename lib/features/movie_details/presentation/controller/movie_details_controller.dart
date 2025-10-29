import 'package:base_app/features/movie_details/application/movie_details_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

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
}