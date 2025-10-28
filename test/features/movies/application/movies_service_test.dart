import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:base_app/features/movies/application/movies_service.dart';
import 'package:base_app/features/movies/repository/movies_repository.dart';
import 'package:base_app/shared_models/movie.dart';

import '../../../fake_data.dart';
import '../../../mocks.dart';

void main() {
  late ProviderContainer container;
  late MockMoviesRepository moviesRepository;

  setUp(() {
    moviesRepository = MockMoviesRepository();

    container = ProviderContainer(
      overrides: [
        moviesRepositoryProvider.overrideWithValue(moviesRepository),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('MoviesService', () {
    const queryParams = {'language': 'it-IT'};
    test('''Case1:
      When: getMovies is called with success and valid response with data
        ''', () async {
      when(() => moviesRepository.getMovies(queryParams))
          .thenAnswer((_) async => successfulMoviesResponse);

      final result = await container.read(moviesServiceProvider).getMovies(
            query: queryParams,
          );

      expect(result, isA<List<Movie>>());
      expect(result.first.title, equals('Scream VI'));

      verify(
        () => moviesRepository.getMovies(queryParams),
      ).called(1);
    });

    test(''' Case2:
      When: getMovies is called with success but empty results
    ''', () async {
      when(() => moviesRepository.getMovies(any())).thenAnswer((_) async => {'results': []});

      final result = await container.read(moviesServiceProvider).getMovies();

      expect(result, isEmpty);
      verify(() => moviesRepository.getMovies(any())).called(1);
    });

    test('''Case 3:
      When: getMovies is called and repository throws an exception
    ''', () async {
      when(() => moviesRepository.getMovies(any())).thenThrow(Exception('Network error'));

      expect(
        () async => container.read(moviesServiceProvider).getMovies(),
        throwsA(isA<Exception>()),
      );
      verify(() => moviesRepository.getMovies(any())).called(1);
    });
    test('''Case 4:
  When: getMovies is called and returns null''', () async {
      when(() => moviesRepository.getMovies(any())).thenAnswer((_) async => null);

      final result = await container.read(moviesServiceProvider).getMovies();

      expect(result, isEmpty);
    });
  });
}
