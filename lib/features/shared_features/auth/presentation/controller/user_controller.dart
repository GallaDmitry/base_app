import 'package:base_app/features/shared_features/auth/application/login_service.dart';
import 'package:base_app/features/shared_features/user_profile/repository/user_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../api/interceptors/token_interceptor.dart';
import '../../../../../shared_models/app_user.dart';
import '../../repository/auth_repository.dart';

part 'user_controller.g.dart';

@Riverpod(keepAlive: true)
class UserController extends _$UserController {
  @override
  AppUser? build() {
    return ref.read(currentUserProvider).requireValue;
  }

  guestLogin() => state = AppUser.guest();

  Future<void> login({
    required String username,
    required String password,
    required bool remember,
  }) async {
    final loggedUser = await ref.read(loginServiceProvider).login(
          email: username,
          password: password,
          remember: remember,
        );

    ref.read(tokenProvider.notifier).state = loggedUser.accessToken;
    state = loggedUser;
  }

  Future<void> register({
    required String email,
    required String username,
    required String password,
    required String confirmPassword,
  }) async {
    final registeredUser = await ref.read(authRepositoryProvider).register(
          email: email,
          username: username,
          password: password,
          confirmPassword: confirmPassword,
        );

    if (registeredUser != null) {
      ref.read(tokenProvider.notifier).state = registeredUser.accessToken;
      state = registeredUser;
    }
  }

  Future<void> logout() async {
    final didLogout = await ref.read(userRepositoryProvider).logout();
    if (didLogout) {
      ref.read(tokenProvider.notifier).state = null;
      state = null;
    }
  }
}
