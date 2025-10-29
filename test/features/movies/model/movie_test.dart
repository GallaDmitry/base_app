import 'package:base_app/features/movies/model/movie.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Movie model', () {
    const movieJson = {
      'id': 1,
      'title': 'Dune 2',
      'vote_average': 8.3,
      'poster_path': '/dune2.jpg',
    };

    test('''Case1:
     fromJson() should correctly parse JSON into Movie
     ''', () {
      final movie = Movie.fromJson(movieJson);

      expect(movie.id, 1);
      expect(movie.title, 'Dune 2');
      expect(movie.voteAverage, 8.3);
      expect(movie.posterPath, '/dune2.jpg');
    });

    test('''Case2:
    toJson() should correctly convert Movie to Map
    ''', () {
      const movie = Movie(
        id: 2,
        title: 'Oppenheimer',
        voteAverage: 9.1,
        posterPath: '/oppenheimer.jpg',
      );

      final json = movie.toJson();

      expect(json, {
        'id': 2,
        'title': 'Oppenheimer',
        'vote_average': 9.1,
        'poster_path': '/oppenheimer.jpg',
      });
    });

    test('''Case3:
    Equatable should consider identical objects equal
    ''', () {
      const movieA = Movie(
        id: 1,
        title: 'Barbie',
        voteAverage: 7.2,
        posterPath: '/barbie.jpg',
      );
      const movieB = Movie(
        id: 1,
        title: 'Barbie',
        voteAverage: 7.2,
        posterPath: '/barbie.jpg',
      );

      expect(movieA, equals(movieB));
    });

    test('''Case4:
    fromJson() should handle nullable fields
    ''', () {
      const partialJson = {
        'id': 42,
        'title': null,
        'vote_average': null,
        // 'poster_path': null,
      };
      final movie = Movie.fromJson(partialJson);
      expect(movie.id, 42);
      expect(movie.title, isNull);
      expect(movie.posterPath, isNull);
      expect(movie.voteAverage, isNull);
    });
    test('''Case5:
    fromJson() should throw error on invalid data
    ''', () {
      const invalidJson = {
        'id': 'not_an_int',
        'title': 123,
        'vote_average': 'high',
        'poster_path': 456,
      };

      expect(() => Movie.fromJson(invalidJson), throwsA(isA<TypeError>()));
    });
  });
}
