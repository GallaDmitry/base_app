import 'package:base_app/api/endpoints.dart';
import 'package:base_app/features/movie_details/model/movie_details.dart';
import 'package:base_app/shared_repository/base_repository.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../api/dio_provider.dart';
import '../../../exceptions/api_exception.dart';

part 'movie_details_repository.g.dart';
class MovieDetailsRepository extends BaseApiRepository {
  MovieDetailsRepository(super.api);

  Future<MovieDetails> getMovieDetails(int movieId) async {
    try {
      final response = await api.get('${Endpoints.movieDetails}/$movieId');
      return response.data;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException();
      }
      rethrow;
    }
  }
}

@riverpod
MovieDetailsRepository movieDetailsRepository(MovieDetailsRepositoryRef ref) {
  return MovieDetailsRepository(ref.watch(dioProvider));
}