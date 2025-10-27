import 'package:base_app/features/shared_features/auth/application/login_service.dart';
import 'package:base_app/features/shared_features/auth/repository/auth_repository.dart';
import 'package:base_app/shared_repository/secure_storage_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fake_data.dart';
import '../../../../mocks.dart';

void main() {
  late ProviderContainer container;
  late SecureStorageRepository secureStorageRepository;
  late AuthRepository authRepository;

  setUp(() async {
    authRepository = MockAuthRepository();
    secureStorageRepository = MockSecureStorage();

    container = ProviderContainer(overrides: [
      secureStorageRepositoryProvider.overrideWith((ref) => secureStorageRepository),
      authRepositoryProvider.overrideWith((ref) => authRepository),
    ]);
  });

  test('''Case1:
    When: login successful with remember = true
    Then: saved login credentials to secureStorage and returns instance of AppUser
  ''', () async {
    when(
      () => authRepository.login(
        email: 'Username',
        password: 'Password',
        remember: true,
      ),
    ).thenAnswer((_) async => fakeUser);

    final result =  await container.read(loginServiceProvider).login(
      email: 'Username',
      password: 'Password',
      remember: true,
    );

    expect(result, fakeUser);
    verify(
      () => secureStorageRepository.saveMap({
        SecureStorageRepository.emailKey: 'Username',
        SecureStorageRepository.passwordKey: 'Password',
      }),
    ).called(1);
    verify(
      () => secureStorageRepository.saveData(
        SecureStorageRepository.rememberMeTokenKey,
        fakeUser.rememberMeToken ?? '',
      ),
    ).called(1);
  });


  test('''Case2:
    When: login unsuccessful 
    Then: throws Exception
  ''', () async {
    when(
          () => authRepository.login(
        email: 'Username',
        password: 'Password',
        remember: true,
      ),
    ).thenAnswer((_) async => null);


    expect(() async => await container.read(loginServiceProvider).login(
      email: 'Username',
      password: 'Password',
      remember: true,
    ), throwsException);
  });
}
