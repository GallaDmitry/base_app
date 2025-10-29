class Endpoints {
  static const localHost = 'http://localhost:8000';
  static const themoviedbUrl = 'https://api.themoviedb.org/3';
  static const themoviedbImageUrl = 'https://image.tmdb.org/t/p/original';
  static const String baseUrl = themoviedbUrl;

  /// Auth
  static const String login = '$baseUrl/api/login';
  static const String logout = '$baseUrl/api/logout';
  static const String register = '$baseUrl/api/register';
  static const String loginRemember = '$baseUrl/api/login-remember';
  static const String resetPassword = '$baseUrl/api/reset-password';
  static const String changePassword = '$baseUrl/api/change-password';

  /// User
  static const String user = '$baseUrl/api/user';

  /// Movies
  static const String trendingMovies = '$baseUrl/trending/movie/week';
  static const String movieDetails = '$baseUrl/movie'; // Append /{movie_id}
}