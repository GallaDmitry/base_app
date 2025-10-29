import 'dart:async';

import 'package:base_app/features/movies/application/movies_service.dart';
import 'package:base_app/features/movies/model/movie.dart';
import 'package:base_app/features/movies/presentation/controller/movies_controller.dart';
import 'package:base_app/features/movies/repository/movies_repository.dart';
import 'package:base_app/features/shared_features/auth/application/login_service.dart';
import 'package:base_app/features/shared_features/auth/presentation/controller/user_controller.dart';
import 'package:base_app/features/shared_features/auth/repository/auth_repository.dart';
import 'package:base_app/features/shared_features/user_profile/repository/user_repository.dart';
import 'package:base_app/shared_models/app_user.dart';
import 'package:base_app/shared_repository/local_storage_repository.dart';
import 'package:base_app/shared_repository/secure_storage_repository.dart';
import 'package:base_app/utils/monitoring/firebase_analytics_client.dart';
import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'fake_data.dart';

class Listener<T> extends Mock {
  void call(T? previous, T next);
}

///GENERAL
class MockGoRouter extends Mock implements GoRouter {}
class MockApi extends Mock implements Dio {}
class MockLocalStorageRepository extends Mock implements LocalStorageRepository {}
class MockSecureStorage extends Mock implements SecureStorageRepository {}

///AUTH
class MockAuthRepository extends Mock implements AuthRepository {}
class MockLoginService extends Mock implements LoginService {}
class MockUserController extends Notifier<AppUser?> with Mock implements UserController{}
class MockUserControllerInit extends Notifier<AppUser?> with Mock implements UserController {
  @override
  AppUser? build() {
    return fakeUser;
  }
}

///USER PROFILE
class MockUserRepository extends Mock implements UserRepository {}

///FIREBASE
class MockFirebaseApp extends Mock implements FirebaseApp {}
class MockFirebaseAnalytics extends Mock implements FirebaseAnalyticsClient {}

///MOVIES
class MockMoviesRepository extends Mock implements MoviesRepository {}
class MockMoviesService extends Mock implements MoviesService {}
class MockMoviesController extends AsyncNotifier<List<Movie>> with Mock implements MoviesController {

  final FutureOr<List<Movie>> Function()? buildOverride;
  final Future<void> Function()? buildRefreshOverride;

  MockMoviesController({this.buildOverride, this.buildRefreshOverride});

  @override
  FutureOr<List<Movie>> build() async {
    return buildOverride?.call() ?? mockedMovies;
  }

  @override
  Future<void> refresh() async {
    if (buildRefreshOverride != null) {
      buildRefreshOverride!.call();
    }
  }
}