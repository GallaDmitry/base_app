import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../api/dio_provider.dart';
import '../../../../api/endpoints.dart';
import '../../../../shared_repository/base_repository.dart';
import '../../../../utils/helpers/getHash.dart';

part 'user_repository.g.dart';

class UserRepository extends BaseApiRepository {
  UserRepository(super.api);

  Future<bool> updateUserInfo({
    required int id,
    required String email,
    required String username,
  }) async {
    final response = await api.put(
      '${Endpoints.user}/$id',
      data: {
        'email': email,
        'user_name': username,
      },
    );

    return isSuccessful(response);
  }

  Future<bool> deleteUserProfile({
    required int id,
  }) async {
    final response = await api.delete('${Endpoints.user}/$id');

    return isSuccessful(response);
  }

  /// Changes the user's password with the provided new password and confirmation password.
  ///
  /// Sends a POST request to the change password endpoint with the new password and its confirmation.
  /// Returns true if the password change is successful, or false if it fails.
  Future<bool> changePassword({
    required String password,
    required String confirmPassword,
  }) async {
    final hashedPassword = getHash(password);
    final hashedConfirmPassword = getHash(confirmPassword);
    final response = await api.post(
      Endpoints.changePassword,
      data: {
        'password': hashedPassword,
        'password_confirmation': hashedConfirmPassword,
      },
    );

    return isSuccessful(response);
  }

  /// Logs out the current user.
  ///
  /// Sends a GET request to the logout endpoint to log the user out.
  /// Returns true if the logout is successful, or false if it fails.
  Future<bool> logout() async {
    final response = await api.get(Endpoints.logout);
    return isSuccessful(response);
  }
}

@riverpod
UserRepository userRepository(UserRepositoryRef ref) {
  return UserRepository(ref.watch(dioProvider));
}
