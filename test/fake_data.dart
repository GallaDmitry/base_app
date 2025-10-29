import 'package:base_app/shared_models/app_user.dart';
import 'package:base_app/features/movies/model/movie.dart';
import 'package:dio/dio.dart';

Response fakeResponse(Map<String, dynamic>? data) => Response(
      requestOptions: RequestOptions(path: ''),
      data: data,
    );

const Map<String, dynamic> successfulUserResponse = {
  'success': true,
  'user': {
    'id': 1,
    'email': 'test@test.it',
    'name': 'test',
    'username': 'test',
    'personal_access_token': 'token'
  }
};

final AppUser fakeUser = AppUser.fromJson(successfulUserResponse['user']);

final Map<String, dynamic> successfulMoviesResponse = {
  "page": 1,
  "results": [
    {
      "id": 934433,
      "title": "Scream VI",
      "poster_path": "/wDWwtvkRRlgTiUr6TyLSMX8FCuZ.jpg",
      "vote_average": 7.374,
    },
    {
      "id": 868759,
      "title": "Ghosted",
      "poster_path": "/liLN69YgoovHVgmlHJ876PKi5Yi.jpg",
      "vote_average": 7.318,
    },
  ],
  "total_pages": 500,
  "total_results": 10000
};

final List<Movie> mockedMovies = successfulMoviesResponse['results']
    .map<Movie>((m) => Movie.fromJson(m))
    .toList();
