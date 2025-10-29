import 'package:base_app/api/endpoints.dart';
import 'package:base_app/exceptions/api_exception.dart';
import 'package:base_app/features/movies/repository/movies_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../fake_data.dart';
import '../../../mocks.dart';

void main() {
  late Dio mockApi;
  late MoviesRepository moviesRepository;

  setUp(() {
    mockApi = MockApi();
    moviesRepository = MoviesRepository(mockApi);
  });

  group('getMovies', () {
    test('''Case1:
    should return data when the API call is successful
    ''', () async {
      when(() => mockApi.get(
            Endpoints.trendingMovies,
          )).thenAnswer(
        (_) async => fakeResponse(successfulMoviesResponse),
      );

      final result = await moviesRepository.getMovies();

      expect(result, successfulMoviesResponse);
      verify(() => mockApi.get(
            Endpoints.trendingMovies,
          )).called(1);
    });

    test('''Case2:
    should throw an exception when the API call fails
    ''', () async {
      when(() => mockApi.get(
            Endpoints.trendingMovies,
          )).thenThrow(Exception('Network error'));

      expect(
        () => moviesRepository.getMovies(),
        throwsA(isA<Exception>()),
      );

      verify(() => mockApi.get(
            Endpoints.trendingMovies,
          )).called(1);
    });

    test('''Case3:
    should throw UnauthorizedException when user is not logged in
    ''', () async {
      when(() => mockApi.get(
            Endpoints.trendingMovies,
          )).thenThrow(DioException(
        requestOptions: RequestOptions(path: Endpoints.trendingMovies),
        response: Response(
          requestOptions: RequestOptions(path: Endpoints.trendingMovies),
          statusCode: 401,
        ),
      ));
      expect(
        () => moviesRepository.getMovies(),
        throwsA(isA<UnauthorizedException>()),
      );
      verify(() => mockApi.get(
            Endpoints.trendingMovies,
          )).called(1);
    });
  });
}
