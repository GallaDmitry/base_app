import 'dart:async';

import 'package:base_app/features/movies/application/movies_service.dart';
import 'package:base_app/features/movies/presentation/controller/movies_controller.dart';
import 'package:base_app/features/movies/repository/movies_repository.dart';
import 'package:base_app/features/movies/model/movie.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fake_data.dart';
import '../../../../mocks.dart';

void main() {
  late ProviderContainer container;
  late MoviesRepository moviesRepository;
  late MoviesService moviesService;
  setUp(() {
    moviesRepository = MockMoviesRepository();
    moviesService = MockMoviesService();
    container = ProviderContainer(overrides: [
      moviesControllerProvider.overrideWith(MoviesController.new),
      moviesRepositoryProvider.overrideWith((ref) => moviesRepository),
      moviesServiceProvider.overrideWith((ref) => moviesService),
    ]);
    addTearDown(container.dispose);
  });
  state() => container.read(moviesControllerProvider);
  notifier() => container.read(moviesControllerProvider.notifier);
  test('build: initial state is given by moviesControllerProvider', () {
    expect(state(), AsyncLoading<List<Movie>>());
  });

  group('Movies controller', () {
    test('''Case1:
      When: getMovies() is called successfully
      Then: state is updated with the list of movies
      ''', () async {
      when(() => moviesService.getMovies()).thenAnswer((_) async => mockedMovies);
      await notifier().getMovies();
      expect(state(), isA<AsyncData<List<Movie>>>());
      expect(state().value, equals(mockedMovies));
      verify(() => moviesService.getMovies()).called(1);
    });

    test('''Case2:
    when: getMovies() is calling
    then: state is updated with AsyncLoading
    ''', () async {
      final completer = Completer<List<Movie>>();
      when(() => moviesService.getMovies())
          .thenAnswer((_) => completer.future);
      final future = notifier().getMovies();
      expect(state(), isA<AsyncLoading<List<Movie>>>());
      completer.complete(mockedMovies);
      await future;
    });

    test('''Case3:
      When: getMovies() is called unsuccessfully
      Then: state updates with AsyncError
      ''', () async {
      when(() => moviesService.getMovies())
          .thenThrow(Exception('Network error'));

      await notifier().getMovies();
      expect(state(), isA<AsyncError<List<Movie>>>());
      expect(state().error, isA<Exception>());
      expect((state().error as Exception).toString(), contains('Network error'));
    });

    test('''Case4:
      When: refresh() is called
      Then: getMovies() is called successfully and state is updated
      ''', () async {
      //simulazione della chiamata iniziale di auto-build
      when(() => moviesService.getMovies(query: MoviesController.defaultQuery))
          .thenAnswer((_) async => mockedMovies);

      //prima chiamata
      final controller = notifier();

      //reset dello stato per simulare una nuova chiamata
      reset(moviesService);
      //se non si resetta, ci sono 2 chiamate totali e il test fallisce
      when(() => moviesService.getMovies(query: MoviesController.defaultQuery)).thenAnswer((_) async => mockedMovies);
      await controller.refresh();
      expect(state(), isA<AsyncData<List<Movie>>>());
      expect(state().value, equals(mockedMovies));
      verify(() => moviesService.getMovies(query: MoviesController.defaultQuery)).called(1);
    });
  });
}
