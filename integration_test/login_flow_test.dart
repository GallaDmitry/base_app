import 'package:base_app/api/dio_provider.dart';
import 'package:base_app/api/endpoints.dart';
import 'package:base_app/api/interceptors/loading_state_interceptor.dart';
import 'package:base_app/api/interceptors/token_interceptor.dart';
import 'package:base_app/features/shared_features/auth/repository/auth_repository.dart';
import 'package:base_app/features/shared_features/user_profile/presentation/controller/settings_controller.dart';
import 'package:base_app/main.dart';
import 'package:base_app/shared_models/app_settings.dart';
import 'package:base_app/shared_repository/local_storage_repository.dart';
import 'package:base_app/utils/helpers/app_version_provider.dart';
import 'package:base_app/utils/monitoring/firebase_analytics_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:integration_test/integration_test.dart';

import '../test/fake_data.dart';
import '../test/features/shared_features/auth/auth_robot.dart';
import '../test/mocks.dart';


void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  late ProviderContainer container;
  late LocalStorageRepository localStorageRepository;
  late FirebaseAnalyticsClient firebaseAnalyticsClient;
  late Dio dio;

  setUp(
        () {
      ///LOCAL STORAGE MOCK
      localStorageRepository = MockLocalStorageRepository();
      when(() => localStorageRepository.saveWithKey(any(), any()))
          .thenAnswer((_) => Future.value(null));

      dio = MockApi();
      firebaseAnalyticsClient = MockFirebaseAnalytics();

      container = ProviderContainer(
        overrides: [
          dioProvider.overrideWith((ref) {
            final interceptors = Interceptors();
            interceptors.add(TokenInterceptor(ref));
            interceptors.add(LoadingStateInterceptor(ref));

            when(() => dio.interceptors).thenReturn(interceptors);
            return dio;
          }),
          currentUserProvider.overrideWith((ref) => null),
          credentialsProvider
              .overrideWith((ref) => ['test@test.it', 'PasswordTest']),
          localStorageRepositoryProvider
              .overrideWith((ref) => localStorageRepository),
          savedSettingsProvider.overrideWith((ref) => AppSettings()),
          appVersionProvider.overrideWith((ref) => '1.0.0'),
          firebaseProvider.overrideWith((ref) => MockFirebaseApp()),
          firebaseAnalyticsClientProvider
              .overrideWith((ref) => firebaseAnalyticsClient),
        ],
      );
    },
  );

  testWidgets(
      'Successful login flow: user enters credentials and is redirected to Home Screen',
          (WidgetTester tester) async {
        final r = AuthRobot(tester);
        await r.pumpApp(container);

        when(() => dio.post(Endpoints.login, data: any(named: 'data')))
            .thenAnswer((_) => Future.value(fakeResponse(successfulUserResponse)));
        when(() => firebaseAnalyticsClient.identifyUser(any()))
            .thenAnswer((_) => Future.value(null));

        await r.enterCredentialsAndLogin('test@test.it', 'password');
        r.findOneWidgetByText('Home Screen');
      });

  testWidgets(
      'Successful register flow: user enters credentials and is redirected to Home Screen',
          (WidgetTester tester) async {
        final r = AuthRobot(tester);
        await r.pumpApp(container);

        when(() => dio.post(Endpoints.register, data: any(named: 'data')))
            .thenAnswer((_) => Future.value(fakeResponse(successfulUserResponse)));
        when(() => firebaseAnalyticsClient.identifyUser(any()))
            .thenAnswer((_) => Future.value(null));

        await r.tapByKey(const Key('register_button'));
        await r.registerWithInfo('test@test.it', 'userName', 'password');
        r.findOneWidgetByText('Home Screen');
      });
}
