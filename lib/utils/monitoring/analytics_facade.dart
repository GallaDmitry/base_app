import 'dart:async';

import 'package:base_app/features/shared_features/auth/presentation/controller/user_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:base_app/utils/monitoring/analytics_client.dart';
import 'package:base_app/utils/monitoring/firebase_analytics_client.dart';
import 'package:base_app/utils/monitoring/logger_analytics_client.dart';

part 'analytics_facade.g.dart';

class AnalyticsFacade implements AnalyticsClient {
  const AnalyticsFacade(this.clients);

  final List<AnalyticsClient> clients;

  @override
  Future<void> setAnalyticsCollectionEnabled(bool enabled) => _dispatch(
        (c) => c.setAnalyticsCollectionEnabled(enabled),
      );

  @override
  Future<void> identifyUser(String userId) => _dispatch(
        (c) => c.identifyUser(userId),
      );

  @override
  Future<void> resetUser() => _dispatch(
        (c) => c.resetUser(),
      );

  @override
  Future<void> trackScreenView(String routeName, String action) => _dispatch(
        (c) => c.trackScreenView(routeName, action),
      );

  @override
  Future<void> trackAnonymousLogin() => _dispatch(
        (c) => c.trackAnonymousLogin(),
      );

  Future<void> _dispatch(
      Future<void> Function(AnalyticsClient client) work) async {
    for (var client in clients) {
      await work(client);
    }
  }
}

@Riverpod(keepAlive: true)
AnalyticsFacade analyticsFacade(AnalyticsFacadeRef ref) {
  //final mixpanelAnalyticsClient =
  //    ref.watch(mixpanelAnalyticsClientProvider).requireValue;
  final firebaseAnalyticsClient = ref.watch(firebaseAnalyticsClientProvider);
  return AnalyticsFacade([
    //mixpanelAnalyticsClient,
    firebaseAnalyticsClient,
    if (!kReleaseMode) const LoggerAnalyticsClient(),
  ]);
}

class AnalyticsUserIdentityService {
  AnalyticsUserIdentityService(this.ref) {
    ref.listen(userControllerProvider, (_, user) {
      if (user != null) {
        if (user.isGuest) {
          unawaited(ref.read(analyticsFacadeProvider).trackAnonymousLogin());
        } else {
          unawaited(ref
              .read(analyticsFacadeProvider)
              .identifyUser(user.id.toString()));
        }
      } else {
        unawaited(ref.read(analyticsFacadeProvider).resetUser());
      }
    });
  }

  final Ref ref;
}

@Riverpod(keepAlive: true)
AnalyticsUserIdentityService analyticsUserIdentityService(
    AnalyticsUserIdentityServiceRef ref) {
  return AnalyticsUserIdentityService(ref);
}
