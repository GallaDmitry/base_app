class Env {
  static String get sentryDsn => const String.fromEnvironment('SENTRY_DSN');
  static String get appStoreId => const String.fromEnvironment('APP_STORE_ID');
  static String get mixpanelProjectToken => const String.fromEnvironment('MIXPANEL_PROJECT_TOKEN');
  static String get theMovieDbApiKey => const String.fromEnvironment('THEMOVIEDB_API_KEY');
}