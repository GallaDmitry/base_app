import 'dart:async';
import 'dart:developer';

import 'package:base_app/utils/monitoring/analytics_client.dart';

class LoggerAnalyticsClient implements AnalyticsClient {
  const LoggerAnalyticsClient();

  static const _name = 'Event';

  @override
  Future<void> setAnalyticsCollectionEnabled(bool enabled) async {
    log('setAnalyticsCollectionEnabled($enabled)', name: _name);
  }

  @override
  Future<void> identifyUser(String userId) async {
    log('identifyUser($userId)', name: _name);
  }

  @override
  Future<void> resetUser() async {
    log('resetUser', name: _name);
  }

  @override
  Future<void> trackScreenView(String routeName, String action) async {
    log('trackScreenView($routeName, $action)', name: 'Navigation');
  }

  @override
  Future<void> trackAnonymousLogin() async {
    log('trackAnonymousLogin', name: _name);
  }
}
