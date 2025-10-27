import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../shared_models/app_user.dart';
import '../../../../shared_repository/secure_storage_repository.dart';
import '../repository/auth_repository.dart';

part 'login_service.g.dart';

class LoginService {
  final AuthRepository _authRepository;
  final SecureStorageRepository _secureStorageRepository;

  LoginService(
    this._authRepository,
    this._secureStorageRepository,
  );

  Future<AppUser> login({
    required String email,
    required String password,
    required bool remember,
  }) async {
    final loggedUser = await _authRepository.login(
      email: email,
      password: password,
      remember: remember,
    );

    if (loggedUser != null) {
      if (remember) {
        _secureStorageRepository.saveMap({
          SecureStorageRepository.emailKey: email,
          SecureStorageRepository.passwordKey: password,
        });
      }

      _secureStorageRepository.saveData(
        SecureStorageRepository.rememberMeTokenKey,
        loggedUser.rememberMeToken ?? '',
      );

      return loggedUser;
    }

    throw Exception('Login failed');
  }
}

@riverpod
LoginService loginService(LoginServiceRef ref) {
  return LoginService(
    ref.watch(authRepositoryProvider),
    ref.watch(secureStorageRepositoryProvider),
  );
}
