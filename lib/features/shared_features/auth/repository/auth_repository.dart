import 'package:base_app/api/dio_provider.dart';
import 'package:base_app/utils/helpers/getHash.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../api/endpoints.dart';
import '../../../../shared_models/app_user.dart';
import '../../../../shared_repository/base_repository.dart';
import '../../../../shared_repository/secure_storage_repository.dart';

part 'auth_repository.g.dart';

/// A repository class that handles all the authentication-related API calls.
///
/// This class extends the [BaseRepository] class and provides methods for user registration, login, password reset, and logout.
/// It also provides a method to retrieve the current logged-in user based on the provided access token.
/// The class uses the [ApiController] instance to make API requests and handles the response data accordingly.
class AuthRepository extends BaseApiRepository {
  AuthRepository(super.api);

  AppUser? _userFromResponse(Response? response) {
    return isSuccessful(response)
        ? AppUser.fromJson(response!.data['user'])
        : null;
  }

  /// Registers a new user with the given email, username, password, and confirmation password.
  ///
  /// Sends a POST request to the registration endpoint with the provided user details.
  /// Returns an [AppUser] object if the registration is successful, or null if it fails.
  Future<AppUser?> register({
    required String email,
    required String username,
    required String password,
    required String confirmPassword,
  }) async {
    final hashedPassword = getHash(password);
    final hashedConfirmPassword = getHash(confirmPassword);

    final response = await api.post(
      Endpoints.register,
      data: {
        'email': email,
        'name': username,
        'password': hashedPassword,
        'password_confirmation': hashedConfirmPassword,
      },
    );
    return _userFromResponse(response);
  }

  /// Logs in a user with the given email, password, and remember flag.
  ///
  /// Sends a POST request to the login endpoint with the provided credentials.
  /// Returns an [AppUser] object if the login is successful, or null if it fails.
  Future<AppUser?> login({
    required String email,
    required String password,
    required bool remember,
  }) async {
    final hashedPassword = getHash(password);

    final response = await api.post(
      Endpoints.login,
      data: {
        'email': email,
        'password': hashedPassword,
        'remember': remember,
      },
    );
    return _userFromResponse(response);
  }

  /// Retrieves the current logged-in user based on the provided access token.
  ///
  /// Sends a POST request to the remember login endpoint with the provided access token.
  /// Returns an [AppUser] object if a valid user is found, or null if the token is invalid or not provided.
  Future<AppUser?> currentUser(String? accessToken) async {
    if (accessToken != null && accessToken.isNotEmpty) {
      final response = await api.post(
        Endpoints.loginRemember,
        data: {
          'remember_token': accessToken,
        },
      );
      return _userFromResponse(response);
    }
    return null;
  }

  /// Resets the user's password by sending a reset email to the provided email address.
  ///
  /// Sends a POST request to the reset password endpoint with the provided email address.
  /// Returns true if the reset email is sent successfully, or false if it fails.
  Future<bool> resetPassword({required String email}) async {
    final response = await api.post(
      Endpoints.resetPassword,
      data: {
        'email': email,
      },
    );

    return isSuccessful(response);
  }
}

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository(ref.watch(dioProvider));
}

@Riverpod(keepAlive: true)
Future<AppUser?> currentUser(CurrentUserRef ref) async {
  ref.listenSelf(
    (_, loggedUser) {
      ///ENSURE THAT THE TOKEN IS SAVED TO SECURE STORAGE WHEN THE USER IS LOGGED IN
      if (loggedUser.hasValue && loggedUser.value != null) {
        ref.read(secureStorageRepositoryProvider).saveData(
              loggedUser.value!.rememberMeToken ?? '',
              SecureStorageRepository.rememberMeTokenKey,
            );
      }
    },
  );

  final accessToken = await ref
      .read(secureStorageRepositoryProvider)
      .getData(SecureStorageRepository.rememberMeTokenKey);

  return ref.read(authRepositoryProvider).currentUser(accessToken);
}

@Riverpod(keepAlive: true)
Future<List<String>> credentials(CredentialsRef ref) async {
  final email = await ref
      .read(secureStorageRepositoryProvider)
      .getData(SecureStorageRepository.emailKey);
  final password = await ref
      .read(secureStorageRepositoryProvider)
      .getData(SecureStorageRepository.passwordKey);

  return [email ?? '', password ?? ''];
}
