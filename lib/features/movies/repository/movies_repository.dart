import 'package:base_app/api/endpoints.dart';
import 'package:base_app/shared_repository/base_repository.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../api/dio_provider.dart';
import '../../../exceptions/api_exception.dart';

part 'movies_repository.g.dart';

class MoviesRepository extends BaseApiRepository {
  MoviesRepository(super.api);

  Future<dynamic> getMovies([Map<String, dynamic>? query]) async {
    try {
      final response = await api.get(
        Endpoints.trendingMovies,
        queryParameters: query,
      );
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
MoviesRepository moviesRepository(MoviesRepositoryRef ref) {
  return MoviesRepository(ref.watch(dioProvider));
}
