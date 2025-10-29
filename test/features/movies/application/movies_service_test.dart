import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:base_app/features/movies/application/movies_service.dart';
import 'package:base_app/features/movies/repository/movies_repository.dart';
import 'package:base_app/features/movies/model/movie.dart';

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
    test('''Case1:
      When: getMovies is called with success and valid response with data
        ''', () async {
      when(() => moviesRepository.getMovies()).thenAnswer((_) async => successfulMoviesResponse);

      final result = await container.read(moviesServiceProvider).getMovies();

      expect(result, isA<List<Movie>>());
      expect(result.first.title, equals('Scream VI'));

      verify(
        () => moviesRepository.getMovies(),
      ).called(1);
    });

    test(''' Case2:
      When: getMovies is called with success but empty results
    ''', () async {
      when(() => moviesRepository.getMovies()).thenAnswer((_) async => {'results': []});

      final result = await container.read(moviesServiceProvider).getMovies();

      expect(result, isEmpty);
      verify(() => moviesRepository.getMovies()).called(1);
    });

    test('''Case 3:
      When: getMovies is called and repository throws an exception
    ''', () async {
      when(() => moviesRepository.getMovies()).thenThrow(Exception('Network error'));

      expect(
        () async => container.read(moviesServiceProvider).getMovies(),
        throwsA(isA<Exception>()),
      );
      verify(() => moviesRepository.getMovies()).called(1);
    });
    test('''Case 4:
  When: getMovies is called and returns null''', () async {
      when(() => moviesRepository.getMovies()).thenAnswer((_) async => null);

      final result = await container.read(moviesServiceProvider).getMovies();

      expect(result, isEmpty);
    });
    test('''Case 5:
  When: getMovies is called and returns malformed data
''', () async {
      when(() => moviesRepository.getMovies()).thenAnswer((_) async => {'results': 'not_a_list'});
      expect(
        () async => container.read(moviesServiceProvider).getMovies(),
        throwsA(isA<TypeError>()),
      );
    });
  });
}
