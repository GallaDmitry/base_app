import 'package:base_app/features/shared_features/auth/application/login_service.dart';
import 'package:base_app/features/shared_features/auth/presentation/controller/user_controller.dart';
import 'package:base_app/features/shared_features/auth/repository/auth_repository.dart';
import 'package:base_app/features/shared_features/user_profile/repository/user_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../fake_data.dart';
import '../../../../../mocks.dart';

void main() {
  late ProviderContainer container;
  late LoginService authService;
  late AuthRepository authRepository;
  late UserRepository userRepository;

  setUp(() async {
    authRepository = MockAuthRepository();
    authService = MockLoginService();
    userRepository = MockUserRepository();

    container = ProviderContainer(overrides: [
      currentUserProvider.overrideWith((ref) => null),
      loginServiceProvider.overrideWith((ref) => authService),
      authRepositoryProvider.overrideWith((ref) => authRepository),
      userRepositoryProvider.overrideWith((ref) => userRepository),
    ]);
    await container.read(currentUserProvider.future);
  });

  state() => container.read(userControllerProvider);
  notifier() => container.read(userControllerProvider.notifier);

  test('build: initial state is given by currentUserProvider', () {
    expect(state(), null);
  });

  group('Test Login', () {
    test('''Case1:
      When: login successful
      Then: state is updated with the logged user
    ''', () async {
      when(
        () => authService.login(
          email: 'Username',
          password: 'Password',
          remember: true,
        ),
      ).thenAnswer((_) async => fakeUser);

      await notifier().login(
        username: 'Username',
        password: 'Password',
        remember: true,
      );

      expect(state(), fakeUser);
      verify(
        () => authService.login(
          email: 'Username',
          password: 'Password',
          remember: true,
        ),
      ).called(1);
    });
  });

  group('Test register', () {
    test('''Case1:
      When: register successful
      Then: state is updated with the registered user
    ''', () async {
      when(
        () => authRepository.register(
          email: 'Username',
          username: 'Username',
          password: 'Password',
          confirmPassword: 'Password',
        ),
      ).thenAnswer((_) async => fakeUser);

      await notifier().register(
        username: 'Username',
        email: 'Username',
        password: 'Password',
        confirmPassword: 'Password',
      );

      expect(state(), fakeUser);
      verify(
        () => authRepository.register(
          email: 'Username',
          username: 'Username',
          password: 'Password',
          confirmPassword: 'Password',
        ),
      ).called(1);
    });

    test('''Case2:
      When: register unsuccessful
      Then: state is not updated
    ''', () async {
      when(
        () => authRepository.register(
          email: 'Username',
          username: 'Username',
          password: 'Password',
          confirmPassword: 'Password',
        ),
      ).thenAnswer((_) async => null);

      await notifier().register(
        username: 'Username',
        email: 'Username',
        password: 'Password',
        confirmPassword: 'Password',
      );

      expect(state(), null);
      verify(
        () => authRepository.register(
          email: 'Username',
          username: 'Username',
          password: 'Password',
          confirmPassword: 'Password',
        ),
      ).called(1);
    });
  });

  group('Test Logout', () {
    test('''Case1:
      When: logout successful
      Then: state null
    ''', () async {
      //LOGIN
      when(
        () => authService.login(
          email: 'Username',
          password: 'Password',
          remember: true,
        ),
      ).thenAnswer((_) async => fakeUser);

      await notifier().login(
        username: 'Username',
        password: 'Password',
        remember: true,
      );

      expect(state(), fakeUser);

      when(
        () => userRepository.logout(),
      ).thenAnswer((_) async => true);
      await notifier().logout();

      expect(state(), null);

      verify(
        () => authService.login(
          email: 'Username',
          password: 'Password',
          remember: true,
        ),
      ).called(1);

      verify(
        () => userRepository.logout(),
      ).called(1);
    });

    test('''Case2:
      When: logout unsuccessful
      Then: state is not updated
    ''', () async {
      //LOGIN
      when(
        () => authService.login(
          email: 'Username',
          password: 'Password',
          remember: true,
        ),
      ).thenAnswer((_) async => fakeUser);

      await notifier().login(
        username: 'Username',
        password: 'Password',
        remember: true,
      );

      expect(state(), fakeUser);

      when(
        () => userRepository.logout(),
      ).thenAnswer((_) async => false);
      await notifier().logout();

      expect(state(), fakeUser);

      verify(
        () => authService.login(
          email: 'Username',
          password: 'Password',
          remember: true,
        ),
      ).called(1);

      verify(
        () => userRepository.logout(),
      ).called(1);
    });
  });
}
