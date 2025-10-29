import 'package:base_app/features/movies/presentation/controller/movies_controller.dart';
import 'package:base_app/features/movies/presentation/ui/components/movie_grid_item.dart';
import 'package:base_app/features/movies/presentation/ui/movies_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import '../../../../base_robot.dart';
import '../../../../fake_data.dart';
import '../../../../mocks.dart';

void main() {
  late ProviderContainer container;
  late MoviesController moviesInitController;

  setUp(() {
    moviesInitController = MockMoviesController();

    container = ProviderContainer(overrides: [
      moviesControllerProvider.overrideWith(() => moviesInitController),
    ]);
  });

  tearDown(()=>container.dispose());

  group('Movies screen test widget', () {
    testWidgets('''Case1:
   show initial loading state when movies are being fetched
    ''', (WidgetTester tester) async {
      final r = BaseRobot(tester);
      await r.pumpRouterWidget(MoviesScreen(), container);
      r.findOneWidgetByKey(const Key('movies_grid_skeleton'));
    });

    testWidgets('''Case2:
  show movies grid when movies are fetched successfully
  and tiles are displayed correctly with poster, title and average vote
''', (WidgetTester tester) async {
      final r = BaseRobot(tester);
      await r.pumpRouterWidget(MoviesScreen(), container);
      await tester.pump();

      r.findOneWidgetByKey(const Key('movies_grid'));

      final tileFinder = find.byType(MovieGridItem);
      expect(tileFinder, findsNWidgets(mockedMovies.length));

      for (final movie in mockedMovies) {
        r.findOneWidgetByKey(Key('movie_poster_${movie.id}'));
        r.findOneWidgetByText(movie.title ?? '');
        if (movie.voteAverage != null) {
          r.findOneWidgetByText(movie.voteAverage.toString());
        }
      }
    });
    testWidgets('''Case3:
  show empty state when no movies are fetched
    ''', (WidgetTester tester) async {
      final emptyController = MockMoviesController(
        buildOverride: () => [],
      );
      final emptyContainer = ProviderContainer(overrides: [
        moviesControllerProvider.overrideWith(() => emptyController),
      ]);
      addTearDown(()=>emptyContainer.dispose());

      final r = BaseRobot(tester);
      await r.pumpRouterWidget(MoviesScreen(), emptyContainer);
      await tester.pumpAndSettle();

      r.findOneWidgetByKey(const Key('movies_empty_state'));

    });
    testWidgets('''Case4:
  show error state when error occurs during fetching movies;
  verify retry button
  on tap triggers movies refresh
    ''', (WidgetTester tester) async {
      bool isRefreshed = false;
      final errorController = MockMoviesController(
        buildOverride: () => throw Exception('Failed to fetch movies'),
        buildRefreshOverride: () async {
          isRefreshed = true;
        }
      );
      final errorContainer = ProviderContainer(overrides: [
        moviesControllerProvider.overrideWith(() => errorController),
      ]);
      addTearDown(()=>errorContainer.dispose());

      final r = BaseRobot(tester);
      await r.pumpRouterWidget(MoviesScreen(), errorContainer);
      await tester.pumpAndSettle();
      r.findOneWidgetByKey(const Key('movies_error_state'));

      final refreshButtonFinder = find.text('Riprova');
      expect(refreshButtonFinder, findsOneWidget);
      await tester.tap(refreshButtonFinder);
      await tester.pumpAndSettle();
      expect(isRefreshed, isTrue);
    });

    testWidgets('''Case5:
  verify refresh indicator triggers movies refresh
    ''', (WidgetTester tester) async {
      bool isRefreshed = false;
      final refreshController = MockMoviesController(
          buildRefreshOverride: () async {
          isRefreshed = true;
        }
      );
      final refreshContainer = ProviderContainer(overrides: [
        moviesControllerProvider.overrideWith(() => refreshController),
      ]);
      addTearDown(()=>refreshContainer.dispose());
      final r = BaseRobot(tester);
      await r.pumpRouterWidget(MoviesScreen(), refreshContainer);
      await tester.pump();

      final refreshIndicatorFinder = find.byType(RefreshIndicator);
      expect(refreshIndicatorFinder, findsOneWidget);

      await tester.drag(refreshIndicatorFinder, const Offset(0, 300));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      expect(isRefreshed, isTrue);
    });
  });
}
