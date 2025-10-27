abstract class AnalyticsClient {
  Future<void> setAnalyticsCollectionEnabled(bool enabled);

  Future<void> identifyUser(String userId);
  Future<void> resetUser();

  Future<void> trackScreenView(String routeName, String action);

  Future<void> trackAnonymousLogin();
}
